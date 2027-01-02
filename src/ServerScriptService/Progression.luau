-- Server-only. Every mutation commits against the latest record, never a cached replacement.
local studio = game:GetService("RunService"):IsStudio()
local unlock={Badge=2,Trim=3,Burst=4}
local STEP = 100
local function valid(n, max)
 return type(n)=="number" and n>=0 and n<=max and n%1==0
end
local function open(old)
 local p = old or {version=1,xp=0,wins=0,rounds=0,best=0,streak=0,bestStreak=0,history={}}
 assert(type(p)=="table" and p.version==1 and type(p.history)=="table","unsupported profile")
 for _,k in {"xp","wins","rounds","best","streak","bestStreak"} do
  assert(valid(p[k],2^52),"invalid "..k)
 end
 if p.owned==nil then p.owned={} end
 if p.disabled==nil then p.disabled={} end
 assert(type(p.owned)=="table" and type(p.disabled)=="table")
 return p
end

local function service(store,job,eligible,pause)
 local cache,busy={},{}
 local api={}
 function api.snapshot(player)
  local p=cache[player]
  if not p then return nil end
  local s={level=1+math.floor(p.xp/STEP),into=p.xp%STEP,needed=STEP}
  for _,k in {"xp","wins","rounds","best","streak","bestStreak"} do s[k]=p[k] end
  -- Private daily availability only. Never expose the claims ledger.
  local day=os.time()//86400
  local claims=p.bonuses and p.bonuses[tostring(day)]
  if not (claims and claims.spin) then s.spinReadyDay=day end
  s.owned={} s.equipped={}
  for key,level in unlock do
   if s.level>=level or p.owned[key] then s.owned[key]=true s.equipped[key]=not p.disabled[key] end
  end
  for _,h in p.history do
   if h.job==job then s.lastRound=h.round s.lastXP=h.xp
    s.lastResult=if h.result then table.clone(h.result) else nil
    break end
  end
  return s
 end
 local function run(player,change)
  if not eligible(player) then return nil,"ineligible" end
  local id=tostring(player.UserId)
  local deadline=os.clock()+8
  while busy[id] do
   if os.clock()>=deadline then return nil,"busy" end
   task.wait()
  end
  if not eligible(player) then return nil,"left" end
  if not change and cache[player] then return api.snapshot(player) end
  busy[id]=true
  local ok,value
  for i=1,3 do
   ok,value=pcall(function()
    if not change then return open(store:GetAsync(id)) end
    return store:UpdateAsync(id,function(old)
     local p=open(old)
     change(p)
     return p
    end)
   end)
   if ok then break end
   if i<3 then pause(i) end
  end
  busy[id]=nil
  if not ok or not value then return nil,"storage unavailable" end
  if not eligible(player) then return nil,"left" end
  cache[player]=value
  local snapshot=api.snapshot(player)
  if typeof(player)=="Instance" then
   for key in unlock do player:SetAttribute("Drop"..key,snapshot.equipped[key]==true) end
  end
  return snapshot
 end
 function api.load(player) return run(player) end
 function api.award(player,round,surviving,won)
  if not valid(round,2^52) or round==0 or not valid(surviving,32) or type(won)~="boolean" or (won and surviving==0) then
   return nil,"invalid result"
  end
  return run(player,function(p)
   for i,h in p.history do
    if h.job==job then
     if h.round>=round then return end
     table.remove(p.history,i)
     break
    end
   end
   local xp=10+2*surviving+(won and 10 or 0)
   table.insert(p.history,1,{job=job,round=round,xp=xp,result={
    participation=10,survival=2*surviving,victory=won and 10 or 0,
    record=surviving>p.best,levelUp=math.floor((p.xp+xp)/STEP)>math.floor(p.xp/STEP),
   }})
   if #p.history>32 then table.remove(p.history) end
   p.xp+=xp
   p.rounds+=1
   p.best=math.max(p.best,surviving)
   p.wins+=won and 1 or 0
   p.streak=won and p.streak+1 or 0
   p.bestStreak=math.max(p.streak,p.bestStreak)
  end)
 end
 -- Verified server challenge results only. Never expose arbitrary XP through a remote.
 function api.bonus(player,day,id,xp)
  if not valid(day,2^32) or type(id)~="string" or #id<1 or #id>64 or not valid(xp,1000) or xp<1 then
   return nil,"invalid bonus"
  end
  local now=math.floor(os.time()/86400)
  if day<now-1 or day>now then return nil,"expired" end
  return run(player,function(p)
   if p.bonuses==nil then p.bonuses={} end
   for key in p.bonuses do
    if tonumber(key)<now-1 then p.bonuses[key]=nil end
   end
   local key=tostring(day)
   local claims=p.bonuses[key] or {}
   if not claims[id] then
    claims[id]=true
    p.bonuses[key]=claims
    p.xp+=xp
   end
  end)
 end
 function api.grant(player,key,purchaseId)
  if not unlock[key] then return nil,"unknown" end
  if purchaseId==nil then return run(player,function(p) p.owned[key]=true end) end
  if type(purchaseId)~="string" or #purchaseId==0 or #purchaseId>128 then return nil,"invalid receipt" end
  local s,err=run(player,function(p)
   if p.receipts==nil then p.receipts={} end
   local prior=p.receipts[purchaseId]
   assert(not prior or prior==key,"receipt mismatch")
   p.receipts[purchaseId]=key
   p.owned[key]=true
  end)
  if not s then return nil,err end
  return true
 end
 function api.equip(player,key,on)
  if not unlock[key] or type(on)~="boolean" then return nil,"invalid" end
  local s=api.snapshot(player)
  if not s or not s.owned[key] then return nil,"locked" end
  return run(player,function(p)
   assert(p.owned[key] or 1+math.floor(p.xp/STEP)>=unlock[key])
   p.disabled[key]=not on
  end)
 end
 function api.leave(player) cache[player]=nil end
 function api.flush(seconds)
  local deadline=os.clock()+seconds
  while next(busy) and os.clock()<deadline do task.wait() end
  return not next(busy)
 end
 return api
end

local players=game:GetService("Players")
local store
if studio then
 local data={}
 store={
  GetAsync=function(_,k) return data[k] end,
  UpdateAsync=function(_,k,f)
   local json=game:GetService("HttpService")
   data[k]=f(data[k] and json:JSONDecode(json:JSONEncode(data[k])))
   return data[k]
  end,
 }
else
 store=game:GetService("DataStoreService"):GetDataStore("DropProgression")
end
local api=service(store,game.JobId,function(p)
 return typeof(p)=="Instance" and p:IsA("Player") and p.Parent==players and (studio or p.UserId>0)
end,task.wait)
if studio then api.test=service end
if game:GetService("RunService"):IsRunning() then
 players.PlayerRemoving:Connect(api.leave)
 game:BindToClose(function() if not api.flush(20) then warn("Progression save timeout") end end)
end
return api
