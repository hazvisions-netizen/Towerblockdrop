-- Run as a Studio ModuleScript beside SeaCast. Replaces only this local build.
assert(game.PlaceId==0 and not game.RunService:IsRunning())
local display=workspace:FindFirstChild("MapDisplay")
assert(not (display and display:FindFirstChild("Underwater")),"Underwater already staged. Build in a clean local copy first.")
local store=game.ServerStorage.SceneryStore
local prior=store:FindFirstChild("Underwater")
assert(not prior or prior:GetAttribute("Builder")=="DA-131")
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local sin,cos,pi=math.sin,math.cos,math.pi
local rng=Random.new(131)
local function group(parent,name,cf)
 local m=Instance.new("Model")
 m.Name=name m.WorldPivot=(if parent then parent:GetPivot() else C())*(cf or C()) m.Parent=parent
 return m
end
local root=group(nil,"Underwater")
root:SetAttribute("Builder","DA-131")
local count=0
local function part(m,cf,size,col,shape,name)
 count+=1
 if count%850==0 then task.wait() end
 local p=Instance.new("Part")
 p.Anchored=true p.Locked=true p.CanTouch=false p.CanQuery=false p.CanCollide=false
 p.Name=name or "Stone" p.Size=size p.Color=Color3.fromHex(col)
 p.Material=if shape=="light" then Enum.Material.Neon else Enum.Material.SmoothPlastic
 p.CFrame=m:GetPivot()*cf
 p.CastShadow=size.Magnitude<65 and p.Position.Magnitude<150 and shape~="light"
 if shape=="o" then Instance.new("SpecialMesh",p).MeshType=Enum.MeshType.Sphere
 elseif shape=="c" then p.Shape=Enum.PartType.Cylinder end
 p.Parent=m
 return p
end
local function box(m,x,y,z,w,h,d,col,shape,name)
 return part(m,C(x,y,z),V(w,h,d),col,shape,name)
end
local function oval(m,x,y,z,w,h,d,col,name)
 return box(m,x,y,z,w,h,d,col,"o",name)
end
local function rod(m,a,b,d,col,shape)
 return part(m,CFrame.lookAt((a+b)*.5,b)*A(0,pi/2,0),V((a-b).Magnitude,d,d),col,shape or "c")
end
local gold,sun,rock,light,deep,blue,mint="E49837","FFDB71","BA8060","F7CB86","354476","307B9A","75FFDB"
local function wet(p,r,alpha,under)
 local t=Instance.new("Texture")
 t.Texture="rbxassetid://114404577138001" t.StudsPerTileU=r t.StudsPerTileV=r*.72
 t.Face=if under then Enum.NormalId.Bottom else Enum.NormalId.Top
 t.Transparency=alpha t.Parent=p
end
local rays=group(root,"Sunlight")
local lid=box(rays,0,256,0,920,1,920,"88FFFF")
lid.Transparency=1
wet(lid,221,.61,true) wet(lid,347,.71,true)
for _,tex in lid:GetChildren() do tex.Color3=Color3.fromRGB(220,255,255) end
for i=1,34 do
 local x,z=rng:NextNumber(-350,340),rng:NextNumber(-219,-89)
 local a,b=Instance.new("Attachment",lid),Instance.new("Attachment",lid)
 a.Position=V(x,0,z) b.Position=V(x-124,-343,z-37)
 local beam=Instance.new("Beam")
 beam.Attachment0=a beam.Attachment1=b beam.FaceCamera=true
 beam.Width0=if i%3==0 then 24 else rng:NextNumber(3,12)
 beam.Width1=beam.Width0*3 beam.Texture="rbxassetid://120190224188296"
 beam.TextureSpeed=0 beam.TextureMode=Enum.TextureMode.Stretch beam.LightEmission=.74
 beam.Transparency=NumberSequence.new(.89) beam.Parent=lid
