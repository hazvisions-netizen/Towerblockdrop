-- Run as a Studio ModuleScript beside SeaCast. Replaces only this local build.
assert(game.PlaceId==0 and not game.RunService:IsRunning())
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
wet(box(square,0,4.07,46,164,.13,10,"F4C98D"),21,.32)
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
-- Stepped streets above the trench
for i=-7,7 do for j=1,4 do
 local h=rng:NextNumber(75,133)
 local x,z=i*38+rng:NextNumber(-6,6),-64-(j-1)*49+rng:NextNumber(-7,7)
 if j==2 or j==3 then h=146+rng:NextNumber(-8,5) end
 local m=group(city,"House",C(x,h-153,z)*A(0,rng:NextNumber(-.18,.18),0))
 box(m,0,-h/2,0,29,h,32,if i%2==0 then "946583" else "6A68A0")
 wet(box(m,0,0,0,33,3,35,light),26,.28)
 box(m,0,2,0,29,1.4,31,blue)
 for k=-1,1 do
  box(m,9*k,-10,16,5,12,1.3,deep)
  box(m,9*k,-10,16.8,3,9,.5,if (k+i)%2==0 then sun else mint,"light")
 end
 if (i+j)%3==0 then
  for k=-1,1,2 do pillar(m,k*10,2,7,19,3.5) end
  arch(m,0,20,7,10,3.8,16)
 else
  for k=1,5 do box(m,0,2+k*1.45,0,27-k*3,1.5,26-k*3,if k==5 then gold else rock) end
 end
end end
for i=-5,5 do
 for k=1,6 do box(city,i*14,3-k*1.36,-40-k*2.25,13.85,1.8,2.4,if k==1 then gold else light) end
end
for j=-5,5 do
 local x=j*42
 local z=if math.abs(j)>3 then 87 else 130
 for n=0,2 do
  box(city,x,-31-n*27,z,37-n*2,4,33,"CF844F")
  for k=-1,1,2 do pillar(city,x+k*13,-56-n*27,z,24,6) end
 end
end
for i=1,46 do
 local a=i*2*pi/46
 local x,z=405*cos(a),-120-295*sin(a)
 if z<36 then
  local h=rng:NextNumber(140,320)
  box(city,x,h/2-160,z,43,h,44,deep)
  box(city,x,h-160,z,51,9,49,blue)
  if i%2==0 then oval(city,x,h-153,z,39,47,39,blue) end
 end
end
-- A second district below the front edge, visible looking back from the whale.
for i=-10,10 do for j=1,4 do
 local z=49+j*46
 local h=rng:NextNumber(48,114)
 local m=group(city,"Canal",C(i*41,h-155,z)*A(0,rng:NextNumber(-.23,.23),0))
 box(m,0,-h/2,0,36,h,38,"7F598D")
 wet(box(m,0,0,0,38,3,40,light),28,.36)
 for _,k in {-1,1} do
  for l=-1,1 do box(m,k*18,-12,l*11,1,13,4,if i%2==0 then mint else sun,"light") end
  pillar(m,k*11,1,0,16,4)
 end
 if j%2==0 then arch(m,0,16,0,11,4,16) else oval(m,0,1,0,29,21,30,gold) end
end end
for j=-3,3 do
 do
  box(city,j*21,-17,40,16,27,4,deep)
  box(city,j*21,-19,42,9,23,1,sun,"light")
  pillar(city,j*21+9,-120,41,115,4)
 end
end
local palace=group(root,"Temple",C(-270,-19,-175)*A(0,.52,0))
box(palace,0,-49,0,148,208,114,rock)
for k=0,10 do box(palace,0,46+k*2,62-k*2,118-k*2,3,42,if k%2==0 then gold else light) end
box(palace,0,97,-10,115,69,66,deep)
for i=-3,3 do
 pillar(palace,i*19,62,35,67,10)
 box(palace,i*19,94,24,6,48,3,sun,"light")
end
for k=0,5 do box(palace,0,129+k*5,0,152-k*14,6,108-k*9,({sun,blue,gold,light,gold,sun})[k+1]) end
oval(palace,0,154,0,77,66,66,gold)
for i=-2,2 do
 pillar(palace,i*29,147,0,if i==0 then 65 else 41-7*math.abs(i),10)
end
part(palace,C(0,140,56)*A(0,0,.785),V(25,25,6),gold)
part(palace,C(0,140,60)*A(0,0,.785),V(16,16,4),mint,"light")
for i=-3,3 do
 local a=i*.35
 part(palace,C(sin(a)*31,154+cos(a)*29,18)*A(0,0,-a),V(3,15,3),"FFD673","light")
 box(palace,i*18,124,42,13,3,3,"FFB646","light")
