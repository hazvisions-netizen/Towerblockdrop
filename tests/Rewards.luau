-- Studio Server. DA-152 rewards with a faked clock, store, Progression and Boosts. Returns "OK n checks" or errors.
local R=require(game.ServerScriptService.Rewards)
local json=game:GetService("HttpService")
local DAY=86400
local T=10*DAY+100
local data,failStore={},0
local store={
 GetAsync=function(_,k) return data[k] and json:JSONDecode(json:JSONEncode(data[k])) end,
 UpdateAsync=function(_,k,f)
  if failStore>0 then failStore-=1 error("store down") end
  data[k]=f(data[k] and json:JSONDecode(json:JSONEncode(data[k])))
  return data[k]
 end,
}
local xp,bonusLedger,failBonus=0,{},0
local prog={bonus=function(_,day,id,n)
 if failBonus>0 then failBonus-=1 return nil,"storage unavailable" end
 local now=T//DAY
 if day<now-1 or day>now then return nil,"expired" end
 local k=day..":"..id
 if not bonusLedger[k] then bonusLedger[k]=true xp+=n end
 return {}
end}
local shields,receipts={},{}
shields=0
local boosts={grant=function(_,kind,n,id)
 assert(kind=="Shield")
 if not receipts[id] then receipts[id]=true shields+=n end
 return true
end}
local function server(job) return R.test(store,job,function() return true end,function() end,function() return T end,prog,boosts) end
local p={UserId=7}
local n=0
local function eq(a,b,what) n+=1 assert(a==b,("%s: got %s want %s"):format(what,tostring(a),tostring(b))) end

local A=server("A")
A.load(p)
-- day 1 after the first finished round: 50 XP and 1 Shield; a second round the same day gives no day reward
A.roundDone(p,1,60)
eq(xp,50,"day1 xp") eq(shields,1,"day1 shield")
A.roundDone(p,1,60) eq(A.snapshot(p).total,60,"same round counted once")
A.roundDone(p,2,60)
eq(xp,50,"no second day reward") eq(A.snapshot(p).nextDay,2,"nextDay 2")
eq(A.snapshot(p).readyToday,false,"not ready today")
-- rejoin on a second server the same day, same round number: nothing twice
local B=server("B")
B.load(p)
B.roundDone(p,1,60)
eq(xp,50,"rejoin no duplicate") eq(shields,1,"rejoin no dup shield")
-- missed three days: the calendar waits, day 2 is the trim
T+=3*DAY
eq(B.snapshot(p).readyToday,true,"ready after missed days")
B.roundDone(p,2,60)
eq(B.snapshot(p).owned.HazardTrim,true,"day2 trim") eq(B.snapshot(p).nextDay,3,"nextDay 3 after gap")
-- two servers, same day: only one of them gives the day reward
T+=DAY
A.roundDone(p,3,60) B.roundDone(p,3,60)
local s=B.snapshot(p)
eq(s.owned.CardboardTower,true,"day3 box") eq(s.nextDay,4,"only one day reward for two servers")
-- failed save: nothing given, then exactly once when storage is back
T+=DAY
failStore=3
local ok=A.roundDone(p,4,60)
eq(ok,nil,"failed save returns nil") eq(shields,1,"failed save gives nothing")
A.roundDone(p,5,60)
eq(shields,3,"day4 two shields once")
-- failed grant: XP waits in pending and arrives once on the next load
T+=DAY
A.roundDone(p,6,60)
eq(A.snapshot(p).owned.TitlePancake,true,"day5 title")
T+=DAY
A.roundDone(p,7,60)
eq(A.snapshot(p).owned.EmotePanic,true,"day6 emote")
-- playtime: 900 s across days gives the first 30 XP once (total so far 9*60=540)
local before=xp
failBonus=1
A.roundDone(p,8,180) A.roundDone(p,9,180)
eq(xp,before,"first 15 min xp waiting after failed bonus")
A.leave(p) A.load(p)
eq(xp,before+30,"pending delivered on load")
A.leave(p) A.load(p)
eq(xp,before+30,"pending delivered once")
eq(A.snapshot(p).firstGot["1"],true,"tier1 first")
-- next day: the 15 min reward starts again daily, once
T+=DAY
before=xp
A.roundDone(p,10,180)
eq(A.snapshot(p).owned.HatGoldenAnvil,true,"day7 golden anvil")
eq(A.snapshot(p).week,2,"week 2")
for r=11,15 do A.roundDone(p,r,180) end
eq(xp,before+30,"daily 15 min once")
-- first 30 min: 1 Shield (total 1800)
eq(A.snapshot(p).firstGot["2"],true,"tier2 first")
-- week 2: day 1, then owned trim on day 2 becomes 50 XP, day 7 is the sofa hat
for d=1,7 do T+=DAY A.roundDone(p,100+d,10) end
s=A.snapshot(p)
eq(s.owned.HatSofa,true,"week2 sofa hat") eq(s.week,3,"week 3")
-- 3 hours total unlocks every first-time item, then total stops growing
for r=200,260 do A.roundDone(p,r,180) end
s=A.snapshot(p)
for _,k in {"TrailFeathers","LandConfetti","DanceSofa","WinWreckingBall"} do eq(s.owned[k],true,k) end
local tot=s.total
A.roundDone(p,300,180) eq(A.snapshot(p).total,tot,"total frozen after all first rewards")
-- bad input is refused
eq(A.roundDone(p,0,60),nil,"round 0") eq(A.roundDone(p,301,-1),nil,"negative secs") eq(A.roundDone(p,302,0/0),nil,"NaN secs")
-- an old record without new fields keeps what it had
data["8"]={version=1,owned={HazardTrim=true}}
local q={UserId=8}
A.load(q) eq(A.snapshot(q).owned.HazardTrim,true,"old record kept") eq(A.snapshot(q).nextDay,1,"old record defaults")
-- pending never leaves the server
eq(A.snapshot(p).pending,nil,"no pending in snapshot")
return "OK "..n.." checks, xp "..xp..", shields "..shields