end
local square=group(root,"Plaza")
wet(box(square,0,4.035,0,163.8,.065,81.9,"BA9569"),18,.4)
for i=-10,10 do
 for j=-5,4 do
  local x,z=i*7.8,j*8+4
  if z>12 or z< -16 or math.abs(x)>71 then
   local c=if j==2 or j==-5 then (if i%2==0 then blue else deep) else ({"E3B87F","CF9D71","E6BE8C","DCA878"})[rng:NextInteger(1,4)]
   box(square,x,4.09,z,7.68,.09,7.88,c)
   if j==2 or j==-5 then part(square,C(x,4.15,z)*A(0,.785,0),V(3,.06,3),gold) end
  end
 end
end
wet(box(square,0,4.07,46,164,.13,10,"EAC287"),21,.32)
for j=-17,17 do
 for k=1,3 do
  part(square,C(j*4.53+sin(k),4.16,40+k*2.72+cos(j)) * A(0,.25*sin(j),0),V(5.5,.16,1.78),if k==2 then "E7B575" else "FFDE9A","o")
 end
end
for i=-20,20 do
 local x=i*4
 oval(square,x,4.14,45+sin(i)*2,6,.28,3+cos(i),"FFDE9C")
end
local wash=box(square,0,4.24,0,164,.04,82,light)
wash.Transparency=1 wet(wash,22,.36)
local city=group(root,"City")
box(city,0,-157,-70,1760,9,1600,"534187")
box(city,0,-78,0,163,156,80,rock)
local function pillar(m,x,y,z,h,w)
 box(m,x,y+h/2,z,w,h,w,light)
 for _,p in {0,.08,.84,.94} do box(m,x,y+p*h,z,w*1.36,h*.074,w*1.36,if p==.08 or p==.84 then gold else sun) end
 box(m,x,y+h*.46,z+w*.503,w*.25,h*.57,.25,blue)
end
local function arch(m,x,y,z,r,w,n)
 for i=0,n do
  local a=i*pi/16
  part(m,C(x+r*cos(a),y+r*sin(a),z)*A(0,0,a),V(w,r*.222,w*1.3),if i%4==0 then gold else light)
 end
end
local function fan(m,cf,scale,col)
 local g=group(m,"Fan",cf)
 for j=-2,2 do
  local base=V(0,0,0)
  for k=1,4 do
   local endPt=base+V((j*.4+.18*sin(j+k))*scale,scale,.28*cos(j*3+k)*scale)
   local r=rod(g,base,endPt,.48*scale,col)
   r.Name="Branch"..k
   oval(g,endPt.X,endPt.Y,endPt.Z,.54*scale,.54*scale,.54*scale,if k==4 then sun else col,"Branch"..k)
   base=endPt
  end
 end
end
local reef={"FD5C76","FF8530","AC60EF","FFC333","F23984"}
-- Palace of the tide keepers. Leave the central channel clear for the whale.
local palace=group(root,"Temple",C(-170,5,-190)*A(0,.67,0))
local function gilt(m,x,y,z,w,h,d)
 local p=box(m,x,y,z,w,h,d,"FF9426","light")
 return p
end
local function split(m,x,y,z,size)
 local a=V(x,y,z)
 for i=1,5 do
  local b=a+V(if i%2==0 then size else -.7*size,-1.2*size,.01)
  rod(m,a,b,size*.22,deep) a=b
 end
end
box(palace,0,-43,0,129,194,88,"815370")
for i=-4,4 do
 local x=i*14
 box(palace,x,16,45,13.7,85,8,if i%2==0 then gold else rock)
 gilt(palace,x,46,50,9,3,1)
