-- DA-134. Run in Edit. Only replaces the staging model generated here.
assert(not game.RunService:IsRunning())
local store=game.ServerStorage.SceneryStore
local old=store:FindFirstChild("HarbourNew")
assert(not old or old:GetAttribute("LagoonBuilder")==true)
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local sin,cos,pi=math.sin,math.cos,math.pi
local rng=Random.new(134)
local function r(a,b) return rng:NextNumber(a,b) end
local function model(parent,name,cf)
 local m=Instance.new("Model")
 m.Name=name m.WorldPivot=cf or C() m.Parent=parent
 return m
end
local root=model(nil,"HarbourNew")
root:SetAttribute("LagoonBuilder",true)
local n=0
local function box(m,x,y,z,w,h,d,color,rot,mat,shape)
 local p=Instance.new("Part")
 p.Anchored=true p.Locked=true p.CanCollide=false p.CanTouch=false p.CanQuery=false
 p.Size=V(w,h,d) p.CFrame=m:GetPivot()*C(x,y,z)*(rot or C())
 p.Color=Color3.fromHex(color) p.Material=Enum.Material[mat or "SmoothPlastic"]
 if shape then p.Shape=Enum.PartType[shape] end
 p.CastShadow=p.Position.Magnitude<155 and w+h+d>3
 p.Parent=m n+=1
 return p
end
local function ball(m,x,y,z,w,h,d,col,rot)
 local p=box(m,x,y,z,w,h,d,col,rot)
 Instance.new("SpecialMesh",p).MeshType=Enum.MeshType.Sphere
 return p
end
local function rod(m,a,b,w,col,mat)
 local v=b-a
 return box(m,(a.X+b.X)/2,(a.Y+b.Y)/2,(a.Z+b.Z)/2,v.Magnitude+.03,w,w,col,CFrame.lookAt(V(),v)*A(0,pi/2,0),mat,"Cylinder")
end
local function hoop(m,x,y,z,radius,w,col,flat)
 local function at(t) return V(x+radius*cos(t),y+(flat and 0 or radius*sin(t)),z+(flat and radius*sin(t) or 0)) end
 for i=1,12 do rod(m,at((i-1)*pi/6),at(i*pi/6),w,col) end
end
local white,navy,coal,orange,rope="FFFADE","103263","243142","FF6717","C89555"
local water=model(root,"Tide")
box(root,0,-3,0,2030,1,2030,"075AA1")
for i=1,4 do
 local size=1430-i*95
 local p=box(water,0,-1.55+i*.195,0,size,.12,size,({"09679F","0678AA","0789B2","0693B5","039AB5","079FAA","0DACB7","18BAC1","30CDCB"})[i],nil,nil,"Cylinder")
 p.Size=V(.14,size,size) p.CFrame=C(0,-1.55+i*.195,0)*A(0,0,pi/2) p.CastShadow=false
end
local lagoon=box(water,0,.18,0,940,.12,940,"108CAA")
local map=Instance.new("Decal",lagoon)
map.Texture="rbxassetid://80538172141936" map.Face=Enum.NormalId.Top
for i=1,2 do
 local p=box(water,0,.4+i*.04,0,850,.04,850,"1AB6C7")
 p.Transparency=1 p.CastShadow=false
 local t=Instance.new("Texture",p) t.Face=Enum.NormalId.Top
 t.Texture="rbxassetid://117608760446579" t.StudsPerTileU=if i==1 then 46 else 83
 t.StudsPerTileV=if i==1 then 19 else 42 t.Transparency=if i==1 then .38 else .69
end
for i=1,580 do
 local x,z=r(-210,210),r(-190,65)
 if math.abs(x)>82 or math.abs(z)>41 then
  local p=ball(water,x,.51,z,r(.6,4),.065,r(.1,.55),"CBFFFF",A(0,r(-.3,.3),0))
  p.Transparency=r(.1,.8) p.CastShadow=false
 end
end
local function line(m,a,b,w,col)
 local v=b-a
 local p=(a+b)*.5
 return box(m,p.X,p.Y,p.Z,w,w,v.Magnitude+.04,col,CFrame.lookAt(V(),v))
