return function(root,kit)
local V,A,H=Vector3.new,CFrame.Angles,Color3.fromHex
local ink,iron,cream,hot,gold,aqua="282445","526093","FFE1BA","FF5864","FFB347","40ECF1"
local box,glow,disc,line=kit.box,kit.glow,kit.disc,kit.line
local panel,sign,block=kit.panel,kit.sign,kit.block
local steel,orange,mint="B3CFD6","EC7948","3AAB97"
local function oval(x,y,z,w,h,d,c,name)
 return box(x,y,z,w,h,d,c,name,Enum.PartType.Ball)
end

-- Service drain and painted edge on the exposed spectator corner.
for i=0,4 do
 box(-79+i*2.8,4.06,39,1.25,.1,3.4,gold).CFrame*=A(0,-.48,0)
end
box(-75,4.08,35,5,.13,2.5,ink)
for i=-2,2 do box(-75+i*.87,4.17,35,.36,.1,2.2,steel) end
line(V(-80,4.2,30),V(-79,4.2,35),.27,ink)
line(V(-79,4.2,35),V(-76,4.2,37),.27,ink)
-- Stagger the paving to follow the six bay fronts. The open strip ends at the crowd rail.
local stone={"C4B6B5","B9AFB0","D2BFB0","BEAFAD","C9BBB8"}
local function paving(x,z,w,d,n)
 box(x,4.04,z,w-.18,.08,d-.17,stone[n%5+1]).Material=Enum.Material.Concrete
end
for i=-6,6 do
 paving(i*12,15,12,5,i)
 if i<6 then paving(i*12+6,20,12,5,i+3) end
end
for i=-3,3 do paving(i*12,10,12,5,i-1) end
for i=-1,1 do paving(i*12,5.32,12,4.36,i+1) end
for _,s in {-1,1} do
 paving(s*45,10,6,5,1)
 paving(s*21,5.32,6,4.36,4)
 for i=0,2 do paving(s*(46+14*i),29,14,12,i) end
end
for i=-5,5 do
 local x=i*12
 box(x,4.12,14,10,.07,.62,gold)
 box(x+1,4.12,21,8,.07,.42,cream)
end
for _,x in {-60,-36,-12,12,36,60} do
 for _,s in {-1,1} do
  box(x+s*1.48,4.12,17,4,.08,1.05,cream).CFrame*=A(0,-s*.55,0)
 end
end
for _,x in {-24,24} do
 box(x,4.15,17.65,10,.13,4.4,iron)
 box(x,4.23,17.65,9.45,.09,3.9,ink)
 for i=-4,4 do box(x+i,4.31,17.65,.36,.12,3.9,steel) end
end
for _,x in {-46,49} do
 box(x,4.19,17.6,10,.23,5.5,ink)
 box(x,4.36,17.6,9.45,.18,5,iron).Material=Enum.Material.DiamondPlate
 for _,s in {-1,1} do box(x+s*3,4.52,15.1,1.3,.35,.7,orange) end
 box(x,4.56,19,2,.3,.42,ink)
end
for _,v in {{-31,10},{3,18},{54,21.6},{-66,18}} do
 local x,z=v[1],v[2]
 local wet=oval(x,4.09,z,8,.16,3.8,"778AB6")
 wet.Reflectance=.15
 oval(x+3,4.1,z-.5,5,.12,2,"778AB6")
 oval(x+6,4.1,z+.65,1.5,.1,.7,"778AB6")
 oval(x,4.17,z+.42,4,.05,.36,steel)
end
for i=0,11 do
 local x=i*9-49
 box(x,4.17,14.17,.3+i%4*.25,.055,.36,stone[i%5+1]).CFrame*=A(0,.5,0)
end

-- Parapet, expansion joints and light strips.
for _,x in {-83,83} do
 box(x,3,-2,2,5,78,ink)
 glow(x,5.55,-2,1,.15,78,gold)
 for z=-36,36,18 do
  box(x,6,z,2,2,2,iron)
  glow(x,7.4,z,1.2,.9,1.2,hot,"Beacon")
 end
end
box(0,3,-42,168,5,2,iron)
glow(0,5.6,-42,167,.2,1,gold)
for x=-72,72,12 do
 box(x,4.03,-33,.16,.06,15,"97868D")
 box(x,6.5,-42,.5,3,.5,ink)
 glow(x,8,-42,1,.7,1,gold)
