return function(root,kit)
local V,C,A,H=Vector3.new,CFrame.new,CFrame.Angles,Color3.fromHex
local rng=kit.rng
local ink,iron,cream,hot,gold,aqua="282445","526093","FFE1BA","FF5864","FFB347","40ECF1"
local box,glow,disc,line=kit.box,kit.glow,kit.disc,kit.line
local panel,sign,block=kit.panel,kit.sign,kit.block
-- SKY 88. Nose points down local +X, starboard is +Z.
local red,scarlet,shade,white,glass="E51D24","FF3523","931432","FFF0CD","15385A"
local ball,tube=Enum.PartType.Ball,Enum.PartType.Cylinder
local function model(parent,name)
 local m=Instance.new("Model",parent)
 m.Name=name
 return m
end
local heli=model(root,"Chopper")
local count=0
local function fit(p,parent)
 p.Parent=parent or heli
 p.CastShadow=false
 count+=1
 return p
end
local function part(...) return fit(box(...)) end
local function rod(a,b,w,c) return fit(line(a,b,w,c)) end
local function light(...) return fit(glow(...)) end
local function decal(p,side,text,c,w,h)
 local l=panel(p,if side>0 then Enum.NormalId.Back else Enum.NormalId.Front,w,h)
 l.Text=text l.TextColor3=H(c)
 l.Parent.MaxDistance=320
 l.Font=Enum.Font.GothamBlack
end
-- Torpedo fuselage, cutaway canopy and rounded chin.
heli.PrimaryPart=part(0,0,0,7.2,7.7,7.7,red,"Cabin",tube)
part(-3.55,0,0,10,7.68,7.68,red,"Cowl",ball)
part(4.96,-1.56,0,9.24,4.35,7.72,scarlet,"Nose",ball)
part(1,-2.72,0,13.4,2.6,5.6,shade,"Keel",ball)
part(5,-.85,0,9.14,1.39,7.83,white,"Cheatline",ball)
local canopy=part(5,.49,0,8.55,6.66,7.58,"16517C","Canopy",ball)
canopy.Transparency=.51
canopy.Reflectance=.12
local last=V(9.14,-.53,0)
for i=1,6 do
 local a=-.31+i*.365
 local nextPoint=V(5+4.32*math.cos(a),.49+3.37*math.sin(a),0)
 rod(last,nextPoint,.22,ink)
 last=nextPoint
end
-- Headset, gold helmet, visor and dash.
part(4.18,.6,1.22,.76,3.83,2.28,ink,"Seat")
part(5.14,.12,1.22,1.56,1.75,1.98,iron,"Pilot",ball)
part(5.47,1.69,1.22,2.1,2.04,2.12,"FFCF38","Helmet",ball)
part(6.19,1.72,1.22,1.04,.95,1.96,ink,"Visor",ball)
light(6.62,1.91,1.45,.15,.15,.84,aqua,"Glint",ball)
part(5.45,2.48,1.22,1.49,.57,.48,white,"Stripe",ball)
part(5.46,1.57,1.22,.88,.83,2.05,iron,"Headset",ball)
part(7,.03,0,1.14,1.17,5.22,ink,"Dash",ball)
light(6.68,.52,0,.28,.07,3.71,aqua)
-- Twin turbine cowls, cooling louvres and door rails.
for _,s in {-1,1} do
 part(-1.14,3.45,s*1.34,8.56,3.44,2.94,scarlet,"Turbine",ball)
 part(-4.79,3.35,s*1.34,2.6,1.53,1.53,iron,"Jet",tube)
 part(-6.12,3.35,s*1.34,.1,1.18,1.18,ink,"Exhaust",tube)
 for i=0,2 do
  part(-2.55+i*.56,3.89,s*2.73,.28,1.05,.16,shade,"Vent").CFrame*=A(0,0,-.34)
 end
 part(.07,-.03,s*3.4,7.52,4.84,.64,shade,"Door seal")
 part(.07,-.04,s*3.45,7.35,4.67,.64,red,"Door")
 part(.07,1.09,s*3.58,6.95,2.47,.47,ink,"Gasket")
 for _,x in {-1.65,1.78} do
  part(x,1.08,s*3.79,3.17,2.13,.12,glass,"Window").Reflectance=.13
  part(x,1.89,s*3.865,3.06,.2,.05,"4C86A6")
 end
 part(3.61,1.07,s*3.69,.24,3.26,.31,scarlet,"Pillar").CFrame*=A(-s*.25,0,0)
 part(-2.67,-.42,s*3.87,.98,.14,.19,ink,"Latch")
 local placard=part(.2,-1.23,s*3.57,8.2,1.28,.78,white,"Stripe")
 decal(placard,s,"SKY 88 NEWS","AF1531",610,100)
 rod(V(-3.83,-1.23,s*3.61),V(-5.93,-.72,s*3.39),.59,white)
 rod(V(-5.8,-.75,s*3.39),V(-7.35,.01,s*2.59),.59,white)
 rod(V(-7.24,-.04,s*2.61),V(-8.36,.76,s*1.05),.59,white)

 light(-4.32,.21,s*3.8,.96,.57,.43,if s>0 then "29FFA5" else "FF1F16","Nav",ball)
 -- Kicked-up skid ends and swept support struts.
 for _,x in {-3.12,3.05} do
  rod(V(x,-2.1,s*2.47),V(x-.9,-5.54,s*3.97),.38,iron)
 end
 rod(V(-6.52,-5.51,s*3.97),V(5.65,-5.51,s*3.97),.45,ink)
 rod(V(5.57,-5.51,s*3.97),V(6.74,-5.18,s*3.97),.45,ink)
 rod(V(6.62,-5.22,s*3.97),V(7.43,-4.45,s*3.97),.45,ink)
 rod(V(-6.49,-5.51,s*3.97),V(-7.48,-5.16,s*3.97),.45,ink)