end
local function cable(m,a,b,sag,w,col)
 local last=a
 for i=1,8 do
  local p=a:Lerp(b,i/8)-V(0,sag*sin(pi*i/8),0)
  rod(m,last,p,w,col)
  last=p
 end
end
local function foam(m,x,y,z,len)
 for i=1,math.ceil(len/2) do
  local p=ball(m,x+r(-.5,.5)*len,y+r(0,.2),z+r(-1,1),r(1,5),r(.2,.78),r(.4,1.7),if i%3==0 then "81E9E6" else "E4FFFF")
  p.Transparency=r(.04,.44)
 end
end
local edge=model(root,"Edge")
for _,side in {-1,1} do
 for i=-6,6 do
  local x,z=i*12,if side>0 then 51.57 else -41.57
  local m=model(edge,"Float",C(x,1.5,z))
  hoop(m,0,0,0,1.23,.84,coal)
  rod(m,V(2,-.42,0),V(10,-.42,0),2,orange)
  for _,k in {2.4,9.6} do rod(m,V(k,-.42,0),V(k+.36,-.42,0),2.05,white) end
  if side<0 then
   box(edge,x,4.4,z+1,1.35,1,1.35,coal)
   cable(edge,V(x,4.8,z+1),V(x+12,4.8,z+1),1.65,.19,rope)
  end
  rod(m,V(-.6,if side>0 then 1.94 else 2.18,0),V(0,1,0),.24,rope)
  foam(m,5,-.91,side,12)
 end
 for i=-3,3 do
  local z=i*10
  local m=model(edge,"Float",C(side*82.52,1.62,z)*A(0,pi/2,0))
  hoop(m,0,0,0,1.32,.88,coal)
  rod(m,V(2,-.5,0),V(8,-.5,0),1.9,orange)
  foam(m,3,-1,side,11)
 end
end
for i=1,27 do
 local x,z=r(-173,173),r(-155,-54)
 if i%3==0 then z=r(-30,30) x=(i%2==0 and 1 or -1)*r(89,132) end
 local m=model(water,"Reef",C(x,.39,z)*A(0,r(-.48,.48),0))
 for j=1,6 do
  local p=ball(m,r(-10,10),0,r(-3,3),r(8,27),.17,r(3,10),if i%3==1 then "93EFE0" else "088998")
  p.Transparency=.4
 end
 for j=1,5 do
  local a,b=r(-14,14),r(-6,6)
  ball(m,a,.094,b,2.7,.12,1,"147C89")
  box(m,a+1.46,.09,b,.86,.12,.86,"147C89",A(0,.8,0))
 end
end
for i=1,12 do
 local x=(i%2==0 and -1 or 1)*r(36,144)
 local b=model(root,"Buoy",C(x,.64,-57-i%4*12))
 ball(b,0,0,0,3,2.4,3,orange)
 rod(b,V(0,.6,0),V(0,2.4,0),.64,white)
 ball(b,0,2.54,0,.94,.94,.94,"F12D26")
 foam(b,0,0,1,4)
