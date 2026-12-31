-- DA-128 isolated preview. Run in Edit in a local copy after installing the client modules.
assert(game.PlaceId==0 and not game.RunService:IsRunning(),"Local Edit only")
local yard=workspace.DropYard
local scenery=yard.Scenery
local old=scenery:FindFirstChild("Rooftop")
assert(not old or old:GetAttribute("Builder")=="DA-128","Unknown set")
local root=Instance.new("Model")
root.Name="Rooftop"
root:SetAttribute("Builder","DA-128")
local V,C,A,H=Vector3.new,CFrame.new,CFrame.Angles,Color3.fromHex
local rng=Random.new(128)
local ink,iron,cream,hot,gold,aqua="282445","526093","FFE1BA","FF5864","FFB347","40ECF1"
local count=0
local function box(x,y,z,w,h,d,c,name,shape)
 local p=Instance.new("Part")
 p.Name=name or "Block"
 p.Anchored=true p.Locked=true p.CanCollide=false p.CanQuery=false p.CanTouch=false
 p.CastShadow=math.abs(x)<100 and y>3 and math.abs(z)<54
 p.Color=H(c)
 p.Material=Enum.Material.SmoothPlastic
 if shape==Enum.PartType.Ball then
  Instance.new("SpecialMesh",p).MeshType=Enum.MeshType.Sphere
 elseif shape then p.Shape=shape end
 p.Size=V(w,h,d) p.CFrame=C(x,y,z)
 p.Parent=root
 count+=1
 return p
end
local function glow(...)
 local p=box(...)
 p.Material=Enum.Material.Neon
 return p
end
local function disc(x,y,z,r,h,c)
 local p=box(x,y,z,h,r,r,c,"Drum",Enum.PartType.Cylinder)
 p.CFrame*=A(0,0,math.pi/2)
 return p
end
local function line(a,b,w,c)
 local p=box(0,0,0,w,w,(b-a).Magnitude,c)
 p.CFrame=CFrame.lookAt((a+b)/2,b)
 p.CastShadow=false
 return p
end
local function panel(p,face,w,h)
 local g=Instance.new("SurfaceGui",p)
 g.Face=face g.CanvasSize=Vector2.new(w,h) g.LightInfluence=0
 g.SizingMode=Enum.SurfaceGuiSizingMode.FixedSize
 local l=Instance.new("TextLabel",g)
 l.Size=UDim2.fromScale(1,1) l.BackgroundTransparency=1 l.Text=""
 l.BorderSizePixel=0 l.Font=Enum.Font.FredokaOne l.TextScaled=true
 return l
end
local function sign(p,s,c)
 local l=panel(p,Enum.NormalId.Back,420,100)
 l.Text=s l.TextColor3=H(c)
end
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
-- City blocks. Each window field is a single typeset surface, with unlit offices.
local function windows(p,cols,rows,c,side)
 local l=panel(p,side or Enum.NormalId.Back,cols*16,rows*24)
 local t={}
 for i=1,rows do
  local row=""
  for j=1,cols do row..=if rng:NextNumber()<.52 then "█ " else "  " end
  t[i]=row
 end
 l.Text=table.concat(t,"\n") l.Font=Enum.Font.Code l.TextColor3=H(c)
 l.LineHeight=1.45 l.Parent.MaxDistance=1500 l.Parent.Brightness=.87