end
for k=0,9 do box(palace,0,43+k*2,74-k*3,110-k*2,2.2,7,if k%2==0 then gold else light) end
box(palace,0,87,-2,101,58,71,"654374")
box(palace,0,86,34,77,52,2,gold)
box(palace,0,81,36,32,42,2,deep)
box(palace,0,80,38,24,41,2,mint,"light")
for _,s in {-1,1} do
 local door=group(palace,"Gate",C(s*16,81,39)*A(0,s*.58,0))
 box(door,-s*6,0,0,12,40,3,"CC6B2D")
 for j=-1,1 do
  part(door,C(-s*6,j*12,2)*A(0,0,.785),V(7,7,1),sun)
 end
 for j=1,3 do
  local x=s*(11+j*12)
  local h=if s==1 and j==3 then 19 else 51
  pillar(palace,x,60,41,h,8)
  gilt(palace,x,60+h*.5,45.3,2.6,h*.72,1)
 end
end
arch(palace,0,94,46,17,6,16)
for j=1,4 do
 box(palace,-4,110+j*3,3,119-j*6,3.2,94-j*4,if j%2==0 then gold else sun)
 gilt(palace,-4,110+j*3,51-j*2,118-j*6,1.7,2)
end
for j=-5,4 do
 part(palace,C(j*10,112,51)*A(0,0,.785),V(6.6,6.6,3),if j%2==0 then sun else blue)
end
for j=0,5 do
 local w=84-j*10
 box(palace,0,124+4*j,0,w,4.2,w*.77,"D78028")
 gilt(palace,0,124+4*j,w*.39,w,2,1.4)
end
for i=-3,3 do
 local a=i*.36
 local h=if i==3 then 10 else 34-5*math.abs(i)
 local cf=C(0,131,22)*A(0,0,-a)*C(0,h/2+7,0)
 part(palace,cf,V(6,h,6),sun)
 part(palace,cf*C(0,0,3.2),V(3,h,1),"FFCA36","light")
 part(palace,cf*C(0,h/2,0)*A(0,0,.785),V(8,8,8),gold)
end
for j=0,2 do part(palace,C(0,127,44+j*3)*A(0,0,.785),V(24-6*j,24-6*j,4),({gold,sun,mint})[j+1],if j==1 then nil else "light") end
for j=1,12 do
 part(palace,C(37+j*1.55,57+8*sin(j),46+j%3*5)*A(j,.45,j*.3),V(8,6,9),if j%2==0 then gold else rock)
 local x=-57+6*j
 local len=4+j%4*2
 for k=1,len do
  local cf=C(x+1.6*sin(k*.63),123-k*2.7,52)*A(0,0,.6*(-1)^k)
  part(palace,cf,V(2.9,5,2),if k%3==0 then "62C05A" else "139789","o")
 end
end
split(palace,-35,54,49.2,4)
for i=0,2 do
 pillar(city,150+i*79,-145,-228,239-i*16,18)
 if i<2 then arch(city,189+i*79,94-i*16,-228,39,15,if i==0 then 7 else 14) end
end
for _,s in {-1,1} do
 local m=group(city,"Sentinel",C(if s<0 then -286 else 164,-12,if s<0 then -220 else -162)*A(0,-s*.86,0))
 box(m,0,-51,0,56,140,49,rock)
 for k=-2,2 do pillar(m,k*10,-62,25,82,5) end
 for k=0,3 do box(m,0,18+k*4,0,65-5*k,4,60-k*4,if k%2==0 then gold else light) end
 for k=0,6 do box(m,0,33+k*6,0,41-k*1.45,6,31-k,if k==3 then gold else blue) end
 for _,k in {-1,1} do
  part(m,C(k*15,63,11)*A(0,0,k*.65),V(6,37,6),sun)
  box(m,k*22,76,0,18,16,31,gold)
  rod(m,V(k*23,77,0),V(k*26,57,14),14,light)
  rod(m,V(k*26,57,14),V(k*13,70,32),12,light)
  rod(m,V(k*21,62,21),V(k*18,65,25),15,gold)
  for i=1,4 do box(m,k*(9+i*2),69,34,1.8,8,8,light) end
 end
 box(m,0,95,0,33,32,28,light)
 box(m,0,95,14,31,11,2,deep)
 for _,k in {-1,1} do
  box(m,k*8,95,15.5,9,3,2,mint,"light")
  part(m,C(k*9,102,16)*A(0,0,-k*.23),V(16,5,6),gold)
  rod(m,V(k*15,94,0),V(k*20,94,0),17,gold)
  box(m,k*17,79,0,6,19,8,blue)
 end
 box(m,0,92,17,5,11,6,sun)
 box(m,0,84,14,10,1,2,deep)
 box(m,0,111,0,41,7,35,gold)
 for k=-2,2 do box(m,k*8,116,0,6,if k==s*2 then 5 else 22-4*math.abs(k),16,sun) end
 for k=1,4 do rod(m,V(0,67+2*k,31),V(0,69+2*k,31),12+5*k,if k%2==0 then gold else blue) end
 oval(m,0,80,31,14,14,14,mint).Material=Enum.Material.Neon
 split(m,-10,110,14.4,1.6) split(m,17,17,28,3)
 fan(m,C(20*s,82,8),3.7,"FF5561") fan(m,C(-12*s,113,5),2.8,"FD8358")