end
for i=0,3 do
 pillar(city,140+i*78,-145,-180,237-i*6,20)
 if i<3 then arch(city,179+i*78,89-i*6,-180,39,16,if i==0 then 6 else 16) end
end
-- Two monumental pearl guardians
for _,s in {-1,1} do
 local m=group(city,"Sentinel",C(s*184,0,-182)*A(0,-s*.65,0))
 box(m,0,-67,0,54,156,55,rock)
 for k=-2,2 do pillar(m,k*10,-62,28,72,5) end
 for k=-2,2 do box(m,k*6,43,14,3,49,1,gold) end
 box(m,0,12,0,65,10,60,sun)
 box(m,0,50,0,35,71,27,blue)
 for _,k in {-1,1} do
  box(m,k*21,69,0,12,31,30,gold)
  box(m,k*9,100,16,10,3,2,mint,"light")
  rod(m,V(k*23,54,0),V(k*9,65,28),12,light)
 end
 box(m,0,98,0,34,36,31,light)
 box(m,0,115,0,43,7,38,gold)
 for k=-2,2 do box(m,k*8.5,121,0,6,13+12*(k%2),16,sun) end
 oval(m,0,73,29,15,15,15,mint).Material=Enum.Material.Neon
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
for _,s in {-1,1} do
 for j=1,17 do
  local x,z=s*rng:NextNumber(94,206),rng:NextNumber(-127,9)
  local y=rng:NextNumber(-45,7)
  oval(city,x,y-61,z,74,122,76,if j%2==0 then "585594" else "89659C")
  if s<0 or j<6 then fan(city,C(x,y-5,z),rng:NextNumber(2.5,6.5),reef[j%5+1]) end
 end
end
oval(city,131,-55,-65,122,106,102,"624A8F")
for j=-4,4 do
 local x=j*33
 local h=17+12*sin(2*j)
 pillar(city,x,-68,-160,68+h,9)
 if j%3~=0 then arch(city,x+16.5,h,-160,16.5,7,if j%2==0 then 16 else 6) end
end
local wreck=group(city,"Galleon",C(124,0,-60)*A(.13,-.5,-.23))
for _,s in {-1,1} do
 for i=-5,5 do
  local h=20+math.abs(i)^1.6
  if s==1 and math.abs(i)<2 then h=7 end
  box(wreck,i*7,h/2-11,s*(16-i*i*.26),7.1,h,4,if i%2==0 then "8E473C" else "B56542")
  box(wreck,i*7,h-10,s*(16-i*i*.26),7.4,2,5,gold)
 end
end
box(wreck,0,0,0,70,5,29,"593550")
rod(wreck,V(-5,0,0),V(-14,53,0),3,rock)
rod(wreck,V(-35,39,0),V(14,45,0),2,sun)
local clam=group(city,"Pearl",C(-106,10,-22)*A(0,.6,0))
for i=-5,5 do
 for _,s in {-1,1} do
  part(clam,A(s*.46+.41,i*.173,0)*C(0,0,12),V(6,4,29),if i%2==0 then "FD83C2" else "D0469C","o")
 end
end
oval(clam,0,7,16,10,10,10,"FFE7C0")
for k=-3,3 do
 local x=113+k*6
 fan(city,C(x,-4,-25+6*cos(k)),2.3+cos(k),reef[k%5+1])
end
local anchor=group(wreck,"Anchor",C(14,3,20)*A(0,0,.45))
rod(anchor,V(0,-9,0),V(0,10,0),2,deep)
rod(anchor,V(-5,6,0),V(5,6,0),1.8,deep)
for _,k in {-1,1} do
 rod(anchor,V(0,-9,0),V(7*k,-5,0),2,deep)
 rod(anchor,V(7*k,-5,0),V(8*k,0,0),2,deep)
end
local sub=group(root,"Sub",C(100,39,-34)*A(0,-.5,0))
oval(sub,0,0,0,28,14,13,"FFB214")
oval(sub,-9,0,0,13,12,12,deep)
oval(sub,-10,1,0,12,9,11,"65E7F3")
box(sub,1,7,0,9,4,7,gold)
for i=0,2 do oval(sub,i*4,0,6-i*.4,3,3,1,mint) end
box(sub,13,0,0,4,13,2,"FF7528")
box(sub,-14,-3,0,2,2,3,sun,"light")
for i=-6,6 do
 local x=i*12
 if math.abs(i)>3 or i%2==0 then fan(square,C(x,4,-33),1.2+math.abs(i)*.25,reef[i%5+1]) end
end
local cast=script.Parent:FindFirstChild("SeaCast")
if cast then require(cast)(root,group,part,box,oval,rod,fan) end
for _,d in root:GetDescendants() do
 if d:IsA("BasePart") then assert(d.Position.Z<=38 or d.Position.Y<=4.3,d:GetFullName()) end
end
if prior then prior:Destroy() end
root.Parent=store
return count
