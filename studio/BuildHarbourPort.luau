-- DA-134: upgrade the existing Harbour in an isolated edit copy. Keep the original intact.
assert(game.PlaceId==0 and not game.RunService:IsRunning(),"Local Edit only")
local store=game.ServerStorage.SceneryStore
local scenery=workspace.DropYard.Scenery
local old=scenery.Harbour
local backup=store:FindFirstChild("HarbourBeforePort")
assert((not backup and not old:GetAttribute("Port134")) or (backup and old:GetAttribute("Port134")),"Check Harbour source")
local source=backup or old
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local sin,cos,pi=math.sin,math.cos,math.pi
local rng=Random.new(134)
local function r(a,b) return rng:NextNumber(a,b) end
local function model(parent,name,cf)
 local m=Instance.new("Model")
 m.Name=name m.WorldPivot=cf or C() m.Parent=parent
 return m
end

local root=model(nil,"Harbour")
root:SetAttribute("Port134",true)
local function box(m,x,y,z,w,h,d,color,rot,mat,shape)
 local p=Instance.new("Part")
 p.Anchored=true p.Locked=true p.CanCollide=false p.CanTouch=false p.CanQuery=false
 p.Size=V(w,h,d) p.CFrame=m:GetPivot()*C(x,y,z)*(rot or C())
 p.Color=Color3.fromHex(color) p.Material=Enum.Material[mat or "SmoothPlastic"]
 if shape then p.Shape=Enum.PartType[shape] end
 p.CastShadow=p.Position.Magnitude<155 and w+h+d>3
 p.Parent=m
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

-- Keep the dock's markings and cargo. Round the original eight island silhouettes.
for _,p in source:GetChildren() do
 if p.Name=="Cloud" or p.Name=="Trunk" or p.Name=="TreeBlock" or p.Name:sub(1,6)=="Island" then continue end
 p:Clone().Parent=root
end
local water=model(root,"Tide",C(0,.57,0))
local shoal=box(water,0,.18,0,1790,.12,1790,"108CAA")
local map=Instance.new("Decal",shoal)
map.Texture="rbxassetid://80538172141936" map.Face=Enum.NormalId.Top map.Transparency=.19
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
  foam(m,5,-.53,side,12)
 end
 for i=-3,3 do
  local z=i*10
  local m=model(edge,"Float",C(side*82.52,1.62,z)*A(0,pi/2,0))
  hoop(m,0,0,0,1.32,.88,coal)
  rod(m,V(2,-.5,0),V(8,-.5,0),1.9,orange)
  foam(m,3,-.58,side,11)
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
 local b=model(root,"Buoy",C(x,1.06,-57-i%4*12))
 ball(b,0,0,0,3,2.4,3,orange)
 rod(b,V(0,.6,0),V(0,2.4,0),.64,white)
 ball(b,0,2.54,0,.94,.94,.94,"F12D26")
 foam(b,0,0,1,4)