end
box(0,7,-42,168,.35,.4,ink)
block(0,0,1,163,81,ink,gold)
for y=-208,-3,22 do box(0,y,0,166,2,83,iron) end
for x=-78,78,13 do box(x,-109,41,1.6,219,2,"474579") end
for _,s in {-1,1} do
 box(s*82,-107,0,1,214,5,iron)
 box(s*8,-33,43,1,66,2,iron)
 glow(s*8,-33,44,.4,65,.4,aqua)
 for _,x in {29,59} do
  box(s*x,-9,42,21,1.4,4,iron)
  glow(s*x,-8,43.7,20,.43,.4,gold)
 end
end
local initials=panel(box(0,-33,43,15,65,2,ink),Enum.NormalId.Back,110,480)
initials.Text="D\nR\nO\nP"
initials.TextColor3=H(hot)
-- Flight deck. A bowser waits off the paint with the hose hooked over the drawbar.
block(129,-30,-4,62,54,"41426A",cream)
box(129,-4.55,-30,63,1.2,55,iron)
for _,x in {98,160} do
 box(x,-11,-30,1,13,55,ink)
 glow(x,-5.4,-30,1.2,.6,54,aqua)
end
for _,z in {-57,-3} do
 box(129,-7,z,64,4,1,ink)
 glow(129,-6,z,63,.4,1.1,gold)
end
disc(129,-3,-30,47,2,iron)
disc(129,-1.85,-30,43,.4,ink)
disc(129,-1.58,-30,39,.17,gold)
disc(129,-1.46,-30,37,.13,ink)
for _,x in {121,137} do box(x,-1.29,-30,4,.24,25,gold) end
box(129,-1.29,-30,12,.24,4,gold)
for j=1,12 do glow(129+23*math.cos(j*math.pi/6),-1.45,-30+23*math.sin(j*math.pi/6),2,1.3,2,aqua) end
disc(147,-3,-9,4,2,ink)
disc(147,5,-9,.45,15,steel)
for i=0,4 do
 local d=3.4-i*.42
 box(148+i*1.86,11-i*.4,-9,2,d,d,if i%2==0 then orange else cream,"Sock",Enum.PartType.Cylinder).CFrame*=A(0,0,-.21)
end
glow(147,13,-9,.78,1,.78,hot,"Beacon")
box(109,-2.18,-7.6,11,.65,5,orange)
for _,s in {-1,1} do
 for _,x in {105,112} do
  box(x,-2.85,-7.6+s*2.6,1,2.3,2.3,ink,"Tyre",Enum.PartType.Cylinder).CFrame*=A(0,math.pi/2,0)
  box(x,-2.85,-7.6+s*3.11,.18,1,1,steel,"Hub",Enum.PartType.Cylinder).CFrame*=A(0,math.pi/2,0)
 end
 box(109+s*3,.25,-7.6,.7,4.7,4.7,hot,"Band",Enum.PartType.Cylinder)
 oval(109+s*4.4,.25,-7.6,2.8,4.46,4.46,cream)
end
box(109,.25,-7.6,9,4.5,4.5,cream,"Tank",Enum.PartType.Cylinder)
disc(109,2.6,-7.6,2,.62,ink)
box(109,.25,-5.3,5,2,.18,hot)
box(109,.25,-5.14,2.8,.65,.2,cream)
box(116,-2,-7.6,4,.5,.6,orange)
line(V(118,-2,-7.6),V(118,.7,-7.6),.38,ink)
line(V(118,.7,-7.6),V(116,.7,-7.6),.38,ink)
local hose={V(114,.3,-7.6),V(116,-1,-7.6),V(117,-.3,-7.6),V(117,1,-7.6),V(116,1,-7.6),V(116,-2,-7.6)}
for i=2,#hose do line(hose[i-1],hose[i],.35,ink) end
-- Pump station on the west lip.
box(-92,2,-18,22,4,49,ink)
glow(-103,3,-18,.3,.5,48,aqua)
for _,x in {-97,-87} do
 for _,z in {-37,-27} do box(x,8,z,.8,8,.8,ink) end
 line(V(x,4,-27),V(x,12,-37),.55,iron)
 line(V(x,4,-37),V(x,12,-27),.55,iron)