end
-- Swept tail and horizontal stabilisers.
rod(V(-5,.99,0),V(-20.85,2.57,0),1.22,red)
part(-11.76,.86,0,13.6,1.77,1.71,red,"Boom").CFrame*=A(0,0,-.19)
part(-9.7,.34,0,8.45,2.89,2.68,red,"Fairing",ball).CFrame*=A(0,0,-.17)
for _,s in {-1,1} do
 rod(V(-8.19,.69,s*1.2),V(-12.14,1.22,s*1.13),.49,white)
 rod(V(-12.08,1.22,s*1.13),V(-18.84,2.41,s*.68),.49,white)
end
part(-20.21,3.6,0,1.91,6.52,.58,scarlet,"Fin").CFrame*=A(0,0,.37)
part(-21.01,5.66,0,1.96,.76,.62,white,"Band").CFrame*=A(0,0,.37)
light(-21.45,6.79,0,1,.57,.63,"FF1D19","TailLight",ball)
part(-16.6,2.03,0,2.19,.32,9.42,red,"Stabilizer")
for _,s in {-1,1} do
 part(-16.66,2.14,s*4.56,2.21,.54,.46,shade,"Root")
 part(-17.02,3.02,s*4.56,.96,2.68,.34,scarlet,"Winglet").CFrame*=A(0,0,.42)
 part(-17.48,4.05,s*4.56,1,.46,.36,white,"Tip").CFrame*=A(0,0,.42)
end
part(-20,2.61,.29,1.9,.86,.86,iron,"Axle",tube).CFrame*=A(0,math.pi/2,0)
local tail=model(heli,"TailRotor")
tail.PrimaryPart=fit(box(-20,2.61,1.45,.82,.82,.77,white,"Hub",ball),tail)
for i=1,3 do
 local cf=C(-20,2.61,1.26)*A(0,0,i*math.pi*2/3)
 fit(box(0,0,0,2.88,.42,.17,ink),tail).CFrame=cf*C(1.48,0,0)
 fit(box(0,0,0,.54,.44,.19,gold),tail).CFrame=cf*C(2.97,0,0)
end
-- Main shaft, swashplate and four capped blades.
fit(kit.disc(0,4.73,0,2.96,.63,shade))
fit(kit.disc(0,5.76,0,.75,2.19,iron))
fit(kit.disc(0,5.64,0,1.86,.42,ink))
local rotor=model(heli,"Rotor")
rotor.PrimaryPart=fit(box(0,6.86,0,2.02,1.29,2.02,ink,"Hub",ball),rotor)
fit(kit.disc(0,7.42,0,1.38,.33,red),rotor)
for i=1,4 do
 local cf=C(0,6.86,0)*A(0,i*math.pi/2+.46,0)
 fit(box(0,0,0,3.16,.47,.56,iron),rotor).CFrame=cf*C(1.66,0,0)
 fit(box(0,0,0,13.46,.18,.93,ink),rotor).CFrame=cf*C(9.76,0,0)
 fit(box(0,0,0,1.11,.19,.95,gold),rotor).CFrame=cf*C(16.93,0,0)
end
local blur=fit(kit.disc(0,6.78,0,34.89,.07,white))
blur.Name="Blur" blur.Transparency=1
-- Gimballed searchlamp. Its local -Z is the optical axis.
part(6.38,-3.58,0,.83,1.77,.83,iron,"Mount")
local lamp=model(heli,"Lamp")
lamp.PrimaryPart=fit(box(6.38,-4.56,0,2.25,2.25,2.25,ink,"Gimbal",ball),lamp)
fit(box(6.38,-4.56,-.8,.69,2,2,iron,"Rim",tube),lamp).CFrame*=A(0,math.pi/2,0)
fit(glow(6.38,-4.56,-1.2,.18,1.68,1.68,white,"Lens",tube),lamp).CFrame*=A(0,math.pi/2,0)
lamp:PivotTo(C(6.38,-4.56,0)*A(0,-1.57,0)*A(-.78,0,0))
assert(count<=120,tostring(count))
heli:PivotTo(C(55,74,-94))

