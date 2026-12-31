-- Rooftop palette. DropLight snapshots the active baseline and restores it on exit.
local rgb=Color3.fromRGB
local sunset={
 day={ClockTime=16.85,GeographicLatitude=25,Brightness=3.1,ExposureCompensation=.04,
  Ambient=rgb(97,90,146),OutdoorAmbient=rgb(137,142,192),ColorShift_Top=rgb(62,23,7)},
 dusk={ClockTime=17.95,Brightness=1.45,ExposureCompensation=-.16,
  Ambient=rgb(68,66,118),OutdoorAmbient=rgb(100,109,161)},
}
function sunset.apply()
 local l=game.Lighting
 for k,v in sunset.day do l[k]=v end
 local a=l:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere",l)
 a.Color=rgb(255,179,165)
 a.Decay=rgb(158,117,193)
 a.Density=.27
 a.Offset=.1
 a.Haze=1.4
 a.Glare=.1
end
return sunset
