return function(root,kit)
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local rover=Instance.new("Model",root)
 rover.Name="Buggy"
 local k=kit(rover)
 local box,line=k.box,k.line
 local ink,metal,rubber,white,hot="202544","727DA1","242032","FCFAE8","FF6D13"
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
  box(s*2,6.34,-4,3.61,2.85,4.9,if s>0 then white else "FF9A1B")
  box(s*2,7.71,-4,3.82,.41,5.15,ink)
  box(s*2,6.42,-4,.62,3.31,5.19,metal)
  for _,z in {-5,0,5} do
   line(V(s*2,4,z),V(s*5,2,z),.93,metal)
   local wheel=Instance.new("Model",rover)
   wheel.Name="Wheel"
   local t=kit(wheel)
   for i,v in {{0,2.36,4,rubber},{1,1,3.18,metal},{1.4,.54,2.3,ink},{1.7,.39,1.2,hot}} do
    t.box(s*(4.75+v[1]),2,z,v[2],v[3],v[3],v[4],"Axle",Enum.PartType.Cylinder)
   end
   t.box(s*6.43,2.88,z,.24,.66,.38,white)
   wheel.WorldPivot=C(s*4.75,2,z)
  end
 end
 line(V(-3,6,-6),V(-3,14,-7),.26,ink)
 k.glow(-3,14,-7,.95,.95,.95,"FF4927","Beacon",Enum.PartType.Ball)
 box(0,5,-7.19,4,1.6,.38,white)
 rover.WorldPivot=C()
 local second=rover:Clone()
 second.Name="Hauler"
 second.Parent=root
 rover:PivotTo(C(-129,-12.8,-10)*A(0,.8,0)*C(0,0,36)*A(0,math.pi/2,0))
 second:PivotTo(C(0,-149.26,-202)*A(0,2,0)*C(0,0,139)*A(0,math.pi/2,0))
end
