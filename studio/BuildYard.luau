assert(not workspace:FindFirstChild("DropYard"), "DropYard already exists")
do
local F=game.ReplicatedStorage.FirstDrop
local plots=require(F.Plots)
local part=require(F.Parts)
local V=Vector3.new
local yard=Instance.new("Model")
yard.Name="DropYard"
yard.ModelStreamingMode=Enum.ModelStreamingMode.Persistent
local yellow,blue,red,ink="FFC32A","2756AD","F05B36","243851"
local function box(at,size,c,m) return part(yard,at,size,c,m) end
local function beam(a,b,w,c)
 return box(CFrame.lookAt((a+b)/2,b),V(w,w,(a-b).Magnitude),c)
end
box(V(0,2,0),V(164,4,82),"D9C8B2","Concrete").CanCollide=true
for i,o in plots do
 local function b(x,y,z,w,h,d,c,m) return box(o+V(x,y,z),V(w,h,d),c,m) end
 b(0,-1,0,21,2,21,"F6E8D3","Concrete").CanCollide=true
 b(0,-1,10.53,20,1.65,.1,red)
 for k=-8,8,2 do
  box(CFrame.new(o+V(k,-1,10.6))*CFrame.Angles(0,0,-.42),V(.95,1.7,.12),"FFF0CC")
 end
 for _,s in {-1,1} do
  b(9*s,.05,0,.4,.1,18,blue)
  b(0,.05,9*s,18,.1,.4,blue)
 end
 local sign=b(0,-.82,10.74,5,2,.22,ink)
 local gui=Instance.new("SurfaceGui",sign)
 gui.Face=Enum.NormalId.Back
 gui.CanvasSize=Vector2.new(300,120)
 local l=Instance.new("TextLabel",gui)
 l.Size=UDim2.fromScale(1,1)
 l.BackgroundTransparency=1
 l.TextColor3=Color3.fromHex(yellow)
 l.Font=Enum.Font.FredokaOne
 l.TextScaled=true
 l.Text="BAY 0"..i
 -- DA-080: crane tops sit 6 studs higher than V0.1 so a 12-floor High Rise tower clears the hook.
 -- DA-104: the crane stands centred directly behind its tower (was 9 studs to the left) with the boom straight out over it.
 b(0,1,-11,5,6,5,blue)
 for _,x in {-1.3,1.3} do b(x,31,-11,1.1,56,1.5,yellow) end
 for j=0,12 do
  beam(o+V(-1.3,4+j*4,-11),o+V(1.3,8+j*4,-11),.73,"E79918")
  b(0,4+j*4,-11,3.4,.58,1.6,yellow)
 end
 b(0,56,-11,3.4,.58,1.6,yellow)
 for _,y in {58,61} do b(0,y,-4.75,2,1,14,yellow) end
 for k=0,4 do
  local a=o+V(0,58,-11)+V(0,0,2.5)*k
  beam(a,a+V(0,3,2.5),.72,"E79918")
 end
 b(0,57,0,3,2,3,ink)
 b(0,55.7,0,2,.65,2,yellow)
end
for _,z in {-36,36} do
 for x=-80,80,8 do box(V(x,6,z),V(.65,4,.65),blue) end
 for _,y in {6,8} do box(V(0,y,z),V(161,.5,.55),blue) end
 for x=-72,72,12 do box(V(x,4.04,z*.81),V(8,.08,.6),red) end
end
for i=-3,3 do
 local x=i*23
 box(V(x,7,-29),V(15,6,6),if i%2==0 then blue else red,"Metal")
 for k=-7,7 do box(V(x+k,7,-25.95),V(.23,5.8,.17),ink) end
end
yard.Parent=workspace
workspace.CurrentCamera.CFrame=CFrame.lookAt(V(25,50,105),V(0,16,0))
end
local yard=workspace.DropYard
local box=require(game.ReplicatedStorage.FirstDrop.Parts)
local V=Vector3.new
box(yard,V(0,.27,0),V(1900,.3,1900),"30B9D0","SmoothPlastic","Harbor")
for i=-5,5 do
 local o=V(57*i,0,-110-math.abs(i%3)*28)
 for k=-1,1 do
  local h=8+math.sin(i*2+k)*5
  box(yard,o+V(k*8,h/2,0),V(10,h,14),"657797","Slate")
  box(yard,o+V(k*8,h,0),V(10,1.6,14),"97CB61","Grass")
 end
end
return #yard:GetChildren()