end
local function pick(a) return a[rng:NextInteger(1,#a)] end
-- White lace follows the shallows in broken strips, leaving the impact lane clear.
for i=1,63 do
 local x,z=r(-161,161),r(-164,-59)
 local p=ball(water,x,.62,z,r(3,14),.07,r(.11,.44),"DFFFF2",A(0,r(-.28,.28),0))
 p.Transparency=.23
end
for i,pos in {V(-205,0,-189),V(-110,0,-21),V(-86,0,-204),V(69,0,-194),V(105,0,-23),V(148,0,-184),V(187,0,-195),V(229,0,-183)} do
 local m=model(root,"Islet",C(pos)*A(0,r(-.65,.65),0))
 ball(m,0,.2,2,30,5,23,"FFE0A1")
 ball(m,0,2,-1,24,8,17,"707D96")
 for j=1,11 do
  local a=j*2*pi/11
  local x,z=cos(a)*10,sin(a)*7
  if z<5 or i%2==1 then
   ball(m,x,2,z,r(5,10),r(4,8),7,pick({"74839A","A6A8B3","8E93A5"}),A(0,a,.21))
   ball(m,x*.9,5,z*.93,7,r(2,4),6,"8FD65D")
  else ball(m,x,1.7,z+2,2,1.6,2.2,"B7B2AB") end
  foam(m,x*1.38,1,z*1.5,5)
 end
 ball(m,0,5.4,-1,22,3.6,16,"9CDA49")
 for j=1,2+i%2 do
  local x,z,h=-8+j*4,r(-4,1),r(4,8)
  rod(m,V(x,5,z),V(x+.5,h+7,z),1.13,"87472F")
  for _,s in {-1,1} do
   rod(m,V(x,7+h*.5,z),V(x+s*2,7+h,z),.56,"8E533A")
   ball(m,x+s*1.82,h+7,z,5.6,5.1,5.4,if s<0 then "369B54" else "5ABD47")
  end
  ball(m,x+.6,h+9,z-.5,6.1,5.5,5.75,"83D542")
 end
 for j=1,12 do
  local x,z=r(-9,9),r(1.6,4.4)
  ball(m,x,6,z,3.12,r(2.2,4),3,pick({"28A763","479E42","76BA39"}))
  if j%2==0 then ball(m,x,7,z+1,.69,.66,.62,"FFAF37") end
 end
 m:ScaleTo(if i==5 then .74 else r(.72,1.11))
end
-- Opaque cumulus lobes share one fill so there are no translucent seams.
for i=1,24 do
 local m=model(root,"Cloud",C(r(-585,585),r(102,245),-r(248,481)))
 for j=-3,3 do
  local h=64-math.abs(j)*13+r(-6,6)
  local p=ball(m,j*18,h*.34,r(-6,6),h*.58+27,h,h*.72,"F5FCFF")
  p.CastShadow=false
 end
 m:ScaleTo(r(.52,1.07))
end
for i=1,3 do
 local boat=model(root,"Skiff",C(({-100,114,-74})[i],1,({9,12,-76})[i])*A(0,i*.87,0))
 local col=({"FF5B22","E52C30","FFD230"})[i]
 ball(boat,0,.12,0,14,2.3,6.1,navy)
 for _,s in {-1,1} do
  rod(boat,V(-5,1.1,s*2.62),V(5,1.1,s*2.62),1.48,col)
  rod(boat,V(-5,1.1,s*2.62),V(-7,1.1,0),1.48,col)
  rod(boat,V(-4,1.86,s*2.05),V(3,1.86,s*2.05),.19,rope)
  box(boat,s*2,1.25,0,1.63,.4,4.33,white)
 end
 box(boat,5,1.46,0,1.8,2.71,2.21,coal)
 if i==1 then
  box(boat,1,3.5,0,5,3.81,4.65,white)
  box(boat,1,4,0,5.22,1.64,4.81,navy)
  box(boat,1,5.51,0,6,.48,5.22,orange)
  rod(boat,V(2,5.8,0),V(2,9,0),.21,white)
  hoop(boat,2,3,2.65,.93,.34,orange)
 end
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

local flock=model(root,"Flock")
for i=1,24 do bird(flock,r(-203,195),r(38,109),r(-175,-68),r(2.1,4.1)) end
-- The carrier faces local -X. Hull stations narrow towards the waterline and the bow.
local ship=model(root,"Carrier",C(246,0,-125))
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
local freight={"AFBCC8","EAAD8A","F1C265","6BAAAF","679CC7","99BFDB","D8917B","8CBFB5"}
local paint={"D93A22","EF7731","F8AD16","1B9CA2","1D5BB4","286FC6","B93836","14807E"}
for i=0,11 do
 if i>0 and i<9 then
  local x=-120+i*23
  for lane=-2,2 do
   local height=({2,4,5,5,4,6,5,3})[i]-(if math.abs(lane)==2 and i%2==0 then 1 else 0)
   for j=1,height do
    local y,z=40.98+j*9.42,lane*10
    local col=freight[1+(i*5+lane*3+j*rng:NextInteger(1,5))%#paint]
    box(ship,x,y,z,22.48,9.22,9.7,col)
    if math.abs(lane)==2 then
     for k=-6,6 do box(ship,x+k*1.62,y,z+lane*2.43,.37,8.9,.27,col) end
     box(ship,x,y-4.4,z+lane*2.47,22.4,.33,.29,"778BA0")
     box(ship,x-8,y+2,z+lane*2.47,3,1.4,.22,white)
    end
    if i==1 or i==8 then
     for _,k in {-3.8,-1,1,3.8} do box(ship,x+(i==1 and -11.29 or 11.29),y,z+k,.33,8,.26,"AEC1C9") end
    end
   end
  end
 end
end
local bridge=model(ship,"Bridge",ship:GetPivot()*C(0,22,0))
box(ship,97,57,0,38,24,38,white)
box(bridge,97,67,0,38,43,38,white)
for j=0,3 do
 for _,s in {-1,1} do
  for k=-3,3 do box(bridge,97+4.7*k,57+j*8,s*19.2,2.25,3.14,.33,navy) end
  box(bridge,97,53+j*8,s*19.1,40,.84,2,"C3D9E2")
 end
end
for _,side in {-1,1} do
 ball(bridge,99,58,side*23,24,8,8,orange)
 box(bridge,99,59,side*23,22,1,8.3,white)
 for _,x in {89,109} do rod(bridge,V(x,54,side*26),V(x,67,side*19),.72,navy) end
end
box(bridge,96,90,0,47,3,54,white)
box(bridge,96,96,0,41,10,48,"183C57")
box(bridge,96,102,0,46,2,53,white)
for _,s in {-1,1} do
 for i=-5,5 do box(bridge,96+i*4,96,s*24.27,.65,10,1,white) end
 for i=-6,6 do box(bridge,96+s*20.55,96,i*4,1,10,.65,white) end
end
rod(bridge,V(96,101,0),V(96,128,0),1.75,white)
for j=1,3 do rod(bridge,V(96,105+j*5,-16+j*3),V(96,105+j*5,16-j*3),1,white) end
for _,z in {-16,16} do ball(bridge,93,106,z,6,6,6,white) end
-- The wing extends beyond the cargo, with a pair of davits on each side.
for _,s in {-1,1} do
 box(bridge,96,90,29*s,52,3,8,white)
 for _,x in {78,114} do
  rod(bridge,V(x,76,s*18),V(x,90,s*31),1.6,white)
  rod(bridge,V(x,91,s*31),V(x,95,s*31),.57,white)
 end
 rod(bridge,V(78,95,s*31),V(114,95,s*31),.54,white)
 ball(ship,94,67,s*28,30,10,9,orange)
 box(ship,94,68,s*28,26,1,9.4,white)
 for j=-3,3 do ball(ship,94+j*3,70,32*s,1.52,1.5,.5,navy) end
 for _,x in {81,107} do
  rod(ship,V(x,61,s*31),V(x,76,s*20),1.4,white)
 end
 -- Swept gunwales and a raised forecastle clear of cargo.
 local a=V(-109,45,s*28)
 for j=1,14 do
  local u=j/14
  local b=V(-109-62*u,45+10*u*u,s*28*(1-math.max(0,(u-.3)/.7)^1.65))
  local mid=(a+b)/2
  local cf=CFrame.lookAt(V(),b-a)
  box(ship,mid.X,mid.Y-5,mid.Z,1.65,10.5,(b-a).Magnitude+.62,"103263",cf)
  rod(ship,a,b,1.42,white)
  rod(ship,a,a+V(0,3,0),.5,white)
  rod(ship,a+V(0,3,0),b+V(0,3,0),.48,white)
  a=b
 end
 for j=1,4 do ball(ship,-113+j*5,39,s*28.2,2.1,2.1,1.1,"89D8ED") end
end
box(ship,129,72,0,19,54,18,white)
for j,col in {"ED532B","FFF3D6","F05929","202E45"} do
 box(ship,130+j,91+j*7,0,18,7.2,20,col,A(0,0,-.14))
end
for _,z in {-5,5} do rod(ship,V(134,121,z),V(134,125,z),6,coal) end
rod(ship,V(-143,46,0),V(-143,91,0),1.8,white)
for j=0,2 do
 rod(ship,V(-143,75+j*6,-12+j*3),V(-143,75+j*6,12-j*3),.91,white)
end
for _,s in {-1,1} do
 cable(ship,V(-167,54,0),V(-143,87,s*3),1,.65,white)
 cable(ship,V(-107,46,s*21),V(-143,87,s*3),2,.61,white)
end
box(ship,-135,88,0,14,7,.55,orange)
-- Stowaway bath duck on the bridge.
ball(bridge,88,106,9,8,5,5,"FFBB0A")
ball(bridge,85,109,9,5,5,5,"FFCC11")
box(bridge,82,109,9,3,1,3,orange)
for _,s in {-1,1} do ball(bridge,84,110,9+s*2,.8,.8,.8,coal) end
for _,s in {-1,1} do
 for j=1,7 do
  box(ship,146.32,31.5+j*1.6,s*18,1,1,5,if j%2==0 then navy else white)
 end
 for j=1,5 do
  ball(ship,-126+j*7,12,s*27.8,1,1,1,white)
 end
end
for _,side in {-1,1} do
 for j=1,48 do
  local u=j/48
  local z=side*(32*(1-(1-u)^2)+9*u)
  ball(ship,-172+76*u,1.8+3*sin(pi*u),z,14,1.15,2.5,"E1FFFF",A(0,-side*(1-u)*.76,.1)).Transparency=.16
  foam(ship,-172+76*u,1.1,z+side*2,6)
 end
 for j=1,40 do foam(ship,-100+j*6,1,side*29,8) end
end
ship:ScaleTo(1.06)
for i,color in {"FF562C","19B6A8","FFB700"} do
 local b=model(root,"Tug",C((i-2)*84,1,-64+i%2*6)*A(0,.14*i,0))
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

-- Working quays. Keep the centre channel open, with a low skyline behind it.
local red,blue,gold,steel="E73726","1968A9","FFB616","54768E"
local port=model(root,"Terminals")
local function lamp(m,x,y,z,w)
 box(m,x,y,z,w,.58,w,"FFEA9A").Name="Lamp"
end
local function cargo(m,x,y,z,color,fine)
 box(m,x,y,z,18,7.6,7.8,color)
 box(m,x,y+3.59,z,18.14,.4,7.9,white).Transparency=.72
 if fine then
  for _,s in {-1,1} do
   for k=-7,7 do box(m,x+k*1.14,y,z+s*3.94,.3,7,.19,color) end
   for _,u in {-3,-.68,.68,3} do box(m,x+s*9.05,y,z+u,.19,7.18,.18,"9BAAB1") end
   box(m,x+5.9,y+2,z+s*4,3.3,1.43,.18,white)
  end
 end
end
local function yardCrane(x,z,scale,yaw)
 local m=model(port,"Gantry",C(x,6,z)*A(0,yaw,0))
 for _,s in {-1,1} do
  for _,j in {-1,1} do
   box(m,s*16,2,j*9,8,4,5,coal)
   line(m,V(16*s,3,j*9),V(6*s,54,j*5),3.7,red)
   line(m,V(12*s,21,j*7),V(9*s,34,j*6),3.93,white)
   line(m,V(12*s,21,j*7),V(-5*s,49,j*5),1.3,red)
  end
  box(m,0,48,s*5,32,4,4,red)
  line(m,V(-9,56,s*5),V(3,81,s*2),2.4,red)
  line(m,V(19,56,s*5),V(3,81,s*2),2.4,red)
  for _,dx in {-48,-25,37,60} do rod(m,V(3,81,s*2),V(dx,57,s*4),.36,coal) end
  for k=-8,9 do
   local x0=k*6
   line(m,V(x0,52,s*4),V(x0+6,57,s*4),1,if k%4<2 then red else white)
   line(m,V(x0,57,s*4),V(x0+6,52,s*4),.86,red)
  end
 end
 for j=-4,4 do
  for _,h in {52,57} do box(m,6+j*12,h,0,12,1.54,9,if j%2==0 then red else white) end
 end
 box(m,3,81,0,8,3,7,white)
 lamp(m,3,83,0,1.5)
 box(m,-40,47,0,13,9,9,red)
 box(m,-40,48,4.6,10,4,.51,navy)
 box(m,-40,44,0,14,2,10,white)
 local platform=model(m,"Spreader",m:GetPivot()*C(26,24,0))
 cargo(platform,0,0,0,pick(paint),true)
 box(platform,0,4.7,0,16,1.6,7,gold)
 for _,dx in {-7,7} do
  box(platform,dx,6,0,2.6,2.1,5,coal)
  rod(m,V(26+dx,30,0),V(26+dx,52,0),.43,navy).Name="Hoist"
 end
 box(m,26,54,0,19,5,11,gold)
 m:ScaleTo(scale)
end
local function shed(x,z,yaw,col)
 local m=model(port,"Warehouse",C(x,6,z)*A(0,yaw,0))
 box(m,0,10,0,46,20,28,"F2E2C6")
 for _,s in {-1,1} do
  box(m,s*12,23,0,26,1.9,32,col,A(0,0,-s*.27))
  for i=1,6 do box(m,s*(i*3.72-1.86),20+(6-i)*.5,0,3.74,(6-i)*1.05+1,28,"F2E2C6") end
  box(m,s*22.5,10,14.2,1.36,20,.7,col)
 end
 for j=-1,1 do
  box(m,j*14,6,14.24,12,12,1,col)
  box(m,j*14,5.5,14.85,10.5,10,.4,navy)
  for i=1,6 do box(m,j*14,7+i*.76,15.23,10,.65,.24,steel) end
  box(m,j*14,16,14.35,10,3,.94,"40789A")
  lamp(m,j*14,13,15.36,1.3)
 end
end
for _,s in {-1,1} do
 local q=model(port,"Quay",C(279*s,0,-50))
 box(q,0,1,0,296,9,52,"677886")
 box(q,0,5.18,0,296,1.65,52,"C9BA9F")
 box(q,0,6.05,21,296,.12,.56,gold)
 for i=-14,14 do
  box(q,i*10,4.47,26,9.7,1.34,.31,if i%2==0 then white else "417191")
  if i%2==0 then hoop(q,i*10,2.9,26.5,1.73,.79,coal) end
  if i%3==0 then
   box(q,i*10,6.6,24,1.4,1.2,1.4,coal)
   box(q,i*10,7.39,24,2.1,.5,1.65,gold)
  end
 end
 for i=0,14 do
  local x=s*(142+19*i)
  if s==1 and i<3 then continue end
  for j=1,2 do
   local levels=if i==0 then 2 elseif i<4 then rng:NextInteger(3,5) else rng:NextInteger(2,7)
   for k=1,levels do
    cargo(port,x,2.37+k*7.8,-73+j*8.4,pick(paint),i<5 and j==2)
   end
  end
 end
 for i=1,7 do
  local z=-75+i*7
  box(port,s*131,3,z,1,4.8,2.56,coal)
  box(port,s*131,5,z,1.16,.9,2.56,gold)
  foam(port,s*130,1,z,7)
 end
 -- A quieter container yard facing the channel on the other side.
 box(port,s*322,1,-258,400,8,91,"819BAF")
 for i=1,18 do
  for k=1,rng:NextInteger(1,5) do cargo(port,s*(124+19*i),1.34+k*7.73,-227,pick(paint)) end
 end
end
yardCrane(-186,-50,1.19,-.06)
yardCrane(-315,-50,1.29,.14)
yardCrane(-345,-237,1.02,-.18)
yardCrane(248,-51,.92,pi-.05)
yardCrane(378,-237,1.24,pi+.18)
shed(-228,-49,-.06,blue)
shed(211,-49,.03,"267B9B")
shed(323,-49,.07,red)
local function truck(x,z,color,dir)
 local m=model(port,"Freight",C(x,6,z)*A(0,dir,0))
 box(m,0,2.2,0,24,1.2,6,coal)
 box(m,-9,5.3,0,5.7,6,6.4,color)
 box(m,-9,6.2,0,5.81,2.13,6.59,"203650")
 box(m,-12,3.3,0,.53,1,6.53,white)
 box(m,3,5.43,0,16,6.1,6.2,white)
 box(m,3,5.6,0,16.12,1.81,6.3,color)
 for _,s in {-1,1} do
  for _,a in {-9,3,9} do
   rod(m,V(a,1.5,s*2.5),V(a,1.5,s*3.56),3,coal)
   rod(m,V(a,1.5,s*3.57),V(a,1.5,s*3.61),1.51,white)
  end
 end
end
truck(-348,-29,gold,0)
truck(249,-29,red,pi)
-- Harbour control, octagonal lantern and limestone breakwater.
local station=model(port,"Control",C(176,6,-42))
for j=1,4 do
 box(station,0,j*14-7,0,11,14,11,white)
 box(station,0,j*14,0,11.6,1,11.6,"BBBAC2")
 box(station,0,j*14-7,5.52,3,12,.12,blue)
end
for _,a in {0,pi/4} do
 box(station,0,56,0,22,3,22,blue,A(0,a,0))
 box(station,0,62,0,20,9,20,"175580",A(0,a,0))
 box(station,0,67,0,24,2,24,white,A(0,a,0))
end
for j=1,16 do
 local a=j*pi/8
 box(station,10.6*cos(a),62,10.6*sin(a),.81,8,.82,white)
end
rod(station,V(0,68,0),V(0,83,0),1.2,navy)
ball(station,-5,70,0,5,5,5,white)
lamp(station,0,83,0,1.43)
local beacon=model(port,"Beacon",C(133,1,-38))
for i=1,34 do
 box(beacon,r(-6,10),r(-1,2),r(-15,3),r(4,10),r(3,8),r(4,10),pick({"707C8D","989596","757389"}),A(r(-.3,.3),r(0,2),r(-.2,.2)),"Slate")
end
for j=1,7 do rod(beacon,V(0,4+(j-1)*5,0),V(0,4+j*5,0),15-j*.96,if j%2==0 then red else white) end
rod(beacon,V(0,39,0),V(0,41,0),14,navy)
rod(beacon,V(0,41,0),V(0,48,0),8.5,"FFDE7D").Name="Lamp"
ball(beacon,0,49,0,13,6,13,red)
rod(beacon,V(0,49,0),V(0,54,0),.63,navy)
for i=1,10 do
 local v=V(4.54*cos(i*pi/5),0,4.54*sin(i*pi/5))
 rod(beacon,v+V(0,41,0),v+V(0,48,0),.41,navy)
end
-- Broad, low silhouettes beyond the channel.
for i=1,64 do
 local x,z=r(-542,542),r(-526,-335)
 local w,h=r(15,43),r(28,103)
 if i%11==0 then h+=32 end
 local col=pick({"80AACC","B4CDDA","6696B8","A9BCCB","C7D2D0"})
 box(port,x,h/2-2,z,w,h,w,col)
 if i%4==0 then
  rod(port,V(x,h,z),V(x,h+11,z),w*.7,col)
  ball(port,x,h+10,z,w*.7,12,w*.7,col)
 elseif i%4==1 then
  for j=1,3 do box(port,x,h+j*6-3,z,w*(1-.2*j),6,w*(1-.2*j),col) end
 elseif i%4==2 then box(port,x,h,z,w*.85,14,w*.85,col,A(0,0,.23))
 else box(port,x,h,z,w*.66,r(5,11),w*.65,col) end
 for j=1,math.floor(h/9) do box(port,x,j*8,z+w*.5,w*.82,2.1,.6,"74A3C4").Name=if j%4==0 then "Window" else "Glass" end
 if i%8==0 then rod(port,V(x,h,z),V(x,h+27,z),1.3,white) end
end
box(port,0,10,-306,593,4,16,"6090A8")
for j=-7,7 do box(port,j*40,4,-306,5,12,8,"6F8492") end
for _,s in {-1,1} do
 box(port,105*s,28,-306,5,57,7,"8CA8B6")
 for j=-3,3 do rod(port,V(105*s,57,-301),V(105*s+j*15,12,-301),.79,white) end
end
-- Pier 6 dispatch corner. Forklift lifting a banded crate, matching hazard rail and dock services.
local corner6=model(port,"Pier6",C(-149,6,-38))
for j=1,42 do
 box(corner6,-10+j*.66,.072,10,.48,.083,2.5,if j%2==0 then gold else coal,A(0,.4,0))
end
for _,x in {-11,18} do
 for j=1,3 do rod(corner6,V(x,0,j*6-12),V(x,3,j*6-12),.22,gold) end
 for _,h in {1.5,3} do rod(corner6,V(x,h,-6),V(x,h,6),.24,gold) end
end
local lift=model(corner6,"Forklift",corner6:GetPivot()*C(1,0,2)*A(0,-.45,0))
box(lift,0,1.84,0,8,2.27,5.1,gold)
box(lift,2.8,3,0,2.79,2.82,5.24,orange)
box(lift,.4,3.32,0,2.15,.57,2.9,coal)
box(lift,1.5,4.38,0,.52,2.32,2.92,coal,A(0,0,-.18))
ball(lift,.03,4,0,1.62,1.22,1.6,gold)
box(lift,.03,3.79,0,1.97,.23,1.74,gold)
for _,s in {-1,1} do
 for _,x in {-2.39,2.47} do
  rod(lift,V(x,1.34,1.74*s),V(x,1.34,2.88*s),2.62,coal)
  rod(lift,V(x,1.34,2.88*s),V(x,1.34,2.97*s),1.25,gold)
  box(lift,x,5,s*2.13,.26,4.48,.26,navy)
 end
 box(lift,-4,4.33,1.24*s,.4,8.5,.49,coal)
 box(lift,-6.54,1.93,1.24*s,5,.38,.52,coal)
end
box(lift,0,7.37,0,5.88,.3,4.92,gold)
lamp(lift,0,7.91,0,.84)
local function crate(x,y,z,rot)
 local b=model(corner6,"Crate",corner6:GetPivot()*C(x,y,z)*A(0,rot,0))
 box(b,0,2.15,0,4.3,4.3,4.3,"AD693D",nil,"WoodPlanks")
 for _,s in {-1,1} do
  box(b,0,2.15+s*1.92,0,4.52,.44,4.51,"E3A05B")
  for _,j in {-1,1} do box(b,s*1.96,2.15,j*2,.41,4.4,.43,"E3A05B") end
  box(b,0,2.15,s*2.24,5.1,.44,.26,"E3A05B",A(0,0,.78))
  box(b,1.12,1.13,s*2.23,1.1,.7,.28,white)
 end
end
crate(-5,2.13,-.93,-.45)
crate(10,0,-3,.07) crate(15,0,-3,.19) crate(11,4.37,-3,-.2)
for j=1,3 do
 local x=6+j*2.94
 rod(corner6,V(x,0,5),V(x,3.6,5),2.27,red)
 for _,a in {.4,1.8,3.18} do rod(corner6,V(x,a,5),V(x,a+.32,5),2.39,white) end
end
for j=1,5 do hoop(corner6,-6,.18*j,8,1.46,.21,rope,true) end
rod(corner6,V(17,0,8),V(17,19,8),.49,navy)
box(corner6,17,19,8,5,2.5,.63,coal)
for j=-1,1 do box(corner6,17+j*1.55,19,8.38,1.31,1.73,.24,"FFE69C").Name="Lamp" end
bird(corner6,16.84,20.62,8,1.46)
for _,x in {0,16} do
 for j=1,10 do box(corner6,x,.84-j*.54,14.49,2.15,.18,.7,gold) end
 for _,s in {-1,1} do rod(corner6,V(x+s,-5,14.52),V(x+s,1,14.52),.22,gold) end
end
for _,s in {-1,1} do
 for j=1,5 do
  local x=s*(145+j*31)
  lamp(port,x,7,-25,1.31)
 end
end
-- Low work stations between the pad fronts and the spectator rail.
local function stationKit(m,col)
 box(m,0,.79,0,3.84,1.58,2.14,col)
 box(m,0,1.6,0,4,.24,2.28,coal)
 for i=-1,1 do
  box(m,0,.81+i*.39,1.09,3.54,.31,.13,navy)
  box(m,0,.9+i*.39,1.18,2.2,.073,.08,white)
 end
 ball(m,-.71,2,0,1.42,1.17,1.36,gold)
 ball(m,-.71,1.88,.16,1.69,.19,1.81,gold)
 box(m,-.71,2.48,0,.18,.24,1,gold)
 rod(m,V(1,1.7,0),V(1,2.61,0),.81,white)
 rod(m,V(1,2.61,0),V(1,2.63,0),.67,"612B18")
 hoop(m,1.47,2.2,0,.24,.11,white)
 for k=1,4 do hoop(m,3.64,.14*k,1,1.28,.19,rope,true) end
 cable(m,V(4.7,.14,1),V(7,.14,3),0,.17,rope)
end
local deck=model(root,"Deck")
for i,x in {-73,-44,-19,9,41,69} do
 local m=model(deck,"Tools",C(x,4.05,if i%2==0 then 18 else 16)*A(0,r(-.55,.55),0))
 if i%2==0 or i==1 then stationKit(m,if i==4 then blue else red)
 else
  box(m,0,.32,0,4,.56,2.2,"AD754C")
  for j=-3,3 do box(m,j*.56,.65,0,.46,.16,2.2,"E5B672") end
  rod(m,V(0,.74,0),V(0,2.6,0),1.91,coal)
  for _,h in {.85,2.58} do rod(m,V(0,h,0),V(0,h+.19,0),2.58,"C48749") end
  for j=1,8 do hoop(m,0,.94+j*.18,0,.99,.16,orange,true) end
  cable(m,V(0,1,1),V(4,.1,1),.27,.16,orange)
 end
 ball(m,-4,.015,1,4,.045,2.1,"579BBC").Transparency=.42
 ball(m,-5,.022,.2,3,.05,1.7,"579BBC").Transparency=.42
 for j=1,3 do box(m,-2+j*1.22,.02,2.25,.6,.035,1.26,white,A(0,.56,0)) end
end
for _,x in {-79,79} do
 for j=-2,3 do
  local z=j*10
  box(deck,x,4.13,z,3,.2,.67,gold)
  rod(deck,V(x,4,z),V(x,5.8,z),.58,navy)
  lamp(deck,x,5.96,z,.88)
 end
end
local snack=model(deck,"Lunch",C(62,4.12,17))
box(snack,0,.27,0,3,.5,2,blue)
local sandwich=model(snack,"Sandwich",snack:GetPivot())
for j,c in {"F5BE68","43AE33","E04F26","FFD479"} do box(sandwich,0,.48+j*.13,0,1.12,.14,1.18,c,A(0,.13*j,0)) end
bird(snack,0,1.12,-1.49,1.86)

local function worker(parent,cf,col)
 local w=model(parent,"Worker",cf)
 box(w,0,2.21,0,1.95,2,1.3,col)
 box(w,0,2.12,0,2,.27,1.34,white)
 for _,s in {-1,1} do
  box(w,s*.51,.72,0,.82,1.44,.94,navy)
  ball(w,s*.35,3.92,.82,.18,.29,.15,coal)
 end
 ball(w,0,3.85,0,1.9,1.8,1.8,"FFBA63")
 ball(w,0,4.57,0,2.2,1.32,2.11,gold)
 ball(w,0,4.44,.25,2.42,.21,2.68,gold)
 return w
end
local driver=worker(lift,lift:GetPivot()*C(.2,2.36,0)*A(0,-pi/2,0),orange)
driver:ScaleTo(.84)
for _,s in {-1,1} do rod(driver,V(s*.95,2.9,0),V(s*1.1,2.46,1.54),.58,"FFA642") end
for _,s in {-1,1} do
 ball(driver,s*.38,3.95,.84,.21,.29,.11,coal)
 box(driver,s*.61,2.15,.71,.24,1.65,.12,white)
end
local deckLift=lift:Clone()
deckLift:PivotTo(C(-74,4.1,22)*A(0,-2.6,0)) deckLift:ScaleTo(.64) deckLift.Parent=deck
-- Rails and locomotive on the seaward side of the left quay.
box(port,-281,3,-79,300,6,7,"718294")
for j=1,98 do box(port,-430+3*j,6,-79,1,.27,6.9,"774E38") end
for _,s in {-1,1} do rod(port,V(-430,6.3,-79+s*2),V(-131,6.3,-79+s*2),.42,steel) end
local train=model(port,"Shunter",C(-239,6.54,-79))
for j=0,3 do
 local x=-21*j
 box(train,x,1.76,0,20,1.04,7.4,coal)
 for _,s in {-1,1} do
  for _,dx in {-7,-4,4,7} do rod(train,V(x+dx,1,s*2.1),V(x+dx,1,s*3.51),2.15,coal) end
  box(train,x,2.6,s*3.69,19.8,.73,.29,gold)
 end
 if j>0 then cargo(train,x,6.6,0,({blue,orange,"42A897"})[j],true) end
end
box(train,0,5.4,0,18,5.3,7.1,red)
box(train,5,9,0,8,4.1,7.2,navy)
box(train,5,11.21,0,9,.71,8.2,white)
for _,x in {1,5,9} do box(train,x,9,0,.52,4,7.6,red) end
for _,s in {-1,1} do ball(train,9,5.51,2*s,.76,1.4,1.45,"FFEEAA").Name="Lamp" end
for j=-7,-1 do box(train,j,5.2,3.6,.5,3.5,.2,coal) end
-- Different working fronts, signal flags and roped service piers.
local function pennant(m,x,y,z,col)
 rod(m,V(x,0,z),V(x,y,z),.41,steel)
 local flag=model(m,"Flag",m:GetPivot()*C(x,y-1.66,z))
 for j=1,4 do box(flag,j*1.47-.73,0,sin(j)*.38,1.66,3.24,.27,if j==2 then white else col,A(0,-.28*cos(j),0)) end
end
for i,x in {-357,-313,-254,-201,-133,139,204,267,353,409} do
 local s=math.sign(x)
 local m=model(port,"Pier",C(x,6,-18))
 box(m,0,-1,0,17,2.1,13,"8B6A50")
 for j=-6,6 do box(m,0,.09,j,17,.18,.91,if j%2==0 then "D7A167" else "CB9259") end
 for _,dx in {-8,8} do
  for _,z in {-5,5} do
   rod(m,V(dx,-7,z),V(dx,2,z),1.28,"5D403A")
   rod(m,V(dx,1.55,z),V(dx,2.1,z),1.36,white)
  end
  cable(m,V(dx,1.3,-5),V(dx,1.3,5),1.14,.23,rope)
  hoop(m,dx*.72,-1,6.73,1.58,.77,coal)
 end
 if i%2==0 then stationKit(model(m,"Tools",m:GetPivot()*C(-2,.22,-1)),pick({red,blue,orange}))
 else
  for k=1,2+i%3 do
   local a=-7+k*3
   rod(m,V(a,0,-1),V(a,3,-1),2.36,pick({blue,orange,red}))
   for _,h in {.6,2.23} do rod(m,V(a,h,-1),V(a,h+.34,-1),2.45,white) end
  end
 end
 pennant(m,7*s,11+i%3*2,-4,pick({red,blue,gold}))
 if i%3==0 then bird(m,1,.92,4,1.86) end
 if i==6 or i==7 or i==9 then
  local boat=model(root,"Skiff",C(x,1,-3))
  ball(boat,0,0,0,26,7,10,navy)
  ball(boat,0,1,0,26,5.82,10,if i==6 then red else gold)
  box(boat,3,5,0,9,4.1,6.3,white)
  box(boat,3,6,0,9.3,1.85,6.47,navy)
  box(boat,3,7.7,0,10,.68,7,white)
  pennant(boat,4,14,0,red)
  for k=-2,2 do hoop(boat,k*3.6,2.1,4.93,.98,.39,coal) end
  foam(boat,0,.03,5,19)
 end
end
for i,m in port:GetChildren() do
 if m.Name=="Gantry" then
  if m:GetPivot().X < -290 then
   box(m,14,64,0,18,11,11,white) box(m,14,65,0,18.4,5,11.4,navy)
   rod(m,V(-33,56,0),V(-33,78,0),1.65,red)
   for _,x in {-51,-16} do rod(m,V(-33,78,0),V(x,57,0),.54,steel) end
  end
  for j=-4,5 do lamp(m,j*9,50.9,4,1.4) end
  for j=1,8 do box(m,-6,12+j*4,6,3,.31,1,white) end
 elseif m.Name=="Warehouse" then
  local x=m:GetPivot().X
  for k=-5,5 do box(m,k*3.5,16.2,14.57,2.56,2.42,.36,"467D9A").Name="Window" end
  box(m,13,22,0,10,4,12,navy)
  for j=1,(if x<0 then 2 else 4) do
   rod(m,V(-16+j*6,21,0),V(-16+j*6,if x<0 then 36 else 28,0),3.65,steel)
  end
  if x>300 then m:ScaleTo(.8) elseif x<0 then m:ScaleTo(.93) end
 end
end
for _,s in {-1,1} do
 for j=-2,2 do box(station,j*3.21,62,s*10.13,2.35,4,.22,"386C88").Name="Window" end
end
for i=1,11 do lamp(port,-242+i*40,13,-299,2.1) end
-- Build-time actors park out of sight until their round. Their offsets are local to each scene.
local theatre=model(root,"Stories",C(0,-340,0))
local function actor(parent,name,x,y,z)
 return model(parent,name,parent:GetPivot()*C(x or 0,y or 0,z or 0))
end
local function eyes(m,x,y,z,w)
 for _,s in {-1,1} do
  ball(m,x+s*w,y,z,w*.72,w*.94,w*.59,coal)
  ball(m,x+s*w-.1*w,y+.18*w,z+.27*w,w*.26,w*.29,w*.12,white)
 end
end
local function fish(m,col)
 ball(m,0,0,0,4.6,4.4,5.13,col)
 ball(m,0,-.61,.62,4.28,3.07,4.26,"FFE199")
 ball(m,0,.15,-2.49,3,1.4,.89,orange)
 for _,s in {-1,1} do
  ball(m,s*2.08,0,-.55,1.83,.73,2.26,orange,A(0,s*.4,s*.38))
  ball(m,s*.92,.72,1.84,1.77,1.84,1.48,"FFFFFF")
  ball(m,s*.95,0,-3.36,1.4,2.41,.65,orange,A(0,0,-s*.47))
 end
 eyes(m,0,.78,2.53,.91)
 ball(m,0,-.33,2.78,1.04,.57,.34,orange)
 ball(m,0,-.34,2.94,.48,.23,.11,coal)
 ball(m,0,2,-.55,.42,1.52,2.4,orange,A(-.56,0,0))
end
local ducks=actor(theatre,"Ducks")
local hook=actor(ducks,"Rig")
for _,dx in {-6,6} do rod(hook,V(dx,4,0),V(dx,33,0),.38,coal) end
box(hook,0,4,0,18,1,8,gold)
local drop=actor(ducks,"Box")
cargo(drop,0,0,0,blue,true)
for _,s in {-1,1} do
 local door=actor(drop,if s<0 then "Left" else "Right",s*9,0,4.1)
 box(door,-4.5*s,0,0,9,7.3,.34,gold)
 for j=1,4 do box(door,-j*1.84*s,0,.21,.37,6.84,.28,orange) end
end
for i=1,10 do
 local duck=actor(ducks,"Duck"..i)
 ball(duck,0,.7,0,3.6,2.32,3.6,"FFBC0D")
 ball(duck,0,2.13,.7,2.81,2.69,2.6,"FFDE18")
 ball(duck,0,1.98,2.04,2.14,.47,1.27,orange)
 eyes(duck,0,2.48,1.83,.6)
 for _,s in {-1,1} do ball(duck,1.42*s,.91,-.3,.92,1.48,2.42,gold) end
 duck:ScaleTo(if i==1 then 1.6 else r(.72,1.04))
end
-- A short waterside track past the front of the left cranes.
local run=actor(theatre,"Chase")
local chase=lift:Clone()
chase.Name="Driver" chase:PivotTo(run:GetPivot()) chase.Parent=run
local runaway=corner6.Crate:Clone()
runaway.Name="Runaway" runaway:PivotTo(run:GetPivot()) runaway.Parent=run
for _,x in {-1.57,1.57} do rod(runaway,V(x,0,-2.51),V(x,0,2.51),1.35,coal) end
local pod=actor(theatre,"Pod")
for i,name in {"Mother","Calf"} do
 local m=actor(pod,name)
 ball(m,0,0,0,11,4.53,4.39,"478DBD")
 ball(m,-.84,-.88,0,9,3,4.08,"D2F4FD")
 ball(m,-5.47,-.17,0,4.17,1.34,1.87,"65BBD9")
 ball(m,4.86,-.6,0,5.87,2.16,2,"3A79A5",A(0,0,-.3))
 ball(m,.84,2.05,0,1.65,3.4,.72,"326BA2",A(0,0,-.49))
 for _,s in {-1,1} do
  ball(m,7,-1.41,1.2*s,2.25,.85,3.38,"418BB9",A(0,-.46*s,0))
  ball(m,-3.3,.45,1.72*s,.52,.64,.31,coal)
  ball(m,-.6,-1,2.09*s,3.21,.7,1.55,"3B7CA8",A(0,-.52*s,.38))
 end
 m:ScaleTo(if i==1 then 1.13 else .66)
end
local post=model(root,"Marker",C(-51,1,-52))
rod(post,V(0,-1,0),V(0,5,0),3.44,red)
rod(post,V(0,2,0),V(0,4,0),3.6,white)
ball(post,0,5,0,3.6,2,3.6,red)
local perch=model(root,"Perch",C(92,1,12))
rod(perch,V(0,-1,0),V(0,6,0),2.44,"854730")
rod(perch,V(0,5,0),V(0,6,0),2.54,white)
local pel=actor(theatre,"Pelican")
local bill=actor(pel,"Bird")
ball(bill,0,2,0,4.4,4.62,5.21,white)
ball(bill,0,4.6,1,3.79,4,3.67,white)
ball(bill,0,3.26,4.62,3.56,2.62,6.75,orange)
ball(bill,0,4.38,4.8,3.35,.63,7.17,gold)
eyes(bill,0,5.09,2.66,.79)
for _,s in {-1,1} do
 local wing=actor(bill,if s==1 then "Starboard" else "Port",s*1.62,2,0)
 ball(wing,2.25*s,0,0,5.68,1.3,3.7,white)
 for k=1,4 do ball(wing,(4.5+k*.3)*s,0,k*.74-2,3.11,.69,.94,coal) end
end
local sprat=actor(pel,"Escape")
fish(sprat,"43D8DE") sprat:ScaleTo(.51)
local catch=actor(theatre,"Catch")
local trawler=model(root,"FishingBoat",C(-104,1,31))
ball(trawler,0,0,0,24,6,10,navy)
ball(trawler,0,1.2,0,23.8,4.36,10.1,red)
box(trawler,0,3,0,18,.88,7.4,white)
box(trawler,-4,5.2,0,7,4,6,white)
box(trawler,-4,6.65,0,7.23,2,6.2,blue)
box(trawler,-4,8,0,8,.81,7,orange)
pennant(trawler,-6,14,0,blue)
for _,s in {-1,1} do
 for _,dx in {-6,-2} do box(trawler,dx,6.65,s*3.18,.29,2,.23,white) end
 rod(trawler,V(0,4,s*3),V(8,4,s*3),.22,white)
 for j=0,4 do rod(trawler,V(j*2,3,s*3),V(j*2,4,s*3),.17,white) end
end
for j=1,5 do hoop(trawler,3*j-10,2.1,4.79,1.1,.54,coal) end
local fisher=worker(catch,catch:GetPivot(),orange)
rod(fisher,V(0,2.95,1),V(5,8,1),.21,coal)
rod(fisher,V(5,8,1),V(5,3,1),.065,white)
for _,s in {-1,1} do rod(fisher,V(s,2.69,0),V(.2,3,1),.56,gold) end
local boot=actor(fisher,"Boot",5,2.34,1)
box(boot,0,0,0,1.57,2,1.52,"70452C")
box(boot,.62,-.8,0,2.81,1,1.65,"45332C")
local big=actor(catch,"Monster")
fish(big,"8D6BE5") big:ScaleTo(1.95)
local ski=actor(theatre,"Ski")
local speed=actor(ski,"Speedboat")
ball(speed,0,1,0,19,4.34,7.14,"E8342E")
ball(speed,0,1.8,0,18,3.42,7.2,white)
ball(speed,-2,3.26,0,7,2,5,"177EB0")
worker(speed,speed:GetPivot()*C(1,1.7,0),red)
foam(speed,9,.15,0,13)
local skier=worker(ski,ski:GetPivot(),gold)
skier.Name="Skier"
rod(skier,V(-.87,2.81,0),V(-2.64,2.45,0),.68,orange)
local arm=actor(skier,"Arm",.92,2.79,0)
rod(arm,V(),V(0,2.62,0),.68,orange)
for _,s in {-1,1} do ball(skier,s*.53,.15,0,6.22,.42,1.16,"49FFFF") end
foam(skier,2,0,0,6)
local ghost=actor(theatre,"Ghost")
ball(ghost,0,2,0,30,8,10,"42D4C6")
ball(ghost,0,4,0,30,3,11,"94FFF4").Material=Enum.Material.Neon
for i=-3,3 do ball(ghost,i*3,2.7,5,1.55,1.55,.61,"FFDD73").Material=Enum.Material.Neon end
for _,x in {-5,6} do
 rod(ghost,V(x,4,0),V(x,21,0),.66,"6D73C5")
 for j=1,2 do
  ball(ghost,x,5+j*6,0,11,6.88,2.6,"BDFDF3")
  rod(ghost,V(x-6,8+j*6,0),V(x+6,8+j*6,0),.5,"45B8BC")
 end
 eyes(ghost,x,17,1.26,1.12)
 for j=-2,2 do ball(ghost,x+j*.46,15.4+.15*j*j,1.37,.55,.39,.32,blue) end
end
pennant(ghost,-5,23,0,"A876F0")
-- DA-141 anchor looks under the forward float rail. No live camera override.
local reef=model(root,"FishCam",C(36,-9,69))
local lens=box(reef,0,0,0,.1,.1,.1,white,A(.168,0,0))
lens.Name="Lens" lens.Transparency=1
local curious=actor(reef,"Curious",-9,1,-15)
fish(curious,"FF8523")
for i=-4,4 do
 rod(reef,V(i*12,-14,-19),V(i*12,9,-19),1.32,"164566")
 for j=1,3 do hoop(reef,i*12,7-j*.49,-19,.76,.28,rope,true) end
end
box(reef,0,9.08,-3,110,.13,80,"24A9C8")
ball(reef,8,8.6,-15,6.7,.48,6.7,"FFF5C5").Material=Enum.Material.Neon
for i=1,140 do
 ball(reef,r(-35,35),8.68,r(-32,2),r(1,8),.1,r(.15,.44),"A3F9FF").Transparency=.34
end
for j=1,9 do
 local a=r(-7,7)
 box(reef,8+a,1,-14,.23,20,r(.65,2.5),"98FAFF",A(.22,.17,a*.08)).Transparency=.82
end
for i=1,140 do
 ball(reef,r(-25,25),r(-7,7),r(-32,-5),.14,.16,.14,"A4FFFF").Transparency=.32
end
for i=-3,3 do
 local x=12*i
 rod(reef,V(x-4.6,7.62,-17),V(x+4.6,7.62,-17),2.1,orange)
 for _,s in {-1,1} do
  rod(reef,V(x+3.8*s,7.62,-17),V(x+4.2*s,7.62,-17),2.2,white)
 end
 hoop(reef,x+6,7.24,-17,1.28,.72,coal)
 cable(reef,V(x-5,8.4,-17),V(x+5,8.4,-17),2,.23,rope)
end
local gleam=Instance.new("PointLight",lens)
gleam.Range=19 gleam.Brightness=.73 gleam.Color=Color3.fromRGB(204,250,255)
box(reef,0,-8,-6,96,1,86,"196F8C")
box(reef,0,0,-40,100,20,1,"136887")
local count=0
for _,v in root:GetDescendants() do if v:IsA("BasePart") then count+=1 end end
assert(count>14000 and #theatre:GetChildren()==7)
if not backup then
 old.Name="HarbourBeforePort" old.Parent=store
else
 old:Destroy()
end
root.Parent=scenery
return count
