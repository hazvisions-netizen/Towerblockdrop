-- Server rewards (DA-152): weekly day reward, first-playtime and daily-playtime rewards, tracked per round.
-- Rules and numbers are in docs/REWARDS.md. Each claim is one UpdateAsync; XP and shields are then granted
-- through idempotent calls (Progression bonus per day+id, Boosts grant per purchaseId), so retries never pay twice.
local RunService=game:GetService("RunService")
local studio=RunService:IsStudio()
local DAY=86400
local BIG={"HatGoldenAnvil","HatSofa","HatWhale","HatHardHat"}
-- Day 7 is a rotating hat from BIG (see dayReward)
local WEEK={{xp=50,shield=1},{item="HazardTrim"},{item="CardboardTower"},{shield=2},{item="TitlePancake"},{item="EmotePanic"},{big=true}}
local PLAY={900,1800,2700,3600,7200,10800}
local FIRST={{xp=30},{shield=1},{item="TrailFeathers"},{item="LandConfetti"},{item="DanceSofa"},{item="WinWreckingBall"}}
local DAILY={{xp=30},{shield=1},{xp=30},{xp=50},nil,nil}
local function valid(n,max) return type(n)=="number" and n>=0 and n<=max and n%1==0 end
local DEF={week=1,nextDay=1,lastDay=-1,total=0,firstGot={},firstDay={},today=-1,todaySecs=0,todayGot={},owned={},pending={},lastJob="",lastRound=0}
-- Fills missing fields only; existing records keep everything
local function open(old)
 local r=old or {version=1}
 assert(type(r)=="table" and r.version==1,"unsupported rewards record")
 for k,v in DEF do if r[k]==nil then r[k]=(type(v)=="table" and {}) or v end end
 return r
end
local function dayReward(week,n)
 if WEEK[n].big then return {item=BIG[(week-1)%#BIG+1]} end
 return WEEK[n]
end
-- Items go straight into owned; an item already owned becomes 50 XP. XP and shields wait in pending.
local function give(rec,day,id,rw)
 if rw.item then
  if not rec.owned[rw.item] then rec.owned[rw.item]=true return end
  rw={xp=50}
 end
 table.insert(rec.pending,{id=id,day=day,xp=rw.xp,shield=rw.shield})
end

local function service(store,job,eligible,pause,now,prog,boosts)
 local cache,busy={},{}
 local api={}
 local function today() return now()//DAY end
 function api.snapshot(player)
  local r=cache[player]
  if not r then return nil end
  local day=today()
  local fresh=r.today==day
  local ts=fresh and r.todaySecs or 0
  local readyToday=r.lastDay<day
  local dot=readyToday
  for i=1,6 do
   local k=tostring(i)
   if not r.firstGot[k] then
    if r.total>=PLAY[i] then dot=true end
   elseif DAILY[i] and r.firstDay[k]<day and not (fresh and r.todayGot[k]) and ts>=PLAY[i] then
    dot=true
   end
  end
  local days={}
  for n=1,7 do
   local rw=dayReward(r.week,n)
   days[n]=rw.item or {xp=rw.xp,shield=rw.shield}
  end
  return {week=r.week,nextDay=r.nextDay,readyToday=readyToday,days=days,total=r.total,todaySecs=ts,tiers=PLAY,
   firstGot=table.clone(r.firstGot),todayGot=fresh and table.clone(r.todayGot) or {},owned=table.clone(r.owned),dot=dot}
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
    if not change then return open(store:GetAsync(id)) end
    return store:UpdateAsync(id,function(old)
     local day=now()//DAY
     local rec=open(old)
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
 -- Grants pending XP and shields, then removes the entries that fully succeeded. Safe to repeat.
 local function deliver(player)
  local r=cache[player]
  if not r or #r.pending==0 then return end
  local done={}
  for _,e in r.pending do
   local ok=true
   if e.xp then
    local s,err=prog.bonus(player,e.day,e.id,e.xp)
    -- shortcut: XP older than one day is dropped, never duplicated; move XP into this store if it matters
    ok=s~=nil or err=="expired"
   end
   if ok and e.shield then ok=boosts.grant(player,"Shield",e.shield,"reward:"..e.id) end
   if ok then done[e.id]=true end
  end
  if not next(done) then return end
  local ok,value
  for i=1,3 do
   ok,value=pcall(function()
    return store:UpdateAsync(tostring(player.UserId),function(old)
     local rec=open(old)
     local keep={}
     for _,e in rec.pending do if not done[e.id] then table.insert(keep,e) end end
     rec.pending=keep
     return rec
    end)
   end)
   if ok then break end
   if i<3 then pause(i) end
  end
  if ok and value and cache[player] then cache[player]=value end
 end
 function api.load(player)
  local s,why=run(player)
  if s then deliver(player) end
  return s,why
 end
 function api.roundDone(player,round,seconds)
  if type(round)~="number" or round<1 or round>2^52 or round%1~=0 then return nil,"invalid round" end
  if type(seconds)~="number" or seconds~=seconds or seconds<0 or seconds>600 then return nil,"invalid seconds" end
  seconds=math.min(seconds,180)
  local snap,why=run(player,function(rec,day)
   if rec.lastJob==job and rec.lastRound>=round then return end
   rec.lastJob,rec.lastRound=job,round
   if rec.today~=day then rec.today=day rec.todaySecs=0 rec.todayGot={} end
   local all=true
   for i=1,6 do all=all and rec.firstGot[tostring(i)]==true end
   if not all then rec.total+=seconds end
   rec.todaySecs+=seconds
   if rec.lastDay<day then
    give(rec,day,"w"..rec.week.."d"..rec.nextDay,dayReward(rec.week,rec.nextDay))
    rec.lastDay=day
    rec.nextDay+=1
    if rec.nextDay>7 then rec.nextDay=1 rec.week+=1 end
   end
   for i=1,6 do
    local k=tostring(i)
    if not rec.firstGot[k] then
     if rec.total>=PLAY[i] then rec.firstGot[k]=true rec.firstDay[k]=day give(rec,day,"p"..i,FIRST[i]) end
    elseif DAILY[i] and rec.firstDay[k]<day and not rec.todayGot[k] and rec.todaySecs>=PLAY[i] then
     rec.todayGot[k]=true give(rec,day,"t"..day.."p"..i,DAILY[i])
    end
   end
  end)
  if not snap then return nil,why end
  deliver(player)
  return api.snapshot(player)
 end
 function api.owns(player,item)
  local r=cache[player]
  return r~=nil and r.owned[item]==true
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
 store=game:GetService("DataStoreService"):GetDataStore("DropRewards")
end
local api=service(store,game.JobId,function(p)
 return typeof(p)=="Instance" and p:IsA("Player") and p.Parent==players and (studio or p.UserId>0)
end,task.wait,function() return os.time() end,require(script.Parent.Progression),require(script.Parent.Boosts))
if studio then api.test=service api.WEEK=WEEK api.PLAY=PLAY end
if RunService:IsRunning() then
 players.PlayerRemoving:Connect(api.leave)
 game:BindToClose(function() if not api.flush(20) then warn("Rewards save timeout") end end)
end
return api
