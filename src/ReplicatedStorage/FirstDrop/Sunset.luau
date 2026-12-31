-- The map switcher owns the day baseline and DropLight owns dusk.
local rgb=Color3.fromRGB
local life=require(script.Parent:WaitForChild("WorldLife"))
local sunset={
 day={ClockTime=16.85,GeographicLatitude=25,Brightness=3.1,ExposureCompensation=.04,
  Ambient=rgb(97,90,146),OutdoorAmbient=rgb(137,142,192),ColorShift_Top=rgb(62,23,7),ShadowSoftness=.23},
 dusk={ClockTime=17.72,Brightness=2.12,ExposureCompensation=-.06,
  Ambient=rgb(107,107,165),OutdoorAmbient=rgb(132,145,198)},
}
-- MapClient waits for streaming. Preserve the phase received during that wait.
local latest
function sunset.remember(s)
 latest={phase=s.phase,round=s.round,start=s.start,deadline=s.deadline}
end
function sunset.start(root)
 local l=game.Lighting
 -- The painted horizon already contains the sun and its glow.
 local rays=l:FindFirstChildOfClass("SunRaysEffect")
 local active=rays and rays.Enabled
 if rays then rays.Enabled=false end
 local sky=l:FindFirstChildOfClass("Sky")
 local bodies=sky and sky.CelestialBodiesShown
 if sky then sky.CelestialBodiesShown=false end
 local previous=l:FindFirstChildOfClass("Atmosphere")
 local a=previous or Instance.new("Atmosphere")
 local old={}
 for key,v in {Color=rgb(255,179,165),Decay=rgb(158,117,193),Density=.19,Offset=.1,Haze=1,Glare=.1} do
  old[key]=a[key]
  a[key]=v
 end
 a.Parent=l
 local motion=life(root,a)
 if latest then motion.update(latest) end
 local function stop()
  motion.stop()
  if rays then rays.Enabled=active end
  if sky then sky.CelestialBodiesShown=bodies end
  if previous then
   for key,v in old do a[key]=v end
  else a:Destroy() end
 end
 return {update=motion.update,stop=stop}
end
return sunset
