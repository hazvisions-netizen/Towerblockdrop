return function(root,kit)
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local function build(name,hot,origin)
  local rover=Instance.new("Model",root)
  rover.Name=name

  local ink,metal,rubber,white="202544","727DA1","242032","FCFAE8"

  local body=Instance.new("Model",rover)
  body.Name="Cab"
  local k=kit(body)
  local box,line=k.box,k.line
  local function ball(x,y,z,w,h,d,c) return box(x,y,z,w,h,d,c,"Shell",Enum.PartType.Ball) end
  box(0,3.25,0,7,1.6,14,ink)
  box(0,4.32,0,8.4,1.4,14.3,hot)
  box(0,5.12,2.9,8,.66,8,white)
  box(0,6.2,2.8,7.6,1.6,7.8,hot)
  box(0,4.25,7.5,8.1,.8,1,metal)
  box(0,5.55,7.2,4,.55,.5,ink)
  box(0,8.6,-.64,7.6,4.7,.42,ink)
  ball(0,10.84,2.4,8.7,1.7,8.6,white)
  box(0,10.55,2.55,8.6,.46,8,hot)
  local glass=box(0,8.72,6.31,7.7,4,.24,"62CDFF")
  glass.Transparency=.68 glass.CFrame*=A(-.26,0,0)
  -- Pilot with a broad gold visor, chin guard and two eyes.
  ball(0,7.13,3,3.5,3,2.6,white)
  ball(0,8.46,3.15,3.6,3.45,3.48,white)
  ball(0,8.64,3.92,3.24,2.46,2.52,"FFB529")
  ball(0,8.66,4.14,3,2.15,2.42,ink)
  for _,s in {-1,1} do
   k.glow(s*.53,8.68,5.29,.32,.53,.15,"72F6FF","Eye",Enum.PartType.Ball)
   line(V(s*3.75,6.8,6.8),V(s*3.75,10.6,5.8),.54,ink)
   box(s*3.75,8.6,-.1,.54,4,.54,white)
   k.glow(s*2.9,5.93,6.88,1.36,.87,.66,"C5FFFF")
   k.glow(s*3,4.36,-7.16,1.4,.65,.35,"FF2E36")
   ball(s*1.16,7.2,4.7,.88,.85,1.1,ink)
   box(s*4.24,5.2,2.65,.18,.55,6.6,white)
   if name=="Buggy" then
    box(s*2,6.34,-4,3.61,2.85,4.9,if s>0 then white else "FF9A1B")
    box(s*2,7.71,-4,3.82,.41,5.15,ink)
    box(s*2,6.42,-4,.62,3.31,5.19,metal)
   end
   local axles=if name=="Surveyor" then {-5,5} else {-5,0,5}
   for _,z in axles do
    line(V(s*2,4,z),V(s*5,2,z),.93,metal)
    local wheel=Instance.new("Model",rover)
    wheel.Name="Wheel"
    local t=kit(wheel)
    for _,v in {{0,2.36,4,rubber},{1,1,3.18,metal},{1.4,.54,2.3,ink},{1.7,.39,1.2,hot}} do
     t.box(s*(4.75+v[1]),2,z,v[2],v[3],v[3],v[4],"Axle",Enum.PartType.Cylinder)
    end
    t.box(s*6.43,2.88,z,.24,.66,.38,white)
    for i=1,4 do
     t.box(0,0,0,.22,.33,.8,rubber,"Tread").CFrame=C(s*5.76,2,z)*A(i*math.pi/2,0,0)*C(0,1.86,0)
    end
    wheel.WorldPivot=C(s*4.75,2,z)
   end
  end
  line(V(-3,6,-6),V(-3,12.7,-7),.26,ink)
  k.glow(-3,12.7,-7,.95,.95,.95,"FF4927","Beacon",Enum.PartType.Ball)
  box(0,5,-7.19,4,1.6,.38,white)
  rover.WorldPivot=C()
  body.WorldPivot=C()
  if name=="Tanker" then
   for i=-1,1 do
    local drum=box(0,7.57,-3.93,if i==0 then 5.71 else .64,5.65,5.65,if i==0 then white else ink,"Tank",Enum.PartType.Cylinder)
    drum.CFrame=C(0,7.57,-3.93+i*2.47)*A(0,math.pi/2,0)
   end
   for _,s in {-1,1} do
    box(s*2.8,7.6,-3.93,.35,1.3,3.8,hot)
    k.glow(s*2.95,7.6,-3.93,.21,.56,2.56,"73F6FF")
   end
   k.disc(0,10.45,-3.93,1.85,.58,hot)
   ball(0,7.57,-6.77,5,5,1.45,metal)
   box(0,7.57,-7.48,1.1,1.1,1,hot)
  elseif name=="Hauler" then
   local bed=Instance.new("Model",body)
   bed.Name="Tipper"
   local d=kit(bed)
   d.box(0,5.45,-4.1,9,1,7.36,ink)
   for _,s in {-1,1} do
    d.box(s*4.21,7,-4.1,.65,3.5,7.7,"FFB51E")
    for i=1,3 do d.box(s*4.55,7,-2*i,.27,3.42,.39,hot) end
   end
   d.box(0,7,-7.6,8.74,3.46,.65,hot)
   for i=1,8 do
    d.box((i%3-1)*2.1,8+i%2,-2-math.floor((i-1)/3)*1.88,2,3+i%3,2,if i%2==0 then "45E5F9" else "694ADE","Ore").CFrame*=A(.36,i,-.56)
   end
   bed.WorldPivot=C(0,5.18,-7.6)
   bed:PivotTo(bed.WorldPivot*A(-.19,0,0))
  elseif name=="Surveyor" then
   box(0,6,-4,7,2.4,5.3,white)
   k.disc(0,8.2,-4,1.4,3,ink)
   local head=Instance.new("Model",body)
   head.Name="Radar"
   local d=kit(head)
   for i=1,4 do d.disc(0,9+i*.51,-4,i*1.41+1,.68,if i==4 then hot else white) end
   d.line(V(0,10,-4),V(0,13.3,-4),.38,ink)
   d.glow(0,13.3,-4,1.36,1.36,1.36,"64F5FF","Feed",Enum.PartType.Ball)
   head.WorldPivot=C(0,9,-4)
   head:PivotTo(head.WorldPivot*A(.59,0,.36))
  end
  rover:PivotTo(origin)
 end
 local near,far=C(-129,-12.79,-10),C(0,-149.26,-202)
 for i,v in {{"Buggy","FF6D13"},{"Tanker","04ADAF"},{"Hauler","FF5A28"},{"Surveyor","8953F3"}} do
  local a=if i==2 then 1.78 elseif i==4 then .8+math.pi else .8
  local x,z=if i<3 then 36 else 139,if i<3 then 36 else 107
  local p=(if i<3 then near else far)*V(x*math.sin(a),0,z*math.cos(a))
  build(v[1],v[2],CFrame.lookAt(p,p-V(x*math.cos(a),0,-z*math.sin(a))))
 end
end
