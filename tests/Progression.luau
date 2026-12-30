local P=require(game.ServerScriptService.Progression)
local data,fail,attempts={},0,0
local store={}
function store:GetAsync(id) return data[id] end
function store:UpdateAsync(id,f)
 attempts+=1
 data[id]=f(data[id])
 if fail>0 then fail-=1 error("lost response") end
 return data[id]
end
local p={UserId=8}
local function connect(job)
 return P.test(store,job,function(v) return v==p end,function() end)
end
local a=connect("A")
assert(a.load(p).level==1)
assert(not a.award({},1,3,true) and not a.award(p,1,0,true))
assert(not a.equip(p,"Burst",true))
assert(a.grant(p,"Burst").owned.Burst)
assert(a.grant(p,"Burst").equipped.Burst)
assert(not a.equip(p,"Burst",false).equipped.Burst)
assert(not connect("C").load(p).equipped.Burst)
assert(not a.grant(p,"fake"))
assert(a.grant(p,"Trim","receipt")==true)
assert(connect("D").grant(p,"Trim","receipt")==true)
assert(not a.grant(p,"Badge","receipt"))
assert(not data["8"].owned.Badge)
attempts=0
fail=2
local s=a.award(p,1,5,true)
assert(attempts==3 and s.xp==30 and s.wins==1)
assert(s.lastResult.record and s.lastResult.victory==10 and s.lastResult.survival==10)
s.xp=99
assert(a.snapshot(p).xp==30)
a.leave(p)
assert(not a.snapshot(p))
assert(connect("A").award(p,1,5,true).rounds==1)
local b=connect("B")
assert(b.load(p).best==5)
assert(b.award(p,1,0,false).streak==0)
assert(b.snapshot(p).lastResult.victory==0 and b.snapshot(p).lastXP==10)
assert(b.award(p,2,20,true).lastResult.levelUp)
local day=os.time()//86400
assert(b.bonus(p,day,"build",25).xp==125)
assert(connect("C").bonus(p,day,"build",25).xp==125)
assert(not b.bonus(p,day+1,"build",25))
data["8"].version=99
assert(not connect("C").load(p) and not b.award(p,3,2,true))
assert(data["8"].xp==125)
return "PASS retry duplicate rejoin migration guard level wipeout"
