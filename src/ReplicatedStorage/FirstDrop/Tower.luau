local M=require(script.Parent.Materials)
local Tower={}
function Tower.cost(stack)
 local total=0
 for _,name in stack do total+=M[name].cost end
 return total
end
-- rules = round rules {budget,limit} (DA-039); nil falls back to Materials for older callers
function Tower.edit(stack,key,rules)
 local budget=rules and rules.budget or M.Budget
 local limit=rules and rules.limit or M.Limit
 if key=="Undo" then
  if #stack==0 then return false end
  table.remove(stack)
 elseif key=="Reset" then table.clear(stack)
 elseif table.find(M.Order,key) and #stack<limit and Tower.cost(stack)+M[key].cost<=budget then
  table.insert(stack,key)
 else return false end
 return true
end
local cap=require(script.Parent.RoundRules).savingsCap
function Tower.saveThreshold(row)
 return (row.budget-row.saved)/2
end
function Tower.rollover(row)
 local spent=Tower.cost(row.stack)
 if spent<Tower.saveThreshold(row) then return row.saved end
 return math.clamp(row.budget-spent,0,cap)
end
return Tower
