-- All cargo sleeves are separate scenery. The shared yard remains intact below.
return function(root,kit)
 local V,A=Vector3.new,CFrame.Angles
 local k=kit(root)
 local box,disc,line,glow=k.box,k.disc,k.line,k.glow
 local white,blue,ink,hot,metal,gold,aqua="E8F1FD","316DEB","202B4C","FF681D","57698A","FFBB3A","4DE8E8"
 local function drum(x,y,z,d,w,c)
  return box(x,y,z,w,d,d,c,"Hub",Enum.PartType.Cylinder)
 end
 -- Sealed pods. Wrap straps run right around the back for the rocket flyover.
 for i=-3,3 do
  local x=i*23
  local color=({hot,"6292AD",white})[i%3+1]
  box(x,7.21,-29,15.36,6.07,6.58,color,"Freight")
  box(x,4.76,-29,15.72,1.09,6.84,ink)
  box(x,10.17,-29,15.57,.48,6.85,metal)
  box(x,10.44,-29,10.6,.15,4.67,color)
  for _,s in {-1,1} do
   box(x+s*5.98,7.42,-29,1.03,6.49,7.11,ink)
   box(x+s*5.98,7.55,-25.43,.65,2.57,.23,white)
   glow(x+s*5.98,7.95,-25.29,.4,.54,.09,aqua)
   box(x+s*3.76,7.42,-25.68,.22,3.65,.16,metal)
  end
  box(x,7.54,-25.66,5.98,3.38,.32,ink)
  k.sign(box(x,7.54,-25.48,4.57,1.96,.1,ink),({"H2","M-7","O2"})[i%3+1],"D2E5F1")
  for j=-2,2 do box(x+j*1.51,10.57,-29,.72,.12,2.84,metal).CFrame*=A(0,.36,0) end
 end
 local function cargo(x,y,z,w,h,d,c)
  box(x,y+h/2,z,w,h,d,c,"SampleCase")
  box(x,y+.31,z,w+.14,.62,d+.16,ink)
  box(x,y+h-.45,z,w+.15,.43,d+.17,metal)
  for _,s in {-1,1} do
   box(x+s*w*.32,y+h/2,z,.5,h+.12,d+.23,ink)
   box(x+s*w*.32,y+h-.72,z+d/2+.15,.37,.81,.23,white)
  end
  glow(x,y+h-.87,z+d/2+.05,1.3,.24,.19,aqua)
 end
 for _,s in {-1,1} do
  cargo(74.78*s,4.22,-12,5.88,3.09,4.08,hot)
  cargo(74.6*s,4.22,10,5.3,3.05,3.97,white)
  cargo(62*s,4.22,-28*s,8.05,3.3,6.5,hot)
  cargo(62*s,7.65,-28*s,7.91,3.12,6.34,white)
 end
 -- Abandoned hand of cards on the port stack.
 box(-62,10.83,28,4.45,.09,5.28,"207B77")
 for i=1,5 do
  local x,z=-63.12+(i-1)%3*1.14,if i<4 then 27.1 else 29.02
  local card=box(x,10.92,z,.93,.07,1.48,white)
  card.CFrame*=A(0,i*.18-.42,0)
  local l=k.panel(card,Enum.NormalId.Top,75,120)
  l.Text=({"A","7","4","A","7"})[i]
  l.TextColor3=Color3.fromHex(if i%2==0 then hot else ink)
 end
 for i=1,6 do disc(-60.76,10.86+i*.126,29,.8,.13,if i%2==0 then hot else white) end

 -- Perimeter light guides, bumpers, and inset running lights along the fascia.
 for _,s in {-1,1} do
  local x=s*82.38
  box(x,2,-1.61,1.1,4.23,79,ink)
  box(x,6.38,-1.61,.45,.42,78.58,metal)
  box(x,8.06,-1.61,.6,.5,78.58,white)
  for i=0,8 do
   local z=-40+i*9.58
   box(x,6,z,.81,4.55,.83,ink)
   box(x,7.79,z,1.03,1.1,1.08,hot)
   glow(x,8.5,z,.94,.38,.95,aqua)
   if i<8 then
    box(x+s*.5,2,z+4.79,.53,3.57,9.22,metal)
    glow(x+s*.78,2,z+4.79,.2,.45,5.67,aqua)
   end
  end
  -- Twin banks on swivelling yokes.
  for _,z in {-33,12} do
   box(x,9.8,z,.66,11.27,.67,ink)
   box(x,14.3,z,1.08,1.66,1.09,hot)
   box(x,15.76,z,5.9,3.16,1.22,ink).CFrame*=A(.33,-s*.26,0)
   for j=-1,1 do
    local p=glow(x,15.76,z,1.45,2.41,.3,"FFDB96")
    p.CFrame=p.CFrame*A(.33,-s*.26,0)*CFrame.new(j*1.81,0,.62)
   end
  end
 end
 box(0,2,-41.35,165,4.14,1.04,ink)
 box(0,6,-41.35,165,.46,.51,metal)
 box(0,8,-41.35,165,.54,.53,white)
 for x=-80,80,10 do
  box(x,6,-41.35,.87,4.5,.81,ink)
  glow(x,8.5,-41.35,.93,.58,.98,if x%20==0 then gold else aqua)
  if x<80 then
   box(x+5,2,-41.9,9.64,3.47,.45,if x%30==0 then hot else metal)
   glow(x+5,2,-42.15,6,.34,.2,aqua)
  end
 end
 -- Glove-and-spark hazard pictograms at the fueling points.
 for _,s in {-1,1} do
  local x=s*80
  box(x,7,-19,.44,6,.47,ink)
  box(x,9.54,-19,3.9,3.9,.46,ink).CFrame*=A(0,0,math.pi/4)
  box(x,9.54,-18.72,3.53,3.53,.16,gold).CFrame*=A(0,0,math.pi/4)
  box(x,10.21,-18.59,.54,1.5,.18,ink).CFrame*=A(0,0,-.46)
  box(x,9.54,-18.58,1.11,.4,.19,ink)
  box(x,8.86,-18.59,.54,1.5,.18,ink).CFrame*=A(0,0,-.46)
 end
 -- Espresso dispenser with a rail of mugs.
 box(-76,4.74,-5,7.43,1,4.5,ink)
 box(-76,6,-6.45,6.81,3.38,1.36,hot)
 box(-76,8,-6,6.86,1.8,2.62,white)
 box(-76,5.47,-4,7.55,.43,2.6,metal)
 box(-76,8.09,-4.63,5.85,1.22,.24,ink)
 k.sign(box(-76,8.09,-4.47,5.58,1.03,.16,ink),"ORBIT BREW",gold)
 for i=0,3 do
  local x=-78.68+i*1.78
  local c=({blue,white,hot,"FF5DA8"})[i+1]
  disc(x,6.17,-4.04,1.13,1,c)
  disc(x,6.68,-4.04,.94,.05,if i==0 then "642D21" else ink)
  box(x+.73,6.21,-4.04,.2,.57,.22,c)
  for _,y in {6,6.45} do box(x+.58,y,-4.04,.39,.15,.22,c) end
 end
 box(-78.68,7.65,-4.12,1.15,.93,1.32,hot)
 disc(-78.68,7.09,-4.04,.54,.38,ink)
 disc(-78.68,6.82,-4.04,.15,.32,"89422E")

 -- Wheel service. Three wheels on the suspension, one flat on the floor.
 local x,z=73,21.7
 box(x,6.26,z,5.82,1.23,8.72,ink)
 box(x,7.16,z,5.68,1.31,9,hot)
 box(x,8.04,z+2.8,5.43,.62,3.23,white)
 box(x,7.65,z-3,5.71,1.32,2.86,white)
 box(x,7.93,z-.44,4.81,.5,3.48,ink)
 for _,s in {-1,1} do
  box(x+s*1.24,8.97,z-1.18,1.92,2.16,.71,metal).CFrame*=A(-.16,0,0)
  box(x+s*1.24,9.98,z-1.4,1.47,.94,.76,ink)
  box(x+s*2.51,9.08,z+1.38,.29,2.69,.31,ink).CFrame*=A(-.27,0,0)
  glow(x+s*1.84,7.29,z+4.56,1.22,.77,.24,"FFF2BF")
  box(x+s*2.25,6.33,z+4.58,.58,.97,.55,metal)
  for _,t in {-1,1} do
   local wz=z+t*2.88
   drum(x+s*2.97,6.05,wz,1.37,1.61,metal)
   if s==1 or t==-1 then
    drum(x+s*3.42,6.05,wz,3.7,1.44,ink)
    drum(x+s*4.17,6.05,wz,2.43,.13,metal)
    drum(x+s*4.26,6.05,wz,1.41,.17,hot)
    drum(x+s*4.39,6.05,wz,.84,.15,ink)
   else
    drum(x-3.83,6.05,wz,.87,.48,gold)
    box(x-2.6,4.47,wz,1.78,.35,2.2,ink)
    disc(x-2.6,5,wz,.87,1.02,hot)
   end
  end
 end
 box(x,10.28,z+1.04,5.47,.29,.35,ink)
 box(x,9.21,z+1.34,4.74,2.17,.19,"6995B7").CFrame*=A(-.27,0,0)
 box(x,8.82,z-2.97,5.45,.29,2.73,hot).CFrame*=A(.45,0,0)
 for j=-2,2 do box(x+j*.81,7.21,z+4.55,.43,.68,.23,ink) end
 line(V(75,8.08,18.34),V(75,12.2,18.34),.14,ink)
 glow(75,12.21,18.34,.46,.46,.46,gold,"Beacon",Enum.PartType.Ball)
 disc(66.25,5.01,24.53,3.72,1.55,ink)
 disc(66.25,5.8,24.53,2.44,.15,metal)
 disc(66.25,5.91,24.53,1.42,.14,hot)
 disc(66.25,6,24.53,.72,.09,ink)
 for i=0,4 do
  local t=i*math.pi*.4
  disc(66.25+.93*math.cos(t),5.95,24.53,.21,.15,white)
 end
 for _,s in {-1,1} do
  for i=1,10 do box(x+s*3.45,4.26,26+i*.86,1.49,.05,.45,metal).CFrame*=A(0,s*.24,0) end
 end
 local a=V(79,6.4,11)
 for _,b in {V(79,4.46,8),V(78,4.46,5),V(75,4.46,4),V(73,4.46,6),V(73,4.46,8),V(77.5,4.46,10),V(78,4.46,17),V(76,6.2,19)} do
  line(a,b,.36,hot)
  a=b
 end
 drum(76.19,6.1,18.91,.84,.9,metal)
 box(79,6,8.95,2.66,3.5,2.9,ink)
 k.sign(box(79,6.4,10.45,2.47,1.28,.25,hot),"H2",white)
end
