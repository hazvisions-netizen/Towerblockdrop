-- Studio Server. The same last edit and One Move candidate must respect the individual row.
local F=game.ReplicatedStorage.FirstDrop
local T,R=require(F.Tower),require(F.RoundRules)
local tip=require(game.ServerScriptService.OneMove)
local function row(saved)
 local mode=R.get("standard")
 return {budget=mode.budget+saved,limit=mode.limit,saved=saved,stack={}}
end
local a,b=row(0),row(30)
for _,r in {a,b} do
 for i=1,6 do assert(T.edit(r.stack,"Brick",r)) end
end
assert(T.rollover(a)==30 and T.rollover(b)==R.savingsCap)
assert(not T.edit(a.stack,"Steel",a) and T.edit(b.stack,"Steel",b))
assert(T.rollover(b)==16)
assert(T.edit(b.stack,"Undo",b) and T.rollover(b)==R.savingsCap)
assert(T.edit(b.stack,"Reset",b) and T.rollover(b)==30)
assert(T.edit(a.stack,"Wood",a) and T.edit(a.stack,"Brick",a))
assert(T.rollover(a)==0)
assert(T.edit(a.stack,"Reset",a) and T.rollover(a)==0)
for _,key in {"Steel","Concrete","Concrete","Concrete"} do assert(T.edit(a.stack,key,a)) end
assert(T.rollover(a)==1)
local obj=require(F.Objects)[1]
local stack={"Wood"}
assert(not tip(stack,obj,{budget=10,limit=1}))
assert(tip(stack,obj,{budget=54,limit=1}).to=="Steel")
return "PASS personal limits, rollover, undo/reset and One Move"