end
disc(-92,19,-32,15,15,"BC6240").Material=Enum.Material.WoodPlanks
for _,y in {12,14,21,25,26} do disc(-92,y,-32,15.4,.46,ink) end
for i=0,5 do disc(-92,26.6+i*.63,-32,16-i*2,.7,iron) end
glow(-92,30.7,-32,1,1.3,1,hot,"Beacon")
for _,x in {-93,-91} do box(x,19,-24,.23,16,.25,ink) end
for i=1,11 do box(-92,11+i*1.4,-24,2.4,.18,.22,gold) end
box(-94,7.3,-14,12,6.6,10,"B3CFD6")
for n=0,6 do box(-94,5+n*.67,-8.95,10,.31,.2,ink) end
disc(-94,10.7,-14,9,.35,ink)
for i=0,2 do box(-94,11,-14,8,.3,1.2,iron,"Fan").CFrame*=A(0,i*math.pi/3,0) end
disc(-94,11.3,-14,2,.55,gold)
for _,x in {-86,-84} do
 local pipe=box(x,5,-15,20,1.3,1.3,"EC7948","Pipe",Enum.PartType.Cylinder)
 pipe.CFrame*=A(0,math.pi/2,0)
 disc(x,7,-25,1.3,5,"EC7948")
 for _,z in {-22,-13,-6} do box(x,5,z,1.7,1.7,.65,ink) end
end
for i=1,12 do
 local function knot(j) return V(-100+j*1.4,14-j*(12-j)*.12,-6) end
 line(knot(i-1),knot(i),.14,ink)
 if i%2==0 then glow(knot(i).X,knot(i).Y-.3,-6,.48,.65,.48,gold) end
end
for _,x in {-100,-83.2} do box(x,9,-6,.36,10,.36,ink) end
box(-92,9,-4,19,5,.6,ink)
sign(glow(-92,9,-3.61,18.6,4.55,.2,"2B193A"),"SKY  •  88","FF719D")
glow(-92,6.6,-3.5,19,.15,.2,aqua)
box(-85,4.9,-1,4.6,1.8,2.5,"C83744")
box(-85,5.83,-1,4.8,.28,2.6,hot)
box(-85,6.22,-1,1.6,.55,.32,ink)
for _,x in {-86.4,-83.6} do box(x,5.51,.28,.4,.67,.17,gold) end
disc(-86.65,6.6,-1,1,1.25,cream)
disc(-86.65,6.65,-1,1.03,.55,"368B99")
disc(-86.65,7.22,-1,1.14,.18,ink)
for _,x in {-81,81} do
 box(x,11,-39,.5,14,.5,ink)
 box(x+4,16,-39,8,3,.22,hot,"Flag")
 disc(x,6,-28,3,4,iron)
 local vent=disc(x,8,-28,3.45,.6,ink)
 vent.Name="Steam"
end

-- Lunch break. Two hard hats, open lunch boxes and a cooler in the shade.
for _,x in {-55,-45} do
 for _,s in {-1,1} do line(V(x,4.1,28+s*3),V(x,7.2,28-s*1.8),.48,ink) end
 box(x,5.45,28,.6,.6,10,ink)
end
for _,z in {23.7,32.3} do box(-50,5.95,z,14,.52,2,"AD5E42") end
for i=-1,1 do box(-50,7.35,28+1.49*i,14,.46,1.38,"DC8A55") end
disc(-51.5,4.44,22.1,2.9,.72,iron)
disc(-51.5,10.03,22.1,.36,11.65,ink)
for i=0,3 do disc(-51.5,13.5+i*.55,22.1,12-i*2.7,.59,if i%2==0 then hot else cream) end
disc(-51.5,15.7,22.1,1.2,.7,gold)
for i=1,12 do
 local a=i*math.pi/6
 oval(-51.5+5.46*math.cos(a),13.21,22.1+5.46*math.sin(a),2.52,1.13,2.52,if i%2==0 then hot else cream)
end
for _,x in {-55,-45} do
 disc(x,7.73,27,2.3,.26,gold)
 oval(x,7.94,27,2.04,1.64,2.04,"FFCC36")
 box(x,8.48,27,.4,.63,1.45,gold)
 local c=if x< -52 then mint else hot
 box(x,7.84,29,2.75,.55,1.65,c)
 box(x,8.84,28,2.75,1.85,.2,c).CFrame*=A(-.27,0,0)
 box(x,8.2,29,1.94,.32,1.14,cream)
 box(x,8.4,29,2.1,.17,1.3,"86C458")
 box(x,8.58,29,1.92,.29,1.14,cream)
 local soda=if x< -52 then x+2 else x-2
 disc(soda,8.38,28,1,1.6,hot)
 disc(soda,9.22,28,1.02,.12,steel)
