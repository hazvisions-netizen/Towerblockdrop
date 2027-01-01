-- Run ONCE in the downloaded viewer copy, after checking its filename and version.
local version,date=80,"2027-01-01"
local ss=game.ServerStorage
assert(game.PlaceId==0 and game.GameId==0 and game.RunService:IsEdit(),"Offline Edit only")
assert(not ss:FindFirstChild("MapViewer") and workspace:FindFirstChild("DropYard"),"Fresh copy only")
assert(game.Name=="DropAnything MAP VIEWER - DO NOT PUBLISH.rbxl","Check the local filename")
local yard=workspace.DropYard
local harbour=yard.Scenery.Harbour
local base,spawn=workspace.Baseplate,workspace.SpawnLocation
local store=ss.SceneryStore
for _,s in game:GetDescendants() do
 if s:IsA("BaseScript") then s.Enabled=false end
end
local data=Instance.new("Folder")
data.Name="MapViewer"
data:SetAttribute("Version",version)
data:SetAttribute("Date",date)
local before=harbour:Clone()
before.Name="HARBOUR BEFORE"
before:SetAttribute("Baseline",version)
before.Parent=data
local light=Instance.new("Folder",data)
light.Name="Light"
for _,v in game.Lighting:GetChildren() do
 if v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("PostEffect") then v:Clone().Parent=light end
end
local clouds=workspace.Terrain:FindFirstChildOfClass("Clouds")
if clouds then clouds:Clone().Parent=light end
for _,k in {"ClockTime","Brightness","Ambient","OutdoorAmbient","ColorShift_Top","ColorShift_Bottom","GlobalShadows","ShadowSoftness","ExposureCompensation","FogColor","FogStart","FogEnd","GeographicLatitude","EnvironmentDiffuseScale","EnvironmentSpecularScale"} do
 light:SetAttribute(k,game.Lighting[k])
end
harbour.Parent=store
yard.Parent=data
base.Parent=data
spawn.Parent=data
data.Parent=ss
workspace:SetAttribute("DropAnythingViewer","DA-150")
print("Viewer ready. Open Map Viewer and press REBUILD.")
