local M=require(script.Parent.Materials)
local Tower={}
function Tower.cost(stack)
 local total=0
 for _,name in stack do total+=M[name].cost end
 return total
end
function Tower.edit(stack,key)
 if key=="Undo" then
  if #stack==0 then return false end
  table.remove(stack)
 elseif key=="Reset" then table.clear(stack)
 elseif table.find(M.Order,key) and #stack<M.Limit and Tower.cost(stack)+M[key].cost<=M.Budget then
  table.insert(stack,key)
 else return false end
 return true
end
return Tower
