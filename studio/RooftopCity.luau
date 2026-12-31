return function(root,kit)
local V,C,A,H=Vector3.new,CFrame.new,CFrame.Angles,Color3.fromHex
local rng=kit.rng
local ink,iron,cream,hot,gold,aqua="282445","526093","FFE1BA","FF5864","FFB347","40ECF1"
local box,glow,disc,line=kit.box,kit.glow,kit.disc,kit.line
local panel,sign,block=kit.panel,kit.sign,kit.block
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
end
