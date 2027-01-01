-- DA-150. Original v80 lighting. Leave Studio-only, read-only and derived properties untouched.
local L=game.Lighting
local storage=game.ServerStorage
local base={
 ClockTime=14.5,
 FogColor=Color3.new(0.75294125080108643,0.75294125080108643,0.75294125080108643),
 FogEnd=100000,
 EnvironmentDiffuseScale=1,
 Brightness=3,
 ColorShift_Top=Color3.new(0,0,0),
 PrioritizeLightingQuality=true,
 ColorShift_Bottom=Color3.new(0,0,0),
 LightingStyle=Enum.LightingStyle.Soft,
 Outlines=false,
 GlobalShadows=true,
 EnvironmentSpecularScale=1,
 TimeOfDay="14:30:00",
 FogStart=0,
 Ambient=Color3.new(0.27450981736183167,0.27450981736183167,0.27450981736183167),
 OutdoorAmbient=Color3.new(0.27450981736183167,0.27450981736183167,0.27450981736183167),
 ShadowColor=Color3.new(0.69999998807907104,0.69999998807907104,0.72000002861022949),
 ExposureCompensation=0,
 ShadowSoftness=0.20000000298023224,
 GeographicLatitude=0,
}
local originals={
 SunRays={"SunRaysEffect",{
  Enabled=true,
  Spread=0.10000000149011612,
  Intensity=0.009999999776482582,
 }},
 DepthOfField={"DepthOfFieldEffect",{
  Enabled=false,
  FarIntensity=0.10000000149011612,
  FocusDistance=0.05000000074505806,
  InFocusRadius=30,
  NearIntensity=0.75,
 }},
 Sky={"Sky",{
  StarCount=3000,
  SkyboxUp="rbxassetid://6412503613",
  MoonTextureId="rbxassetid://6444320592",
  SkyboxBk="rbxassetid://6444884337",
  CelestialBodiesShown=true,
  SkyboxOrientation=Vector3.new(0, 0, 0),
  SkyboxLf="rbxassetid://6444884337",
  SkyboxDn="rbxassetid://6444884785",
  SunTextureId="rbxassetid://6196665106",
  SunAngularSize=11,
  SkyboxFt="rbxassetid://6444884337",
  SkyboxRt="rbxassetid://6444884337",
  MoonAngularSize=11,
 }},
 Atmosphere={"Atmosphere",{
  Density=0.30000001192092896,
  StartDistance=0,
  Offset=0.25,
  Color=Color3.new(0.78039216995239258,0.78039216995239258,0.78039216995239258),
  Glare=0,
  Haze=0,
  Decay=Color3.new(0.41568627953529358,0.43921568989753723,0.49019607901573181),
 }},
 LightingPreset={"StringValue",{
  Value="",
 }},
 Bloom={"BloomEffect",{
  Threshold=2,
  Enabled=true,
  Intensity=1,
  Size=24,
 }},
}
local M={}
function M.stage()
 assert(game.RunService:IsEdit())
 if L:GetAttribute("MapEditLight") then
  assert(storage:FindFirstChild("GameLighting"),"Missing game lighting")
  return
 end
 assert(not storage:FindFirstChild("GameLighting"))
 local folder=Instance.new("Folder")
 folder.Name="GameLighting"
 for k,v in base do
  assert(L[k]==v,"Lighting changed: "..k)
  folder:SetAttribute(k,if typeof(v)=="EnumItem" then tostring(v) else v)
 end
 for _,child in L:GetChildren() do
  local def=originals[child.Name]
  assert(def and child.ClassName==def[1],child.Name)
  for k,v in def[2] do assert(child[k]==v,child.Name.."."..k) end
 end
 for name in originals do assert(L:FindFirstChild(name),name) end
 folder.Parent=storage
 -- Studio recreates LightingPreset on load if removed.
 for _,v in L:GetChildren() do if v.Name~="LightingPreset" then v.Parent=folder end end
 folder:SetAttribute("LightingPreset",L.LightingPreset.Value)
 L:SetAttribute("MapEditLight",true)
 L.FogStart=95000
 L.ExposureCompensation=-.64
 L.ClockTime=13
 L.OutdoorAmbient=Color3.fromRGB(150,158,175)
 L.Ambient=L.OutdoorAmbient
end

function M.restore()
 if not L:GetAttribute("MapEditLight") then return end
 local folder=storage:FindFirstChild("GameLighting")
 for _,k in {"ExposureCompensation","ClockTime","FogStart","Ambient","OutdoorAmbient"} do
  local v=folder and folder:GetAttribute(k)
  L[k]=if v==base[k] then v else base[k]
 end
 for name,def in originals do
  local child=if name=="LightingPreset" then L:FindFirstChild(name) else folder and folder:FindFirstChild(name)
  if not child or child.ClassName~=def[1] then child=Instance.new(def[1]) child.Name=name end
  for k,v in def[2] do if child[k]~=v then child[k]=v end end
  child.Parent=L
 end
 L:SetAttribute("MapEditLight",nil)
end
return M
