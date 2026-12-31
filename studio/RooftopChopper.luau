return function(root,kit)
local V,C,A,H=Vector3.new,CFrame.new,CFrame.Angles,Color3.fromHex
local rng=kit.rng
local ink,iron,cream,hot,gold,aqua="282445","526093","FFE1BA","FF5864","FFB347","40ECF1"
local box,glow,disc,line=kit.box,kit.glow,kit.disc,kit.line
local panel,sign,block=kit.panel,kit.sign,kit.block
-- Painted cyclorama. Separate bands of mist and rounded cloud banks in front.
for i=-1,1 do
 local p=box(960*i,625,if i==0 then -960 else 0,1921,1800,1,"BB7FC1")
 p.CFrame*=A(0,-i*math.pi/2,0)
 local l=panel(p,Enum.NormalId.Back,512,512)
 l.BackgroundTransparency=0 l.BackgroundColor3=Color3.new(1,1,1)
 local g=Instance.new("UIGradient",l)
 local k=ColorSequenceKeypoint.new
 g.Rotation=90
 g.Color=ColorSequence.new({k(0,H("392A86")),k(.49,H("8051CB")),k(.65,H("F27BAA")),k(.78,H("FFB26A")),k(.85,H("FFE097")),k(1,H("CA749F"))})
end
local sun=glow(-421,205,-875,3,165,165,"FF9855","Sun",Enum.PartType.Cylinder)
sun.CFrame*=A(0,2,0)
for i=1,14 do
 local x,y,z=rng:NextInteger(-680,680),rng:NextInteger(155,403),-rng:NextInteger(520,820)
 for j=-1,1 do
  local p=box(x+j*52,y-math.abs(j)*7,z+j*4,136,if j==0 then 24 else 8,43,"FFB699","Cirrus",Enum.PartType.Ball)
  p.Transparency=.42
 end
end
local heli=Instance.new("Model",root)
heli.Name="Chopper"
local function fly(p) p.Parent=heli return p end
heli.PrimaryPart=fly(box(0,0,0,18,10,9,hot,"Cabin",Enum.PartType.Ball))
fly(box(5,.8,1,10,8,8,ink,"Glass",Enum.PartType.Ball))
fly(box(-12,1,0,16,2,2,hot))
fly(box(-19,3,0,2,6,1,hot)).CFrame*=A(0,0,.45)
fly(glow(-19,6,0,1,1,1,cream,"Beacon"))
fly(box(0,5,0,1,4,1,ink))
fly(box(0,7,0,35,.5,1.4,ink,"Rotor"))
for _,x in {-4,4} do fly(box(x,-5,0,1,4,1,ink)) end
fly(box(0,-7,0,16,.8,2,ink))
fly(glow(6,-3,1,3,2,3,cream,"Lamp"))
heli:PivotTo(C(55,74,-94))
end