end
local function block(x,z,top,w,d,color,light)
 local p=box(x,(top-220)/2,z,w,top+220,d,color,"City")
 local rows=math.max(2,math.floor((top+220)/10))
 windows(p,math.floor(w/6),rows,light)
 if math.abs(x)>65 then windows(p,math.floor(d/6),rows,light,if x<0 then Enum.NormalId.Right else Enum.NormalId.Left) end
 return p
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
-- Pool, park, sports court, cinema, cafe and construction site.
local close={{-133,-46,-16},{-182,-116,12},{104,-141,-37},{181,-88,19},{-90,-188,-62},{-225,-11,-12},{140,63,-27},{-144,57,-41}}
for i,v in close do
 local x,z,y=unpack(v)
 block(x,z,y,54,54,if i%2==0 then "504576" else "37486D",cream)
 box(x,y,z,55,2,55,"876185")
 if i==1 then
  box(x,y+1,z,45,1,28,cream) glow(x,y+1.6,z,42,.3,25,aqua)
  for n=-2,2 do disc(x+n*9,y+5,z+19,7,1,hot) end
 elseif i==2 then
  for n=1,8 do box(x+rng:NextInteger(-21,21),y+5,z+rng:NextInteger(-18,18),11,13,11,"40928D","Tree",Enum.PartType.Ball) end
 elseif i==3 then
  box(x,y+1,z,48,1,31,"C25453") box(x,y+1.55,z,1,.2,31,cream)
  for _,u in {-22,22} do box(x+u,y+7,z,.5,6,9,cream) end
 elseif i==4 then sign(box(x,y+10,z,46,18,2,ink),"★  LUNA",aqua)
 elseif i==5 then
  for n=-4,4 do box(x+4*n,y+9,z,4,1,30,if n%2==0 then hot else cream) end
 elseif i==6 then
  box(x,y+27,z,5,54,5,gold) box(x,y+53,z,62,4,5,gold)
 else box(x,y+5,z,29,10,22,iron) end
end
-- Road canyons behind the bays. Leave open sight lines down the avenues.
box(0,-224,0,1940,8,1940,"382646")
for i=-6,6 do
 for _,s in {-4,4} do
  glow(i*106+s,-219,0,2.7,.25,1800,"FF9961")
  glow(0,-219,i*106+s,1800,.25,2.7,"FF9961")
 end
 for j=1,3 do
  local p=glow(rng:NextInteger(-400,400),-217,i*106+2,8,3,3,if j==1 then hot else cream,"Car")
  p:SetAttribute("Speed",if j==1 then -32 else 26)
 end
end
-- Elevated expressway catches the eye between the roof edge and the distant streets.
box(0,-63,-246,1450,4,22,ink)
for _,z in {-257,-235} do glow(0,-60,z,1450,.65,.7,"A45041") end
for i=-8,8 do
 local p=glow(i*42,-59,-246+i%2*6,7,2,3,if i%2==0 then "DB4545" else "DE944F","Car")
 p:SetAttribute("Speed",if i%2==0 then -29 else 31)
end
for i=-6,5 do
 for j=-5,1 do
  if j<=-3 or math.abs(i+.5)>2.5 then
   local x,z=i*106+52,j*106+52
   local top=rng:NextInteger(-209,-140)
   block(x,z,top,rng:NextInteger(47,82),rng:NextInteger(50,84),"494068",gold)
  end
 end
end
box(-57,-218,-374,1430,.4,43,"333E78")
box(-106,-215,-374,18,2,75,iron)
for i=-3,3 do box(-106,-214,-374+i*4,11,.2,1,cream) end
box(52,-218,-157,73,.5,69,"276560")
local colors={"554477","815483","AA6787"}
for layer=1,3 do
 for i=-11,11 do
  local x=i*77+rng:NextInteger(-9,9)
  local z=-330-layer*154+rng:NextInteger(-26,26)
  local y=rng:NextInteger(-60,48+layer*37)
  local w=rng:NextInteger(35,71)
  block(x,z,y,w,65,colors[layer],if layer==1 then gold else "FFBD90")
  if i%3==0 then
   box(x,y+8,z,w*.69,16,45,colors[layer])
   box(x,y+26,z,3,30,3,ink) glow(x,y+42,z,4,4,4,hot)
  elseif i%3==1 then glow(x,y,z,w,1,66,if layer==1 then "369093" else "C37745") end
 end
end
for _,s in {-1,1} do
 for j=1,18 do
  local x=s*rng:NextInteger(330,790)
  block(x,-j*33+150,rng:NextInteger(-48,112),49,31,colors[j%3+1],cream)
 end
 for j=1,4 do
  local p=box(s*j*74,-40-j*10,-200+j*52,123,5,43,"FFAFA3","Mist",Enum.PartType.Ball)
  p.Transparency=.72
 end
end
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
assert(count<=900,tostring(count))
if old then old:Destroy() end
root.Parent=scenery
return count
