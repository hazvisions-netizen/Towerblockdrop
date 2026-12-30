local M=require(game.ReplicatedStorage.FirstDrop.Materials)
return function(stack,obj)
 local energy=obj.strength*math.sqrt(obj.height/15)
 local load,alive,health=0,#stack,0
 local states={}
 local used={}
 for i=#stack,1,-1 do
  local kind=stack[i]
  local m=M[kind]
  -- Repeated shock absorbers fade, counted from the impact down (Materials.fade).
  local soak=m.soak*(m.fade or 1)^(used[kind] or 0)
  used[kind]=(used[kind] or 0)+1
  local focus=if kind=="Brick" then .65 else .24
  local pressure=energy*(1+focus*(1/obj.area-1))
  local support=load*(if kind=="Rubber" then .94 else .31)
  local stress=(pressure+support)/m.strength
  if stress>=1 then
   alive=i-1
   health=0
   states[i]=0
   energy=math.max(0,energy-(m.strength*.48+soak*.75)/math.sqrt(obj.mass)+load*.08)
   load=0
  else
   states[i]=math.round(100*(1-stress*.72))
   health+=states[i]
   energy=math.max(0,energy*.76-soak)
   load+=m.weight
  end
 end
 -- A failed support takes every disconnected module with it.
 for i=alive+1,#stack do states[i]=0 end
 return {alive=alive,hp=health,states=states}
end