-- A wide horizon without a corner in the crowd camera's field of view.
local function horizon(x,z,yaw)
 local p=box(x,625,z,1984,1800,1,"BB7FC1","Sky")
 p.CFrame*=A(0,yaw,0)
 local l=panel(p,Enum.NormalId.Back,128,512)
 l.Parent.MaxDistance=5000
 l.BackgroundTransparency=0 l.BackgroundColor3=Color3.new(1,1,1)
 local g=Instance.new("UIGradient",l)
 local k=ColorSequenceKeypoint.new
 g.Rotation=90
 g.Color=ColorSequence.new({k(0,H("392A86")),k(.49,H("8051CB")),k(.65,H("F27BAA")),k(.78,H("FFB26A")),k(.85,H("FFE097")),k(1,H("CA749F"))})
end
for _,side in {-1,1} do
 horizon(side*992,-960,0)
 horizon(side*992,960,math.pi)
 horizon(side*1984,0,-side*math.pi/2)
end
local sun=glow(-421,236,-875,3,159,159,"FFA657","Sun",tube)
sun.CFrame*=A(0,2,0)
-- Opaque scallops share a thin peach edge on the sunward side.
for _,v in {
 {-990,340,-718,1.25,{23,68,113,42,16}},
 {-696,234,-619,.9,{15,43,66,82,37}},
 {-371,376,-635,.75,{13,66,42,32,15}},
 {-207,198,-749,.62,{25,51,29,19,9}},
 {60,273,-677,.97,{18,55,92,44,24}},
 {336,393,-692,1.26,{13,32,69,86,39}},
 {535,181,-612,.95,{27,65,32,37,11}},
 {810,315,-691,1.22,{18,41,89,45,31}},
} do
 local x,y,z,k,heights=table.unpack(v)
 local edge=if x< -421 then 1 else -1
 for j,h in heights do
  local w=rng:NextInteger(82,117)*k
  local cx=x+(j-3)*47*k
  local cy=y+h*.37*k
  local cz=z+(j%2)*8
  if h>50 then
   glow(cx+edge*4,cy+5,cz-7,w,h*k+3,31,"FF955D","Cloud rim",ball)
  end
  box(cx,cy,cz,w,h*k,41,if j%2==1 then "FFAE9F" else "F099B4","Cloud",ball)
 end
 box(x-35*k,y-4*k,z+24,311*k,12*k,45,"EE93AA","Wisp",ball)
 box(x+65*k,y-14*k,z+18,207*k,4*k,36,"FFC692","Wisp",ball).Transparency=.35
end
for _,v in {V(-257,-23,-129),V(266,-30,-148),V(-60,2,-368),V(176,-15,-357)} do
 for i=-1,1 do
  local p=box(v.X+i*46,v.Y-i*3,v.Z,132,if i==0 then 13 else 6,37,"FFB8BB","Mist",ball)
  p.Transparency=.68
 end
end
-- Park occasional visitors beneath the streets until their cue.
local airship=model(root,"Blimp")
local function float(p) p.Parent=airship p.CastShadow=false return p end
airship.PrimaryPart=float(box(0,0,0,82,26,24,white,"Envelope",ball))
float(box(0,0,0,81.6,11,25,"F15C42","Belt",ball))
float(box(-1,-12,0,19,7,9,ink,"Gondola"))
float(box(-1,-12,0,17,3,9.4,aqua))
float(box(-36,2,0,10,32,1.7,red,"Fin")).CFrame*=A(0,0,.28)
float(box(-35,0,0,11,1.6,34,red,"Wing"))
for _,x in {-24,24} do float(box(x,-15,0,.6,17,.6,ink)) end
local banner=float(box(0,-29,0,86,16,.45,ink,"Banner"))
sign(banner,"DROP ANYTHING!",gold)
airship:PivotTo(C(0,-389,0))
for i=1,5 do
 local bird=model(root,"Pigeon")
 local body=box(0,-370,0,1.05,1.02,2.8,ink,"Body",ball)
 body.Parent=bird
 bird.PrimaryPart=body
 for _,s in {-1,1} do
  box(s*1.62,-370,0,3.22,.32,1.2,if i%2==0 then cream else iron,if s==1 then "Right" else "Left").Parent=bird
 end
end
for i=1,3 do
 box(-563+i*110,161+i%2*75,-350,1,1,1,cream,"Firework").Transparency=1
end
end
