-- DA-095 One Move Away (server). After a loss, find one single-floor change that would have kept more floors
-- against the same payload under the same round rules, using the real Damage module. One improvement, not the
-- best build: it changes one floor's material or adds one floor on top, nothing else.
local F=game.ReplicatedStorage.FirstDrop
local Tower=require(F.Tower)
local M=require(F.Materials)
local resolve=require(script.Parent.Damage)

return function(stack,obj,rules)
 if #stack==0 or not obj then return nil end
 local base=resolve(table.clone(stack),obj)
 local best
 local function try(candidate,move)
  if #candidate>rules.limit or Tower.cost(candidate)>rules.budget then return end
  local h=resolve(table.clone(candidate),obj)
  if h.alive<=base.alive then return end
  if not best or h.alive>best.alive or (h.alive==best.alive and h.hp>best.hp) then
   best={alive=h.alive,hp=h.hp,floor=move.floor,from=move.from,to=move.to,add=move.add}
  end
 end
 for i,kind in stack do
  for _,k in M.Order do
   if k~=kind then
    local c=table.clone(stack)
    c[i]=k
    try(c,{floor=i,from=kind,to=k})
   end
  end
 end
 if #stack<rules.limit then
  for _,k in M.Order do
   local c=table.clone(stack)
   c[#c+1]=k
   try(c,{floor=#c,to=k,add=true})
  end
 end
 if not best then return nil end
 return {object=obj.name,was=base.alive,alive=best.alive,floor=best.floor,from=best.from,to=best.to,add=best.add}
end
