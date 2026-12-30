-- DA-029 arena props. Rebuilds Workspace.DropYard.Playground.Props from the imported Blender meshes.
-- Run in Studio Edit mode after BuildPlayground.luau. Meshes were imported from assets/blender/da-029 (FBX, cm units, scaled 0.01).
local pg=workspace.DropYard:FindFirstChild("Playground")
assert(pg,"run BuildPlayground.luau first")
assert(not pg:FindFirstChild("Props"),"Props already exists")
local props=Instance.new("Folder")
props.Name="Props"
local MESH={
 traffic_cone={id="rbxassetid://100791112643131",size=Vector3.new(2,2.38,2),color="E45C42",at={{-76,14},{-76,-12},{76,14},{76,-12}}},
 crate_stack={id="rbxassetid://104189960418284",size=Vector3.new(7.5,6.5,6),color="EFA153",at={{-62,28},{62,-28}}},
 jersey_barrier={id="rbxassetid://130538382880094",size=Vector3.new(10,2.5,2.25),color="FFC83D",at={{-24,38.6},{24,38.6}}},
}
local DECK_TOP=4
local AssetService=game:GetService("AssetService")
for name,s in MESH do
 local source=AssetService:CreateMeshPartAsync(s.id)
 for i,xz in s.at do
  local m=Instance.new("Model")
  m.Name=name.."_"..i
  local p=source:Clone()
  p.Name=name
  p.Size=s.size
  p.Anchored=true
  p.CanCollide=false
  p.CanTouch=false
  p.CastShadow=false
  p.Material=Enum.Material.SmoothPlastic
  p.Color=Color3.fromHex(s.color)
  p.CFrame=CFrame.new(xz[1],DECK_TOP+s.size.Y/2,xz[2])
  p.Parent=m
  m.Parent=props
 end
end
props.Parent=pg
return #props:GetChildren()
