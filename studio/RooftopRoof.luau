return function(root,kit)
local V,C,A,H=Vector3.new,CFrame.new,CFrame.Angles,Color3.fromHex
local rng=kit.rng
local ink,iron,cream,hot,gold,aqua="282445","526093","FFE1BA","FF5864","FFB347","40ECF1"
local box,glow,disc,line=kit.box,kit.glow,kit.disc,kit.line
local panel,sign,block=kit.panel,kit.sign,kit.block
-- Parapet, expansion joints and light strips.
for _,x in {-83,83} do
 box(x,3,-2,2,5,78,ink)
 glow(x,5.55,-2,1,.15,78,gold)
 for z=-36,36,12 do
  box(x,6,z,2,2,2,iron)
  glow(x,7.4,z,1.2,.9,1.2,hot,"Beacon")
 end
end
box(0,3,-42,168,5,2,iron)
glow(0,5.6,-42,167,.2,1,gold)
for x=-72,72,12 do
 box(x,4.03,-30,.1,.04,21,iron)
 box(x,6.5,-42,.5,3,.5,ink)
 glow(x,8,-42,1,.7,1,gold)
end
box(0,7,-42,168,.35,.4,ink)
for _,x in {-56,56} do
 box(x,4.06,28,19,.12,10,iron)
 for i=-3,3 do box(x+i*2,4.2,28,.65,.2,9,ink) end
end
local tower=block(0,0,1,163,81,ink,gold)
for y=-208,-3,22 do box(0,y,0,166,2,83,iron) end
for x=-78,78,13 do box(x,-109,41,1.6,219,2,"474579") end
for i,s in {"D","R","O","P"} do local l=panel(box(0,5-i*16,43,14,15,2,ink),Enum.NormalId.Back,100,100) l.Text=s l.TextColor3=H(hot) end
block(129,-30,-4,62,54,"41426A",cream)
disc(129,-3,-30,47,2,iron)
disc(129,-1.85,-30,43,.4,ink)
for _,x in {121,137} do box(x,-1.4,-30,4,.3,25,gold) end
box(129,-1.4,-30,16,.3,4,gold)
for j=1,12 do glow(129+23*math.cos(j*math.pi/6),-1,-30+23*math.sin(j*math.pi/6),2,1,2,aqua) end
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
end