end
box(-41,5.48,30,3.6,2.8,3,mint)
box(-41,7.13,30,3.84,.5,3.26,cream)
for _,x in {-42,-40} do box(x,6.67,31.54,.55,.84,.2,ink) end
for _,z in {20,27} do
 local x=if z<25 then -83 else -82.6
 local c=if z<25 then "7383A0" else "B8BACF"
 for _,s in {-1,1} do
  box(x,5.91,z+s*.35,.23,.82,.2,orange)
  oval(x,6.82,z+s*.56,2.24,1.2,.59,iron).CFrame*=A(0,0,.23)
 end
 oval(x,6.83,z,2.54,1.77,1.74,c)
 oval(x+.62,7.46,z,1.47,1.35,1.43,mint)
 oval(x+.87,8.06,z,1.49,1.48,1.46,ink)
 for _,s in {-1,1} do oval(x+1.12,8.22,z+s*.66,.26,.26,.21,gold) end
 box(x+1.67,8,z,.8,.31,.39,orange)
 box(x-1.39,6.85,z,1.48,.34,1.14,ink).CFrame*=A(0,0,-.2)
end

-- Roof nursery. Two rows of herbs, a tree in a clay pot and a swinging shop board.
for _,x in {43,67} do
 box(x,10.08,24,.55,12,.55,ink)
 disc(x,4.6,24,1.85,1,iron)
 disc(x,16.05,24,.9,.55,gold)
end
local function festoon(i)
 return V(43+i*2,16-i*(12-i)*.087,24)
end
for i=1,12 do
 local a,b=festoon(i-1),festoon(i)
 line(a,b,.18,ink).Name="Cable"
 if i<12 then
  box(b.X,b.Y-.33,24,.47,.67,.47,ink)
  glow(b.X,b.Y-1,24,.85,.95,.85,if i%3==0 then "FFA699" else "FFD477","Lantern",Enum.PartType.Ball)
 end
end
for _,x in {53,58} do box(x,11.93,24,.16,2.45,.16,ink) end
sign(glow(55.5,9.59,24,10.5,2.72,.42,"213643","SwingSign"),"BLOOM","8BFFD5")
for i,x in {48,60} do
 local z=if i==1 then 29 else 31
 box(x,5.27,z,11.2,2.4,5,"8F5546")
 box(x,6.49,z,11.6,.5,5.4,"D9824B")
 box(x,6.74,z,10.8,.13,4.6,"573A52")
 for j=-2,2 do
  local h=2.1+((i+j)%3)*.86
  local bx=x+j*2
  oval(bx,6.6+h*.37,z,2.4,h,3.5,if j%2==0 then mint else "76BF5D","Plant").CFrame*=A(0,.28,j*.18)
  oval(bx-.5,6.8,z+1.6,2.25,2.42,1.68,"43826D")
  oval(bx+.43,6.8+h*.72,z+.72,.89,.97,.91,if i==1 then hot else gold)
 end
end
disc(70,5.52,28,5.5,2.9,"B95840")
disc(70,7,28,6,.69,orange)
disc(70,9.67,28,.96,5.3,"854033")
oval(70,13.25,28,6.83,7.65,6.89,"35886C","Plant")
oval(68,12.63,29,5,5.5,5,"67B762")
oval(71.54,14.57,29.2,5,6,5,"8CCC52")
for i=1,5 do oval(66.75+i,12+i%3,31.32,1.07,1.17,1.07,orange) end
disc(42,5.08,32,2.66,2,iron)
disc(42,6.06,32,2.72,.14,aqua)
line(V(42.66,4.5,32),V(45,6.85,32),.6,steel)
line(V(41.31,5.4,32),V(40.05,6.32,32),.29,steel)
line(V(40.05,6.32,32),V(41.5,6.88,32),.29,steel)

-- Receiver station, facing in over the edge.
disc(76,4.81,-14,8,1.61,ink)
disc(76,7.7,-14,3.7,4.5,iron)
box(76.8,10,-15,2.3,2.3,2.2,orange)
local dish=CFrame.new(76,12,-14)*A(0,-.72,0)*A(.85,0,0)
local function bowl(y,r,h,c)
 disc(76,11,-14,r,h,c).CFrame=dish*CFrame.new(0,y,0)*A(0,0,math.pi/2)
end
bowl(-.98,6,1.55,iron)
bowl(-.54,9,.85,steel)
bowl(-.12,11,.62,cream)
bowl(.21,10,.22,"92AFCD")
bowl(.33,7,.18,"B8D1E1")
bowl(.43,4,.11,"7796B8")
for i=1,3 do
 local a=i*math.pi*2/3
 line(dish*V(5*math.cos(a),.23,5*math.sin(a)),dish*V(0,4.85,0),.22,ink)
end
bowl(4.84,1.63,1.45,hot)
bowl(5.7,1.31,.43,ink)
for _,x in {73,79} do
 box(x,6.83,-5,.54,5.66,.54,ink)
 line(V(x,4,-8),V(x,7.5,-5),.43,iron)