end
for j=1,9 do fan(palace,C(-54+j*12,if j<5 then 123 else 59,if j<5 then 30 else 49),2+j%3,reef[j%5+1]) end
-- Eight neighbourhood silhouettes, with exposed cutaways along the canal.
for i=-1,1 do
 local p=gilt(palace,i*34,82,43,20,1,2)
 local lamp=Instance.new("PointLight",p)
 lamp.Range=54 lamp.Brightness=1.1 lamp.Color=Color3.fromHex("FFBF59")
end
for _,p in palace:GetDescendants() do
 if p:IsA("BasePart") and (p.Color==Color3.fromHex(gold) or p.Color==Color3.fromHex(sun)) then
  p.Material=if p.Size.Y<4 then Enum.Material.Neon else Enum.Material.SmoothPlastic
  p.Color=Color3.fromHex(if p.Size.Y>10 then "FFB23D" else "DC8120")
 end
end
local function district(x,y,z,yaw,kind,lean)
 local m=group(city,({"Theatre","Bazaar","Watchtower","Baths","Bridge","Cutaway","Observatory","Aqueduct"})[kind],C(x,y,z)*A(0,yaw,lean))
 local h=160+y
 local c=({"C58356","986399","A47A88","9B5977"})[kind%4+1]
 box(m,0,-h/2,0,30,h,32,c)
 wet(box(m,0,0,0,33,3,35,light),26,.16)
 for k=-1,1 do
  box(m,9*k,-10,16,6,13,1.3,deep)
  box(m,9*k,-10,16.8,3,9,.5,if k==0 then mint else sun,"light")
 end
 if kind==1 then
  for j=1,6 do
   for k=-2,2 do part(m,A(0,k*.5,0)*C(0,1+j*1.8,-5-j*2),V(3+j,2.2,2.6),if j%3==0 then gold else rock) end
  end
 elseif kind==2 then
  for _,k in {-1,1} do
   for _,s in {-1,1} do box(m,k*11,8,s*7,2,14,2,rock) end
  end
  for j=-3,3 do part(m,C(j*4,15,0)*A(.19,0,0),V(4,2,22),if j%2==0 then "E95253" else sun) end
  box(m,0,4,1,21,6,7,blue)
 elseif kind==3 then
  rod(m,V(),V(0,25,0),21,c)
  for k=1,3 do rod(m,V(0,k*8,0),V(0,k*8+2,0),26,gold) end
  for k=1,8 do
   box(m,10*cos(k*pi/4),28,10*sin(k*pi/4),4,6,4,light)
   box(m,10*cos(k*pi/4),19,10*sin(k*pi/4),2,4,2,mint,"light")
  end
 elseif kind==4 then
  for j=1,3 do box(m,0,2*j,0,29-j*3,2,30-j*3,if j==3 then blue else gold) end
  box(m,0,7,0,16,.3,17,mint,"light")
  for i=1,3 do pillar(m,12,0,10*i-20,6+i*4,4) end
 elseif kind==5 then
  for i=-3,3 do box(m,i*7,13-i*i*.75,0,7.2,4,14,if i%2==0 then rock else light) end
  for _,s in {-1,1} do pillar(m,12*s,0,0,14,6) end
 elseif kind==6 then
  box(m,0,11,-12,28,21,4,c)
  for j=-2,2 do box(m,-12,9,5*j,4,18+sin(j*4)*7,4.9,rock) end
  box(m,0,11,-9,7,16,2,sun,"light")
  part(m,C(-6,18,0)*A(0,0,-.46),V(18,3,29),gold)
 elseif kind==7 then
  rod(m,V(),V(0,9,0),25,blue)
  oval(m,0,9,0,26,26,26,gold)
  rod(m,V(0,21,0),V(0,28,0),2,sun)
 else
  for _,k in {-1,1} do pillar(m,k*11,0,0,16,4) end
  arch(m,0,16,0,11,4,if x%2<1 then 16 else 9)
 end
 split(m,9,0,17.6,1.5)
 for j=1,4 do
  part(m,C(-11+j*2,1.7,13+sin(j))*A(.09,j,.27),V(4,1+j%2,3),"E2AD76")
  rod(m,V(9+j,1,10),V(9+j,4+j%3*2,10+cos(j)*3),1.7,reef[kind%5+1])
 end
