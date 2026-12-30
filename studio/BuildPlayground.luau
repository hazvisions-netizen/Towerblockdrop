-- DA-046 construction playground dressing. Run once in Studio Edit mode after BuildYard.luau.
-- Decorative only: anchored, non-colliding, no shadows, outside every plot's +-9 stud safety box and drop column.
local yard=workspace:FindFirstChild("DropYard")
assert(yard and yard:IsA("Model"),"DropYard must exist")
assert(not yard:FindFirstChild("Playground"),"Playground already exists")
local plots=require(game.ReplicatedStorage.FirstDrop.Plots)
local V=Vector3.new
local pal={
 yellow=Color3.fromHex("FFC83D"),navy=Color3.fromHex("20344B"),cobalt=Color3.fromHex("3867B5"),
 vermilion=Color3.fromHex("E45C42"),light=Color3.fromHex("F5F0E6"),concrete=Color3.fromHex("DAD4C6"),
 wood=Color3.fromHex("EFA153"),
}
local pg=Instance.new("Model")
pg.Name="Playground"
local function add(at,size,color,cyl)
 local p=Instance.new("Part")
 p.Anchored=true
 p.CanCollide=false
 p.CanTouch=false
 p.CastShadow=false
 p.TopSurface=Enum.SurfaceType.Smooth
 p.BottomSurface=Enum.SurfaceType.Smooth
 p.Color=color
 p.Size=size
 if cyl then
  p.Shape=Enum.PartType.Cylinder
  p.CFrame=CFrame.new(at)*CFrame.Angles(0,0,math.pi/2)
 else
  p.CFrame=CFrame.new(at)
 end
 p.Parent=pg
 return p
end
-- Bay number totems behind each plot, clear of the drop column and crane rig
local bayColours={pal.yellow,pal.cobalt,pal.vermilion,pal.navy,pal.yellow,pal.cobalt}
for i=1,#plots do
 local base=plots[i]+V(7,0,-17)
 add(base+V(0,.3,0),V(2.2,.6,2.2),pal.navy)
 add(base+V(0,6.1,0),V(11,.35,.35),pal.light,true)
 local b=add(base+V(1.8,9.6,0),V(3.6,2.4,.2),bayColours[i])
 local gui=Instance.new("SurfaceGui",b)
 gui.Face=Enum.NormalId.Back
 gui.CanvasSize=Vector2.new(240,160)
 local t=Instance.new("TextLabel",gui)
 t.Size=UDim2.fromScale(1,1)
 t.BackgroundTransparency=1
 t.Font=Enum.Font.FredokaOne
 t.TextScaled=true
 t.Text=tostring(i)
 t.TextColor3=if bayColours[i]==pal.yellow then pal.navy else pal.light
end
-- Traffic cones at the yard corners, outside the rails
for _,x in {-79,-72,72,79} do
 for _,z in {-38,38} do
  add(V(x,.1,z),V(.2,1.4,1.4),pal.vermilion,true)
  add(V(x,.8,z),V(1.2,.5,.5),pal.vermilion,true)
 end
end
-- Jersey barriers along both yard edges
for _,z in {-38,38} do
 for x=-60,60,12 do add(V(x,1.1,z),V(11.6,2.2,1.2),pal.concrete) end
end
-- Crate stacks in the four corners
for _,s in {{-76,-30},{76,-30},{-76,30},{76,30}} do
 local x,z=s[1],s[2]
 add(V(x,1.5,z),V(3,3,3),pal.wood)
 add(V(x+3.2,1.5,z),V(3,3,3),pal.wood)
 add(V(x+1.6,4.5,z),V(3,3,3),pal.wood)
end
-- Cable spools
for _,s in {{-64,-31},{64,31}} do
 local x,z=s[1],s[2]
 add(V(x,1.2,z),V(2.4,2.4,2.4),pal.navy,true)
 add(V(x,.15,z),V(.3,3.2,3.2),pal.yellow,true)
 add(V(x,2.25,z),V(.3,3.2,3.2),pal.yellow,true)
end
-- Toy skyline far behind the yard for depth
local bodies={pal.concrete,pal.cobalt,pal.navy,pal.light,pal.wood,pal.yellow}
local roofs={pal.vermilion,pal.yellow}
for i=-7,7 do
 local j=i+7
 local h=12+((j*7)%5)*3
 local w=12+(j%3)*4
 local z=-210+(j%2)*6
 add(V(i*22,h/2,z),V(w,h,10),bodies[j%6+1])
 add(V(i*22,h+.5,z),V(w+1.5,1,11.5),roofs[j%2+1])
end
pg.Parent=yard
local n=0
for _,d in pg:GetDescendants() do if d:IsA("BasePart") then n+=1 end end
return n