end
local coast=model(root,"Coast")
local greens={"388C42","65B72D","89CC26","329A51"}
local stone={"9A877F","B5A08E","C2ACA0","847B82","DEC2A0"}
local function pick(a) return a[rng:NextInteger(1,#a)] end
local function rock(m,x,y,z,w,h,d,col,tilt)
 local rot=A(r(-.11,.11),r(-.38,.38),tilt or r(-.16,.16))
 box(m,x,y,z,w*.78,h,d*.79,col,rot,"Slate")
 box(m,x,y,z,w,h*.89,d*.61,col,rot*A(0,.22,0),"Slate")
 box(m,x,y,z,w*.73,h*.94,d*.96,col,rot*A(.1,-.26,.13),"Slate")
end
local function palm(m,x,y,z,h)
 if y>8 then rock(m,x,y-6,z,h*.82,13,h*.74,"739932",0) end
 local trunk=model(m,"Palm",m:GetPivot()*C(x,y,z)*A(0,r(0,6.28),r(-.32,.32)))
 for j=1,6 do
  rod(trunk,V(h*.002*(j-1)^2,h*(j-1)/6,0),V(h*.002*j^2,h*j/6,0),h*(.088-j*.006),j%2==0 and "875239" or "AA643B")
 end
 for j=1,9 do
  local t=2*pi*j/9
  local v=V(cos(t),0,sin(t))*h
  local a=V(.072*h,h,0)
  local b=a+v*.26+V(0,h*r(.04,.26),0)
  local c=a+v*r(.44,.64)-V(0,h*r(.03,.25),0)
  local color=pick(greens)
  line(trunk,a,b,.084*h,color)
  line(trunk,b,c,.067*h,color)
  for k=1,3 do
   local f=b:Lerp(c,k*.25)
   box(trunk,f.X,f.Y,f.Z,h*.145,h*.032,h*(.21-.038*k),color,A(0,-t,-.56))
  end
 end
 for j=-1,1 do ball(trunk,j*h*.056,h*.95,h*.04,h*.1,h*.12,h*.1,"734222") end
end
-- White lace follows the shallows in broken strips, leaving the impact lane clear.
for i=1,63 do
 local x,z=r(-161,161),r(-164,-59)
 local p=ball(water,x,.62,z,r(3,14),.07,r(.11,.44),"DFFFF2",A(0,r(-.28,.28),0))
 p.Transparency=.23
end
local function bluff(m,x,z,w,h,d)
 rock(m,x,h*.4-4,z,w,h*.92,d,pick(stone))
 for i=1,7 do
  local a=2*pi*i/7
  local u,v=x+cos(a)*w*.41,z+sin(a)*d*.39
  local k=r(.46,1.1)*h
  rock(m,u,k*.46-4,v,w*r(.22,.46),k,d*.42,pick(stone))
  rock(m,u,k*.93-4,v,w*.39,h*.084,d*.43,pick(greens),0)
  for j=1,4 do ball(m,u+r(-.16,.16)*w,k*.95-4,v+r(-.13,.15)*d,r(7,20),r(6,14),r(9,19),pick(greens)) end
 end
 rock(m,x,.852*h,z,w*.88,h*.12,d*.84,"61B637",0)
end
for i=1,19 do
 local a=i*pi/20
 bluff(coast,cos(a)*r(490,680),-sin(a)*r(490,675),r(90,177),r(47,159),r(94,178))
end
for _,v in {{-251,-200,134,148,92},{-180,-166,87,102,74},{-322,-118,154,84,89},{-226,-42,136,52,80},{178,-193,97,71,79},{268,-170,109,113,101},{320,-52,145,54,75}} do bluff(coast,unpack(v)) end
local arch=model(root,"Arch")
for _,side in {-1,1} do
 local x=52+side*162
 bluff(arch,x,-310,119,138,129)
 for j=1,6 do
  rock(arch,x+r(-44,44),r(-2,9),-244+r(-18,18),r(22,49),r(20,49),r(18,42),pick(stone))
 end
end
for i=0,16 do
 local a=pi*i/16
 local x=52+151*cos(a)
 local y=54+125*sin(a)
 rock(arch,x,y,-293+r(-8,8),r(45,61),r(42,62),r(62,91),pick(stone),a-pi/2)
 rock(arch,x,y+19,-279,49,13,59,pick(greens),a-pi/2)
end
for i=1,2 do
 local x,h,z=if i==1 then -228 else -166,if i==1 then 110 else 71,if i==1 then -96 else -91
 local fall=model(coast,"Falls",C(x,0,z))
 for j=-6,6 do
  local k=r(-2,2)
  box(fall,j*1.82,h/2,k,2,h,3,pick({"79E6FF","BAF9FF","E6FFFF"}),A(-.087,0,0)).Transparency=.16
  ball(fall,j*1.82,2,k+6,11,r(6,14),12,"D9FFFF").Transparency=.34
 end
 foam(fall,0,.67,12,38)
end
for i=1,34 do
 local a=i*.63
 local x=if i%2==0 then -r(146,320) else r(121,310)
 palm(coast,x,1,r(-80,-54),r(12,26))
 ball(coast,x,-3,-72,66,12,75,"F0CC89")
end
for i=1,10 do
 local x=139+i*14
 local h=r(8,14)
 local m=model(coast,"Cabana",C(x,0,-57+17*sin(i*.69))*A(0,r(-.55,.23),0))
 for _,dx in {-5,5} do for _,dz in {-4,4} do rod(m,V(dx,-2,dz),V(dx,h,dz),.75,"804328") end end
 box(m,0,h,0,16,1,14,"B87543")
 box(m,0,h+4.5,-1,12,8,10,pick({"FA633B","FFE999","31C7BA","EA5151","42ACEE"}))
 for _,dx in {-3,3} do
  box(m,dx,h+5,4.1,3.3,3.9,.42,white)
  box(m,dx,h+5,4.4,2.7,3.3,.33,navy)
  box(m,dx,h+10,0,9,1,15,pick({"E85323","E28C34","B83A2C"}),A(0,0,-dx*.14))
 end
end
for i=1,26 do
 local m=model(root,"Cloud",C(r(-640,640),r(133,254),-r(270,570)))
 for j=1,8 do ball(m,r(-44,44),r(-6,6),r(-10,10),r(32,79),r(14,42),36,"FFFEF9").Transparency=.18 end
end
-- Split faces and hanging gardens along the near coast.
local function vines(m,x,y,z,h)
 for j=1,6 do
  local v=V(x+r(-5,5),y,z+r(-2,2))
  local len=h*r(.4,1.35)
  rod(m,v,v-V(0,len,0),.58,"296132")
  for k=1,6 do
   local p=v-V(0,len*k/6,0)
   ball(m,p.X+(k%2-.5)*1.8,p.Y,p.Z,2,3,1,pick(greens),A(0,0,k%2-.5))
  end
 end
end
for i=0,26 do
 local a=pi*i/26
 local x,y=52+157*cos(a),56+125*sin(a)
 local z=-237+r(-6,7)
 rock(arch,x,y,z,28,32,33,pick(stone),a-pi/2+r(-.15,.15))
 rock(arch,x,y+15,z,27,7,32,pick(greens),a-pi/2)
 if i%3==0 then vines(arch,x,y+18,z+14,r(21,46)) end
 if i%4==1 then palm(arch,x,y+20,z,24) end
 for j=1,5 do ball(arch,x+r(-13,13),y+19,z+r(-12,14),r(6,21),r(6,12),r(7,16),pick(greens)) end
end
for _,v in {{-243,-126,132,136},{-189,-118,74,81},{-312,-78,74,95},{218,-139,139,73},{-203,-47,79,31}} do
 local x,z,w,h=unpack(v)
 for j=1,16 do
  local u=x+w*(j/16-.5)
  local ht=h*r(.6,1.08)
  local t=z+r(-8,9)
  rock(coast,u,ht*.46,t,24,ht,27,pick(stone))
  for k=1,4 do
   local level=r(.08,.89)*ht
   rock(coast,u,level,t+10,r(8,22),r(3,16),13,pick(stone))
   if k==1 then ball(coast,u,level+6,t+13,18,5,12,pick(greens)) end
  end
  ball(coast,u,ht*.94,t,25,11,24,pick(greens))
  if j%4==0 then palm(coast,u,ht*.95,t,18) vines(coast,u,ht*.94,t+12,17) end
  foam(coast,u,.6,t+18,22)
 end
end
for _,v in {{-160,-52},{-139,-61},{248,-19},{153,-46},{221,-68},{-278,-6}} do
 local x,z=unpack(v)
 for i=1,8 do
  local u,k=x+r(-19,19),z+r(-11,11)
  rock(coast,u,1,k,r(8,24),r(6,26),r(10,21),pick(stone))
  foam(coast,u,.63,k+8,15)
 end
end
-- Cape lantern and pier
local light=model(root,"Beacon",C(302,2,-71))
for j=1,7 do rod(light,V(0,(j-1)*7,0),V(0,j*7,0),19-j*1.25,if j%2==0 then "EF4932" else white) end
rod(light,V(0,48,0),V(0,51,0),17,navy)
rod(light,V(0,51,0),V(0,59,0),10,"FFDA67","Neon").Name="Lamp"
ball(light,0,60,0,16,8,16,"E62F27")
rod(light,V(0,62,0),V(0,71,0),.62,navy)
for j=1,38 do
 local x=121+4*j
 box(coast,x,5.6,-31,3.86,.63,7,"A36135")
 if j%3==0 then
  for _,z in {-34,-28} do rod(coast,V(x,-2,z),V(x,7,z),1,"653F33") end
 end
end
-- Folded shelves with warm broken strata, heavy foliage and a spray line at the feet.
local function shelf(x,y,z,w,h)
 rock(arch,x,y,z,w,h,19,pick({"8F7771","C0805D","BD9980","D5B28F","D8C0A3"}))
 rock(arch,x,y+.4*h,z+4,w*1.12,3,18,"445930")
 for i=1,9 do
  local u=x+r(-.49,.49)*w
  local k=r(4,10)
  ball(arch,u,y+.46*h,z+r(4,12),k*1.44,k,k,pick(greens))
 end
 if w>24 then vines(arch,x,y+.48*h,z+12,15) end
end
for i=1,22 do
 local a=pi*i/23
 shelf(52+159*cos(a),65+128*sin(a),-221+r(-6,6),r(17,31),r(12,23))
end
for _,side in {-1,1} do
 for j=1,21 do
  local x=52+side*r(119,193)
  local y=r(9,121)
  shelf(x,y,-223+r(-9,13),r(14,32),r(11,38))
  rock(arch,x,2,-201+r(-4,5),r(21,34),r(10,36),32,pick(stone))
  foam(arch,x,.6,-181,23)
 end
 for j=1,9 do palm(arch,52+side*r(132,200),r(109,136),-225,r(18,34)) end
end
for j=1,13 do
 local x=-325+j*12.6
 shelf(x,r(14,42),-27+r(-5,5),r(18,28),r(14,26))
 palm(coast,x,32,-25,r(14,29))
end
for _,u in {{-225,105,-90},{-164,66,-87}} do
 local x,h,z=unpack(u)
 for j=-6,6 do
  local y=h+r(-2,2)
  box(coast,x+j*1.9,y*.5,z+r(-.8,.8),2.2,y,2.8,pick({"74DCFA","CBFFFF","89DFFC","F6FFFF"}),A(-.068,0,0)).Transparency=.14
  ball(coast,x+j*1.9,y,z-2,4,4,11,"CDFFFF")
 end
 for j=1,5 do
  rock(coast,x-r(15,25),h*.53,z-6,15,h*1.21,21,pick(stone))
  shelf(x+r(-6,7),h-5,z-15,28,15)
 end
end
for _,v in {{161,-95},{-115,-118},{-207,-26},{193,-206}} do
 local x,z=unpack(v)
 for i=1,11 do
  local k=r(10,43)
  local u=x+r(-16,16)
  rock(coast,u,k*.33,z,24,k,26,pick(stone))
  ball(coast,u,k*.8,z,24,7,24,pick(greens))
  foam(coast,u,.64,z+14,21)
 end
end
-- A belt of low reefs at the open end, below the reverse-view sightline.
for i=1,19 do
 local a=i*.16
 ball(coast,430*cos(a),-1,430*sin(a),r(45,134),r(3,9),r(28,98),"159BA9")
end
for i=1,3 do
 local boat=model(root,"Skiff",C(({-102,114,-74})[i],.55,({-13,7,-77})[i])*A(0,i*.87,0))
 local col=({"FF5B22","E52C30","FFD230"})[i]
 ball(boat,0,.12,0,14,2.3,6.1,navy)
 for _,s in {-1,1} do
  rod(boat,V(-5,1.1,s*2.62),V(5,1.1,s*2.62),1.48,col)
  rod(boat,V(-5,1.1,s*2.62),V(-7,1.1,0),1.48,col)
  rod(boat,V(-4,1.86,s*2.05),V(3,1.86,s*2.05),.19,rope)
  box(boat,s*2,1.25,0,1.63,.4,4.33,white)
 end
 box(boat,5,1.46,0,1.8,2.71,2.21,coal)
 foam(boat,0,0,3,12)
end
local function bird(m,x,y,z,k)
 local b=model(m,"Gull",m:GetPivot()*C(x,y,z))
 ball(b,0,0,0,k*.5,k*.53,k*1.2,white)
 ball(b,0,k*.28,k*.37,k*.5,k*.49,k*.5,white)
 box(b,0,k*.25,k*.68,.22*k,.14*k,.34*k,orange)
 for _,s in {-1,1} do
  ball(b,s*.215*k,k*.33,k*.46,k*.09,k*.09,k*.09,coal)
  box(b,s*.63*k,k*.13,0,k*.97,k*.14,k*.52,white,A(0,0,.32*s))
  box(b,s*1.32*k,k*.19,0,k*.61,k*.12,k*.34,coal,A(0,0,-.31*s))
 end
end
for i=1,17 do bird(arch,r(-74,169),r(76,168),r(-206,-132),r(2,4.8)) end
-- The carrier faces local -X. Hull stations narrow towards the waterline and the bow.
local ship=model(root,"Carrier",C(41,0,-306)*A(0,1.24,0))
local function hull(y,h,beam,bow,col)
 box(ship,9,y,0,274,h,beam,col)
 for i=1,10 do
  local z=beam*.5*(1-(i/11)^1.65)
  box(ship,-128-bow*(i-.5)/10,y,0,bow*.105,h,z*2,col)
 end
 for _,side in {-1,1} do
  local last=V(-128,y,beam*.5*side)
  for i=1,5 do
   local pt=V(-128-bow*i/5,y,beam*.5*side*(1-(i/5)^1.65))
   local mid=(last+pt)*.5
   box(ship,mid.X,mid.Y,mid.Z,1.8,h,(last-pt).Magnitude+1,col,CFrame.lookAt(V(),last-pt))
   last=pt
  end
 end
end
hull(4,16,52,38,"BB2D24")
hull(14,6,54,40,"821F24")
hull(30,29,56,43,"102C54")
hull(43.5,3,56.6,43,"244E74")
hull(45.15,.76,57,43,white)
for _,s in {-1,1} do
 local z=28.75*s
 for i=1,52 do
  local x=145-i*5.26
  rod(ship,V(x,45,z),V(x,48,z),.34,white)
  if i%3==0 then ball(ship,x,41,z,1.35,1.35,1.35,coal) end
  if i%7==0 then box(ship,x,23,z,.44,14,.25,"19406B") end
 end
 for j=1,2 do rod(ship,V(-130,45+j*1.46,z),V(146,45+j*1.46,z),.36,white) end
 local a=model(ship,"Anchor",ship:GetPivot()*C(-119,31,z))
 hoop(a,0,7,0,1.75,.88,"E0A454")
 rod(a,V(0,6,0),V(0,-6,0),1.6,"F9AC46")
 rod(a,V(-4,4,0),V(4,4,0),1.2,"FAC567")
 for _,side in {-1,1} do rod(a,V(0,-6,0),V(side*6,-1,0),1.5,"FFBC43") end
end
local paint={"D93A22","EF7731","F8AD16","1B9CA2","1D5BB4","286FC6","B93836","14807E"}
for i=0,11 do
 if i~=9 and i~=10 then
  local x=-120+i*23
  for lane=-2,2 do
   local height=2+(i*7+lane%3)%3
   for j=1,height do
    local y,z=40.98+j*9.42,lane*10
    local col=paint[1+(i*5+lane*3+j*rng:NextInteger(1,5))%#paint]
    box(ship,x,y,z,22.48,9.22,9.7,col)
    if math.abs(lane)==2 then
     for k=-6,6 do box(ship,x+k*1.62,y,z+lane*2.43,.37,8.9,.27,col) end
     box(ship,x,y-4.4,z+lane*2.47,22.4,.33,.29,navy)
     box(ship,x-8,y+2,z+lane*2.47,3,1.4,.22,white)
    end
    if i==0 or i==11 then
     for _,k in {-3.8,-1,1,3.8} do box(ship,x+(i==0 and -11.29 or 11.29),y,z+k,.33,8,.26,"AEC1C9") end
    end
   end
  end
 end
end
box(ship,97,67,0,38,43,38,white)
for j=0,3 do
 for _,s in {-1,1} do
  for k=-3,3 do box(ship,97+4.7*k,57+j*8,s*19.2,2.25,3.14,.33,navy) end
  box(ship,97,53+j*8,s*19.1,40,.84,2,"C3D9E2")
 end
end
for _,side in {-1,1} do
 ball(ship,99,58,side*23,24,8,8,orange)
 box(ship,99,59,side*23,22,1,8.3,white)
 for _,x in {89,109} do rod(ship,V(x,54,side*26),V(x,67,side*19),.72,navy) end
end
box(ship,96,90,0,47,3,54,white)
box(ship,96,96,0,41,10,48,"183C57")
box(ship,96,102,0,46,2,53,white)
for _,s in {-1,1} do
 for i=-5,5 do box(ship,96+i*4,96,s*24.27,.65,10,1,white) end
 for i=-6,6 do box(ship,96+s*20.55,96,i*4,1,10,.65,white) end
end
rod(ship,V(96,101,0),V(96,128,0),1.75,white)
for j=1,3 do rod(ship,V(96,105+j*5,-16+j*3),V(96,105+j*5,16-j*3),1,white) end
for _,z in {-16,16} do ball(ship,93,106,z,6,6,6,white) end
box(ship,121,86,0,12,19,19,orange)
box(ship,121,97,0,13,5,20,coal)
rod(ship,V(-143,46,0),V(-143,76,0),1.4,white)
cable(ship,V(-164,45,0),V(-143,72,0),2,.54,white)
box(ship,-137,73,0,11,6,.4,orange)
-- Stowaway bath duck on the bridge.
ball(ship,88,106,9,8,5,5,"FFBB0A")
ball(ship,85,109,9,5,5,5,"FFCC11")
box(ship,82,109,9,3,1,3,orange)
for _,s in {-1,1} do ball(ship,84,110,9+s*2,.8,.8,.8,coal) end
for _,s in {-1,1} do
 for j=1,34 do
  local f=j/34
  local x=-169+44*f
  local z=s*(3+26*(1-(1-f)^1.65))
  ball(ship,x,r(1,3),z,9,r(2,7),6,"E4FFFF").Transparency=.18
  ball(ship,x,3,z+s*2,6,r(1,4),3,"82ECF5").Transparency=.23
 end
 for j=1,7 do
  box(ship,146.32,31.5+j*1.6,s*18,1,1,5,if j%2==0 then navy else white)
 end
 for j=1,5 do
  ball(ship,-126+j*7,12,s*27.8,1,1,1,white)
 end
end
for i=1,75 do
 local x=-170+i*4.26
 foam(ship,x,1,math.min(29,6+i*2),8)
 if i<9 then ball(ship,x,3,i*3.5,14,r(7,15),11,"C3FAFF").Transparency=.18 end
end
for i,color in {"FF562C","19B6A8","FFB700"} do
 local b=model(root,"Tug",C((i-2)*84,.62,-64+i%2*6)*A(0,.14*i,0))
 b:SetAttribute("Index",i)
 ball(b,0,.4,0,26,7,13,navy)
 ball(b,0,2,0,26,4.6,13.4,color)
 box(b,0,4,0,19,1,10,white)
 for _,side in {-1,1} do
  for j=-2,2 do hoop(b,j*4,2.84,side*(6.62-.31*math.abs(j)^2),1.22,.71,coal) end
 end
 box(b,0,6,0,9,4,8.7,white)
 for _,z in {-3,0,3} do box(b,-5.05,9,z,.32,3,.29,white) end
 rod(b,V(6,8,0),V(6,9,0),3.23,white)
 hoop(b,4,7,4.51,1,.42,orange)
 box(b,-1,9,0,8,3,8,navy)
 box(b,-1,11,0,10,.92,10,color)
 for j=-1,1 do
  for _,s in {-1,1} do box(b,-1+j*3.3,9,s*4,.42,3,.47,white) end
 end
 rod(b,V(6,4,0),V(6,11,0),3.1,color)
 rod(b,V(6,10,0),V(6,12,0),3.24,coal)
 for _,side in {-1,1} do
  rod(b,V(-8,5,side*4.7),V(8,5,side*4.7),.21,color)
  for j=-2,2 do rod(b,V(j*4,4,side*4.7),V(j*4,5,side*4.7),.21,white) end
  ball(b,-4,11.6,side*3.2,.9,.92,.9,"FFCD3A")
  box(b,0,6,side*4.4,3,.61,.2,color)
 end
 rod(b,V(0,11,0),V(0,16,0),.36,navy)
 ball(b,0,16,0,1.1,1.1,1.1,"FFC543")
 rod(b,V(-8,4,0),V(-8,7,0),1.25,"CE371D")
 rod(b,V(-8,7,0),V(-10,9,0),1.26,"EE4221")
 foam(b,0,0,5,25)
 local spray=model(b,"Spray",b:GetPivot()*C(-10,9,0))
 for j=1,30 do
  local u=j/30
  ball(spray,-u*49,u*(1-u)*111-9*u,0,2.6,2.2,2.2,"E1FFFF").Transparency=.25
  for k=1,3 do ball(spray,-u*49+r(-2,2),u*(1-u)*111-9*u+r(-3,2),r(-2,2),.75,.71,.66,"BBEDFF") end
 end
 if i==2 then
  for k,col in {"FF4545","FF9027","FFEB43","65FF92","56D9FF","8667EB"} do
   for j=1,31 do
    local a=pi*j/32
    ball(spray,-22+(25-k)*cos(a),-5+(25-k)*sin(a),3,3.2,1.9,1.4,col,A(0,0,a-pi/2)).Transparency=.28
   end
  end
 end
end
local corner=model(root,"Mooring",C(76,4,-1))
box(corner,0,.94,0,4.4,1.83,2.6,"D8371F")
box(corner,0,1.74,0,4.55,.34,2.72,"FF5A23")
for _,x in {-1.4,1.4} do box(corner,x,1.41,1.39,.48,.58,.2,coal) end
for _,x in {-.72,.72} do box(corner,x,2.24,0,.22,.7,.22,coal) end
box(corner,0,2.54,0,1.59,.25,.22,coal)
rod(corner,V(1.49,1.91,0),V(1.49,2.95,0),.86,white)
rod(corner,V(1.49,2.95,0),V(1.49,2.98,0),.72,"4B2819")
hoop(corner,1.97,2.5,0,.27,.12,white)
for i=1,6 do hoop(corner,3.65,.13+.155*i,2,1.26-i*.044,.21,rope,true) end
cable(corner,V(4.6,.93,2),V(6.37,-2,5),.45,.22,"815437")
for _,z in {4,6.8} do
 rod(corner,V(6.38,-5,z),V(6.38,.44,z),.24,"CBD6D5")
 rod(corner,V(6.38,.44,z),V(5.4,.44,z),.24,"CBD6D5")
end
for j=1,5 do rod(corner,V(6.38,.45-j*.88,4),V(6.38,.45-j*.88,6.8),.21,orange) end
rod(corner,V(4,0,-5),V(4,3,-5),1.24,"774225")
rod(corner,V(4,2.8,-5),V(4,3.2,-5),1.46,white)
bird(corner,4,3.65,-5,1.83)
ball(corner,-1,.033,3.8,6,.06,2.42,"589FA9").Transparency=.32
ball(corner,1,.035,4.61,3,.06,1.8,"589FA9").Transparency=.29
ball(corner,.2,.49,3,1.43,.75,1.2,"EA341A")
for _,s in {-1,1} do
 for k=1,3 do rod(corner,V(.2+s*.4,.45,3),V(.2+s*1.18,.14,2.11+k*.41),.17,"FB441A") end
 ball(corner,.2+s*1.13,.79,3.59,.68,.56,.49,"FF4422")
 ball(corner,.2+s*.29,.9,3.29,.31,.43,.32,white)
 ball(corner,.2+s*.29,.94,3.41,.17,.24,.17,coal)
end
root.WorldPivot=C()
if old then old:Destroy() end
root.Parent=store
return n
