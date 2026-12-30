local cost=require(game.ReplicatedStorage.FirstDrop.Tower).cost
local function ahead(a,b)
 if a.hit.alive~=b.hit.alive then return a.hit.alive>b.hit.alive end
 if a.hit.hp~=b.hit.hp then return a.hit.hp>b.hit.hp end
 return cost(a.stack)<cost(b.stack)
end
return function(rows)
 local winners={}
 for _,a in rows do
  a.rank=1
  for _,b in rows do if ahead(b,a) then a.rank+=1 end end
  if a.rank==1 and a.hit.alive>0 then table.insert(winners,a.name) end
 end
 return table.concat(winners," + ")
end