end
for j=1,4 do for i=-6,6 do
 local x,z=i*43+rng:NextNumber(-7,7),-79-(j-1)*52+rng:NextNumber(-6,6)
 local y=rng:NextNumber(-46,-14)+(if j==1 then -10 else 8)
 district(x,y,z,rng:NextNumber(-.7,.7),(i*3+j*5)%8+1,if i%4==0 then .26 else 0)
 if j==1 or j==2 then
  for k=1,8 do box(city,x,y-k*1.5,z+16+k*2,14,2,2.4,if k==1 then gold else light) end
 end
end end
for j=1,4 do for i=-8,8 do
 local z=38+j*49+rng:NextNumber(-8,8)
 district(i*46+rng:NextNumber(-6,6),rng:NextNumber(-79,-39),z,rng:NextNumber(-2,2),(i*5+j*3)%8+1,0)
end end
for j=1,19 do
 local x,z=-384+j*32,229+55*cos(j*3.1)
 local h=-20-15*sin(j)
 local m=group(city,"DeepSpire",C(x,h-9,z)*A(0,j,0))
 box(m,0,-66,0,47,129,54,deep)
 box(m,0,0,0,53,5,61,"55528D")
 for k=-1,1 do box(m,k*13,-14,27,5,15,1,blue) end
end
for j=1,67 do
 local a=j*2*pi/67
 local x,z=419*cos(a),384*sin(a)
 local h=if z>8 then 147-rng:NextNumber(6,44) else rng:NextNumber(140,305)
 local cliff=group(city,"Rift",C(x,-160,z)*A(0,a,0))
 for k=0,2 do
  box(cliff,k*7,(h-29*k)*.5,0,49+k*7,h-29*k,53+k*8,if k==0 then deep else "493D74")
 end
 if z<0 then
  box(cliff,0,h,0,53,7,56,blue)
  local top=group(cliff,"Citadel",C(0,h,0)*A(0,-a,0))
  local c=if z< -255 then "519BBD" else "346699"
  for k=-1,1 do
   local rise=12+11*((j+k)%4)
   part(top,C(k*15,rise*.31,-7)*A(.15,k,.23*k),V(23,rise,21),c)
   if k==0 and j%3==0 then oval(top,0,rise*.83,-7,32,31,32,"69BACC") end
  end
  if j%3==1 then
   for _,s in {-1,1} do box(top,s*12,23,12,7,46,9,c) end
   arch(top,0,46,12,12,6,16)
  elseif j%4==0 then pillar(top,0,0,0,54,16) end
 end
end
for j=1,12 do
 local cf=C(j*13-84,0,-41)
 local m=group(city,"Landing",cf)
 for i=1,8 do box(m,0,4-i*1.36,-i*2.1,12.89,1.8,2.3,if i%4==1 then gold else light) end
