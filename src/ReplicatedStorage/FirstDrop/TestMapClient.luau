-- DA-118 test map client module (DevMode testmap only). Shows the map agreement in its smallest form:
-- day and dusk Lighting values, and start(root) that adds a sky tint and returns {update, stop}.
return {
 day={ClockTime=17.2,Brightness=2.2,Ambient=Color3.fromRGB(90,60,110),OutdoorAmbient=Color3.fromRGB(150,110,170),FogColor=Color3.fromRGB(240,170,200),FogEnd=900},
 dusk={ClockTime=19.4,Brightness=.6,ExposureCompensation=-.3,Ambient=Color3.fromRGB(40,30,70),OutdoorAmbient=Color3.fromRGB(70,50,110)},
 start=function(root)
  local tint=Instance.new("ColorCorrectionEffect")
  tint.Name="TestMapTint"
  tint.TintColor=Color3.fromRGB(255,225,240)
  tint.Parent=game.Lighting
  return {update=function() end,stop=function() tint:Destroy() end}
 end,
}