end
box(76,7.7,-5,8.5,3.6,.62,ink)
sign(glow(76,7.7,-4.63,8.2,3.3,.19,"322343"),"ORBIT","FFB448")
glow(76,9.56,-4.57,8.5,.19,.29,hot)
for i=1,2 do
 local x=78+i
 box(x,4.4,-11,5,.7,.7,orange,"Pipe",Enum.PartType.Cylinder).CFrame*=A(0,math.pi/2,0)
 disc(x,4.4,-8.4,1.1,.8,iron)
end

-- Swing stage. Hoist cables run through the winches so they remain taut at either stop.
local lift=Instance.new("Model")
lift.Name="Lift"
lift.Parent=root
local function stage(p)
 p.Parent=lift
 p.CastShadow=false
end
for _,z in {8,24} do
 box(78.6,4.6,z,4,1.2,3,iron)
 box(79,8,z,.82,6,.82,orange)
 box(82.6,11,z,9,.78,.82,gold).CastShadow=false
 line(V(79,7,z),V(85,11,z),.5,orange)
 box(86.3,11,z,1.6,1,.95,ink).CastShadow=false
 box(86.3,-9,z,.32,40,.32,steel)
 box(86.3,-29,z,.64,1.4,.64,orange)
 stage(box(86.3,-10.2,z,2.1,2.7,1.36,iron))
 stage(box(86.3,-9,z,2.36,.57,1.48,hot))
 stage(box(86.3,-7.7,z,6,.39,.42,gold))
end
stage(box(86.3,-12,16,5.9,.9,18,ink))
stage(box(86.3,-11.4,16,5.73,.42,18,gold))
for _,x in {83.6,89} do
 for _,z in {8,16,24} do stage(box(x,-9.45,z,.3,3.81,.32,gold)) end
 stage(box(x,-7.67,16,.41,.39,16,gold))
 stage(box(x,-9.31,16,.25,.25,16,orange))
end
for i=0,6 do stage(box(89.24,-11.4,10+i*2,.14,.5,1,ink)) end
stage(disc(86.8,-10.22,13,2.3,2,mint))
stage(disc(86.8,-9.22,13,2.51,.25,cream))
stage(disc(86.8,-9.05,13,2,.14,aqua))
stage(line(V(86,-11.2,18),V(84,-5.3,20),.25,steel))
stage(box(84,-5.3,20,.53,.55,3,hot))
stage(box(83.7,-5.3,20,.16,.74,3.36,ink))
for i=1,5 do
 local z=3+i*6.7
 box(81.6,-16,z,.2,30,.45,iron)
 for j=0,2 do
  box(81.64,-5-j*10,z-3.35,.24,6.7,5.83,if (i+j*3)%5==0 then "CB837F" else "374477")
 end
end

-- Cooling loop at the rear and a second fan behind the lunch table.
for _,v in {{-34.5,-29,6.8},{34.5,-29,6.8},{-74,22,10}} do
 local x,z,w=v[1],v[2],v[3]
 box(x,4.56,z,w+.6,.87,8.6,ink)
 box(x,7,z,w,4.2,8,steel)
 for i=0,4 do box(x,5.8+i*.61,z+4,w-1.3,.28,.3,iron) end
 box(x,9.12,z,w+.34,.4,8.36,cream)
 disc(x,9.42,z,w*.8,.31,iron)
 disc(x,9.61,z,w*.74,.16,ink)
 for i=0,2 do box(x,9.91,z,w*.67,.3,.99,steel,"Fan").CFrame*=A(0,i*math.pi/3,0) end
 disc(x,10.12,z,1.6,.52,gold)
 if z<0 then continue end
 for i=0,1 do
  local pz=z-1+i*2
  box(x+6.4,6+i*1.7,pz,3,1,1,orange,"Pipe",Enum.PartType.Cylinder)
  disc(x+7.7,5+i*.85,pz,1,2+i*1.7,orange)
  disc(x+7.7,4.42,pz,1.44,.66,ink)
 end
end
for _,s in {-1,1} do
 local x=55*s
 for _,z in {-34.85,-33.35} do
  box(x,4.6,z,50,1.2,1.2,orange,"Pipe",Enum.PartType.Cylinder)
  for i=0,4 do box(x+i*10-20,4.6,z,.65,1.42,1.42,iron) end
 end
 for i=-2,2 do
  local a=8*i+s*6
  box(x+a,4.12,-21.2,.7,.12,4,gold).CFrame*=A(0,-.45,0)
 end
end
end
