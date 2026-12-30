-- Server-only daily challenges (DA-053): 3 objectives per UTC day from a fixed pool.
-- No paid resets, no streaks, no grind gates. Same store/retry pattern as Progression.
local RunService=game:GetService("RunService")
local studio=RunService:IsStudio()
local DAY=86400
local POOL={
 {id="rounds3",text="Finish 3 rounds",goal=3,xp=15,add=function() return 1 end},
 {id="floors4",text="Have 4+ floors survive",goal=1,xp=15,add=function(r) return if r.surviving>=4 then 1 else 0 end},
 {id="win1",text="Win a round",goal=1,xp=20,add=function(r) return if r.won then 1 else 0 end},
 {id="rubber",text="Build with Rubber in a round",goal=1,xp=10,add=function(r) return if table.find(r.stack,"Rubber") then 1 else 0 end},
 {id="tight",text="Survive a TIGHT BUDGET round",goal=1,xp=15,add=function(r) return if r.rulesId=="tight" and r.surviving>0 then 1 else 0 end},
 {id="mats3",text="Use 3 different materials in one tower",goal=1,xp=15,add=function(r)
  local seen,n={},0
  for _,m in r.stack do if not seen[m] then seen[m]=true n+=1 end end
  return if n>=3 then 1 else 0
 end},
}
local function valid(n,max) return type(n)=="number" and n>=0 and n<=max and n%1==0 end
-- Same three objectives on every server for a UTC day.
local function daySet(day)
 local out={}
 for _,off in {0,1,3} do out[#out+1]=POOL[(day+off)%#POOL+1] end
 return out
end
local function find(day,id) for _,o in daySet(day) do if o.id==id then return o end end end
local function fresh(day) return {version=1,day=day,progress={},claimed={},lastJob="",lastRound=0} end
local function open(old,day)
 local r=old or fresh(day)
 assert(type(r)=="table" and r.version==1 and type(r.progress)=="table" and type(r.claimed)=="table","unsupported challenge record")
 if r.day~=day then return fresh(day) end
 return r
end

local function service(store,job,eligible,pause,now)
 local cache,busy={},{}
 local api={}
 local function today() return now()//DAY end
 function api.snapshot(player)
  local r=cache[player]
  if not r then return nil end
  local day=today()
  r=open(r,day)
  local list={}
  for _,o in daySet(day) do
   local n=r.progress[o.id] or 0
   list[#list+1]={id=o.id,text=o.text,goal=o.goal,progress=n,done=n>=o.goal,claimed=r.claimed[o.id]==true,rewardXP=o.xp}
  end
  return {day=day,list=list}
 end
 local function run(player,change)
  if not eligible(player) then return nil,"ineligible" end
  local id=tostring(player.UserId)
  while busy[id] do task.wait() end
  if not eligible(player) then return nil,"left" end
  if not change and cache[player] then return api.snapshot(player) end
  busy[id]=true
  local ok,value
  for i=1,3 do
   ok,value=pcall(function()
    if not change then return open(store:GetAsync(id),today()) end
    return store:UpdateAsync(id,function(old)
     local day=now()//DAY
     local rec=open(old,day)
     change(rec,day)
     return rec
    end)
   end)
   if ok then break end
   if i<3 then pause(i) end
  end
  busy[id]=nil
  if not ok or not value then return nil,"storage unavailable" end
  if not eligible(player) then return nil,"left" end
  cache[player]=value
  return api.snapshot(player)
 end
 function api.load(player) return run(player) end
 function api.record(player,result)
  local r=result
  if type(r)~="table" or not valid(r.round,2^52) or r.round==0 or not valid(r.surviving,32)
   or type(r.won)~="boolean" or (r.won and r.surviving==0) or type(r.rulesId)~="string"
   or type(r.stack)~="table" or #r.stack>12 then
   return nil,"invalid result"
  end
  return run(player,function(rec,day)
   if rec.lastJob==job and rec.lastRound>=r.round then return end
   rec.lastJob,rec.lastRound=job,r.round
   for _,o in daySet(day) do rec.progress[o.id]=math.min(o.goal,(rec.progress[o.id] or 0)+o.add(r)) end
  end)
 end
 function api.claim(player,id)
  local err,reward
  local snap,why=run(player,function(rec,day)
   local o=find(day,id)
   if not o then err="not today" return end
   if rec.claimed[o.id] then err="already claimed" return end
   if (rec.progress[o.id] or 0)<o.goal then err="not done" return end
   rec.claimed[o.id]=true
   reward=o.xp
  end)
  if err then return nil,err end
  if not snap then return nil,why end
  -- shortcut: reward XP is returned but not yet added to Progression (needs a bonus-XP method from Ben).
  return reward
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
 local json=game:GetService("HttpService")
 store={
  GetAsync=function(_,k) return data[k] end,
  UpdateAsync=function(_,k,f)
   data[k]=f(data[k] and json:JSONDecode(json:JSONEncode(data[k])))
   return data[k]
  end,
 }
else
 store=game:GetService("DataStoreService"):GetDataStore("DropChallenges")
end
local api=service(store,game.JobId,function(p)
 return typeof(p)=="Instance" and p:IsA("Player") and p.Parent==players and (studio or p.UserId>0)
end,task.wait,function() return os.time() end)
if studio then api.test=service end
if RunService:IsRunning() then
 players.PlayerRemoving:Connect(api.leave)
 game:BindToClose(function() if not api.flush(20) then warn("Challenges save timeout") end end)
end
return api