end
for k=0,3 do
 local m=group(city,"Gallery",A(0,pi*k/2,0)*C(0,0,if k%2==0 then 40 else 81.5))
 local n=if k%2==0 then 6 else 3
 for j=-n,n do
  local x=j*12
  box(m,x,-11,1,11,23,2,deep)
  box(m,x,-13,2.3,6,17,1,if j%3==0 then sun else mint,"light")
  box(m,x,-2,3,10,2,3,gold)
  pillar(m,x+6,-89,2,92,3)
  for l=1,4 do box(m,x,-24-l*14,1,10,if j%3==0 then 5 else 8,2,if l==1 then gold else blue) end
 end
end
local function ribbon(x,y,z,h)
 local m=group(city,"Kelp",C(x,y,z))
 for j=1,12 do
  local u=j/12
  local dx=2*sin(u*5+x)
  local cf=C(dx,u*h,0)*A(0,.27*j,.24*cos(u*5+x))
  part(m,cf,V(1.24,h*.129,.76),"17826F",nil,"Stem"..j)
  if j>2 then
   local leaf=cf*A(0,0,(-1)^j*.68)
   for k=1,3 do
    part(m,leaf*C(.44*k*k,1.55*k,0)*A(0,0,-.36*k),V(3.5-k*.55,3.9,.55),if j%2==0 then "65CA55" else "19BE98",nil,"Blade"..j)
   end
  end
 end
end
for _,s in {-1,1} do
 for j=1,18 do
  local x,z=s*rng:NextNumber(105,202),rng:NextNumber(-129,4)
  local y=rng:NextNumber(-45,if s<0 then 9 else -13)
  local m=group(city,"Shelf",C(x,y,z)*A(0,j*1.46,0))
  for k=0,3 do
   local d=if k==1 then 22 else 39+7*cos(j+k)
   part(m,C(4*cos(j+k),-8-17*k,0)*A(.1,k*.33,.08),V(d,20,d*.9),({"9C6F9B","424075","685894","483272"})[k+1])
  end
  if s<0 then
   box(m,0,-85,0,29,142,30,"444682")
   for k=0,3 do
    local side=group(m,"Reef",A(0,k*pi/2,0)*C(0,0,17))
    part(side,C(-9,-14,0)*A(.2,j,.21),V(16,36,14),"6C578E")
    oval(side,10,-24,0,16,44,17,"553D7A")
    box(side,1,-13,2,8,19,2,deep)
    oval(side,1,-4,2,8,8,2,deep)
    box(side,1,-12,3,3,13,1,if j%3==0 then sun else mint,"light")
    for v=0,5 do oval(side,-5+sin(v),1-3*v,4,3,5,3,if v%2==0 then "37C3A0" else "19877D") end
   end
   if j%3==0 then fan(m,C(12,0,14),2.6,"FF673B") end
  end
  wet(box(m,0,1,0,34,3,31,"C49891"),16,.27)
  for k=-2,2 do
   part(m,C(k*6,1,14)*A(.35,k,.14),V(8,4+k%2,8),"BA8191")
   local v=V(k*2,2,9)
   rod(m,v,v+V(k*.85,6+k%3,0),2.6,reef[j%5+1])
   rod(m,v+V(k*.85,6+k%3,0),v+V(k*.85,6.23+k%3,0),1.72,deep)
  end
  if j%2==0 then fan(m,C(),rng:NextNumber(2.5,5.5),reef[j%5+1]) end
  if j%3==0 then
   for k=0,2 do ribbon(if s<0 and x> -122 then x-43+k*4 else x+k*4,y,z,21+9*k+j%7) end
  end
 end
