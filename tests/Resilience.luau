local P=require(game.ServerScriptService.Progression)
local p={UserId=123}
local calls=0
local old={version=1,xp=100,wins=1,rounds=2,best=3,streak=0,bestStreak=1,history={}}
local fail=true
local store={}
function store:GetAsync()
 calls+=1
 if fail then error("throttle") end
 return old
end
function store:UpdateAsync(_,change)
 calls+=1
 if fail then error("offline") end
 task.wait(.1)
 old=change(old)
 return old
end
local api=P.test(store,"fixture",function(x) return x==p end,function() end)
assert(not api.load(p) and calls==3 and not api.snapshot(p))
fail=false
assert(api.load(p).owned.Badge and old.xp==100)
fail=true
assert(not api.award(p,1,1,false) and calls==7)
assert(api.snapshot(p).xp==100 and old.xp==100)
fail=false
task.spawn(api.award,p,1,1,false)
assert(not api.flush(0))
assert(api.flush(2) and old.xp==112)
assert(api.award(p,1,1,false).xp==112)
return "PASS failed reads/writes, migration, timeout, drain and replay"
