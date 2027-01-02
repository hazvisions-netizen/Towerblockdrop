-- Studio Server. The same last edit and One Move candidate must respect the individual row.
local F=game.ReplicatedStorage.FirstDrop
local T,R=require(F.Tower),require(F.RoundRules)
local tip=require(game.ServerScriptService.OneMove)
local function row(saved)
 local mode=R.get("standard")
 return {budget=mode.budget+saved,limit=mode.limit,saved=saved,stack={}}
end
local a,b=row(0),row(20)
for _,r in {a,b} do
 for i=1,6 do assert(T.edit(r.stack,"Brick",r)) end
end
assert(T.rollover(a)==R.savingsCap and T.rollover(b)==R.savingsCap)
assert(not T.edit(a.stack,"Steel",a) and T.edit(b.stack,"Steel",b))
assert(T.rollover(b)==6)
assert(T.edit(b.stack,"Undo",b) and T.rollover(b)==R.savingsCap)
assert(T.edit(b.stack,"Reset",b) and T.rollover(b)==20)
assert(T.edit(a.stack,"Wood",a) and T.edit(a.stack,"Brick",a))
assert(T.rollover(a)==0)
assert(T.edit(a.stack,"Reset",a) and T.rollover(a)==0)
for _,key in {"Steel","Concrete","Concrete","Concrete"} do assert(T.edit(a.stack,key,a)) end
assert(T.rollover(a)==1)
-- Tight cannot cost 59 (44 + 15), so test the closest reachable value, 55.
local below={standard={"Steel","Brick","Wood"},tight={"Concrete","Brick"},highrise={"Steel","Concrete","Brick"}}
for _,m in R.list do
 for _,saved in {0,10} do
  local r={budget=m.budget+saved,limit=m.limit,saved=saved,stack={}}
  local function edit(k,n)
   for _=1,n or 1 do assert(T.edit(r.stack,k,r)) end
   return T.rollover(r)
  end
  assert(T.rollover(r)==saved and edit("Wood")==saved and edit("Reset")==saved)
  for _,k in below[m.id] do assert(edit(k)==saved) end
  assert(edit("Reset")==saved)
  local half=m.budget/2
  if half==75 then edit("Rubber",3) else edit("Brick",half/20) end
  assert(T.cost(r.stack)==half and T.rollover(r)==20)
  assert(edit("Undo")==saved and edit("Reset")==saved)
  if saved>0 then edit("Wood") end
  local target=m.budget-20
  if target%20==10 then edit("Wood") end
  assert(edit("Brick",target//20)==20 and T.cost(r.stack)==r.budget-20)
 end
end
local obj=require(F.Objects)[1]
local stack={"Wood"}
assert(not tip(stack,obj,{budget=10,limit=1}))
assert(tip(stack,obj,{budget=54,limit=1}).to=="Steel")
return "PASS personal limits, rollover, undo/reset and One Move"