end
for j=1,12 do ribbon(-197+j*14,-46,63+j*1.6,21+j%4*6) end
for i=1,16 do
 local x,z=-138-i*8,17+32*cos(i*3.81)
 local h=if z>10 then -28+i%4*3 else 6+i%4*7
 local m=group(city,"Promontory",C(x,h,z)*A(0,i*.94,0))
 box(m,0,-75,0,33,146,31,"554C84")
 for k=0,3 do
  local wall=group(m,"Arcade",A(0,k*pi/2,0)*C(0,0,16))
  part(wall,C(-13,-20,0)*A(.14,.35,.16),V(12,44,12),"7A618E")
  part(wall,C(14,-29,0)*A(-.12,-.19,-.1),V(13,57,13),"43416D")
  box(wall,0,-18,0,21,3,7,rock)
  arch(wall,0,-14,3,8,2.5,16)
  for _,d in {-1,1} do
   box(wall,d*8,-26,3,2.4,25,3,light)
   for j=0,5 do oval(wall,d*11+sin(j),-j*2.5,6,3.2,4,3,"28A990") end
  end
  if k%2==0 then fan(wall,C(3,-17,4),1.55,"FF6329") end
 end
 wet(box(m,0,0,0,38,5,34,"CB785A"),27,.17)
 for j=-1,1 do
  box(m,10*j,-11,16,5,9,2,mint,"light")
  pillar(m,j*9,0,4,8+3*(i%3),4)
 end
 fan(m,C(0,1,9),2.5,reef[i%5+1])
end
for i=1,12 do
 local x=-172+i*4
 for _,dx in {-18,18} do
  pillar(city,x+dx,-130,-128+7*i,170-i*3,7)
 end
 if i%3==0 then arch(city,x,20-i*3,-128+7*i,18,6,16) end
 box(city,x,41-i*3,-128+7*i,52,4,9,if i%3==0 then gold else rock)
end
for i=1,9 do district(-216-i*9,2+i%4*7,-169+i*15,.75,if i%2==0 then 7 else 3,0) end
for i=1,10 do
 local x=-76-14*i
 local m=group(city,"ReefCourt",C(x,-33-i%3*7,-8+4*cos(i))*A(0,.75,0))
 box(m,0,-65,0,28,130,25,"52649A")
 for _,d in {-1,1} do
  pillar(m,d*8,0,9,17,4)
  box(m,d*5,-8,13,3,10,1,sun,"light")
 end
 arch(m,0,17,9,8,4,16)
end
local clam=group(city,"Pearl",C(-107,5,-19)*A(0,.78,0))
for _,s in {-1,1} do
 local half=group(clam,if s>0 then "Crown" else "Bowl",C(0,s*1.2,0)*A(if s<0 then .15 else -1.15,0,0))
 local prev
 for j=-28,28 do
  local a=j*.045
  local r=24-10*(j/28)^2+.8*cos(j*pi/4)
  local ridge=cos(j*pi/4)
  local cf=A(0,a,0)
  part(half,cf*C(0,s*(2+.55*ridge),r*.49),V(2.7,5,r*1.1),if ridge>.25 then "FF9EAD" else "B33992","o")
  part(half,cf*C(0,s*.34,r*.52),V(2.4,2.6,r),if ridge>.25 then "FFA4C5" else "DD75B9","o")
  local v=cf*V(0,s*(.34+.57*ridge),r)
  if prev then rod(half,prev,v+(v-prev).Unit*.45,2.25,"FF6387") end
  prev=v
 end
 oval(half,0,-s*.16,10,19,2,17,"B06BD4")
end
local pearl=oval(clam,0,5,13,9,9,9,"FFFADB")
pearl.Material=Enum.Material.Glass pearl.Reflectance=.16 pearl.Transparency=.56
oval(clam,0,5,13,8.72,8.72,8.72,"FFDDC5").Material=Enum.Material.Neon
oval(clam,1,7,17,1.9,1.9,1,"FFFFFF").Material=Enum.Material.Neon
local glow=Instance.new("PointLight",pearl)
glow.Color=Color3.fromHex("FFB481") glow.Range=16 glow.Brightness=.75
require(script.Parent.SeaGarden)(root,group,part,box,oval,rod,fan,wet)
require(script.Parent.SeaHarbour)(root,group,part,box,oval,rod,fan,wet)
for i=-6,6 do
 local x=i*12
 if math.abs(i)>3 or i%2==0 then fan(square,C(x,4,-33),1.2+math.abs(i)*.25,reef[i%5+1]) end
end
-- Tide charts set into the promenade, tide pools and buried ceramic salvage.
for j=-5,5 do
 local m=group(square,"TidePool",C(14*j,4.17,-23+cos(j)*3)*A(0,j*.83,0))
 for k=-3,3 do
  part(m,C(0,.06,k*.87)*A(0,.11*k,0),V(8.4-math.abs(k)*1.32,.14,.96),"ECC388","o")
  part(m,C(.4*cos(k),.105,k*.87)*A(0,.11*k,0),V(6.8-math.abs(k)*1.4,.1,.42),"FFE2A6","o")
  for _,s in {-1,1} do
   oval(m,4+.18*k,.04,k*.86+.22*s,.36,.08,.24,"936044")
  end
 end
 local x=if j%2==0 then 2 else -2
 for k=1,8 do
  part(m,C(x,.24,-.6)*A(0,k*.24-1,.26)*C(.73,0,0),V(1.87,.44,.34),if k%2==0 then "FF745E" else "FFE0BF","o")
  local cf=C(-x+.7*sin(k*7),.22+k%3*.09,1+1.51*cos(k))*A(0,k,pi/2+.12*cos(k))
  part(m,cf,V(.11,.78,.78),gold,"c")
  part(m,cf*C(.07,0,0),V(.05,.55,.55),sun,"c")
 end
 if j%2==1 then
  local pot=group(m,"Clay",C(0,1.4,0)*A(.1,.6,j*.37))
  oval(pot,0,0,0,2.86,3.1,2.86,"C05944")
  rod(pot,V(0,1,0),V(0,1.8,0),1.87,gold)
  rod(pot,V(0,1.8,0),V(0,1.87,0),1.4,deep)
  rod(pot,V(),V(0,.33,0),2.96,blue)
 else
  fan(m,C(),.72,reef[j%5+1])
 end
end
for _,s in {-1,1} do
 for i=1,4 do
  local m=group(square,"FishTile",C(s*(37+i*9),4.19,30+2*cos(i))*A(0,s*.28,0))
  for k=-3,3 do
   for n=-2,2 do
    if math.abs(k)+math.abs(n)<=3 or (k==-3 and n~=0) then
     box(m,k,.03,n, .91,.11,.91,if k==2 and n==0 then deep elseif n==0 then sun elseif (i+k)%2==0 then blue else "DA633D")
    end
   end
  end
 end
 for k=1,7 do
  local cf=C(s*(72+2*sin(k)),4.25,-35+8*k)
  fan(square,cf,.71+.21*(k%3),reef[k%5+1])
  part(square,cf*C(2,0,1)*A(0,0,pi/2),V(.11,1.41,1.41),"955C58","c")
  part(square,cf*C(2,.06,1)*A(0,0,pi/2),V(.1,.93,.93),"ECC388","c")
 end
end
local cast=script.Parent:FindFirstChild("SeaCast")
require(cast)(root,group,part,box,oval,rod,fan)
-- Keep the actors close enough that foreground reefs cannot hide them.
root.Stories:SetAttribute("StageScale",.29)
for _,m in root.Stories:GetChildren() do m:ScaleTo(m:GetScale()*.29) end
for _,m in {root.Turtle,root.Diver,root.Octopus} do m:ScaleTo(m:GetScale()*.29) end
count=0 -- Include cloned actors in the MapClient load threshold.
for _,d in root:GetDescendants() do
 if d:IsA("BasePart") then count+=1 assert(d.Position.Z<=38 or d.Position.Y<=4.3,d:GetFullName()) end
end
if prior then prior:Destroy() end
root.Parent=store
return count
