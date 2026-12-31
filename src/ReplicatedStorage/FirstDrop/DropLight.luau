-- Client only. Drive the tween from the replicated clock so cancellation is synchronous.
local L=game.Lighting
local player=game.Players.LocalPlayer
local V,rgb=Vector3.new,Color3.fromRGB
local amber=rgb(255,115,28)
local defaultDusk={ClockTime=19.04,Brightness=.74,ExposureCompensation=-.34,
 Ambient=rgb(33,48,88),OutdoorAmbient=rgb(59,83,137)}
local dusk=defaultDusk
local effects={}
local ready=false
local grade=Instance.new("ColorCorrectionEffect")
local bloom=Instance.new("BloomEffect")
bloom.Size=42
bloom.Threshold=.95
local heat=Instance.new("Highlight")
heat.DepthMode=Enum.HighlightDepthMode.Occluded
heat.FillColor=rgb(255,83,4)
heat.OutlineColor=rgb(255,202,74)
local day,lamps={},{}
local Light={}
-- Per-map presentation is separate from the Lighting properties being tweened.
function Light.remember(s)
 Light.latest={phase=s.phase,round=s.round,start=s.start,deadline=s.deadline}
end
local function lamp(i,pos,range,brightness,color)
 if effects.lunar then
  if i==3 or i==6 or i==4 then return end
  if i==5 then
   if player:GetAttribute("ReducedMotion") then brightness=0 end
   color=rgb(255,211,129)
   range=29 brightness=math.min(6,brightness*1.5)
  elseif i==2 then color=rgb(255,205,150) end
 end
 local l=lamps[i]
 if not l then
  local a=Instance.new("Attachment",workspace.Terrain)
  a.Name="AnvilLight"
  l=Instance.new("PointLight",a)
  lamps[i]=l
 end
 l.Parent.WorldPosition=pos
 l.Range=range
 l.Color=color or amber
 l.Brightness=brightness
 l.Enabled=brightness>.001
end
function Light.setDusk(settings)
 Light.stop()
 table.clear(day)
 ready=true
 dusk=settings or defaultDusk
 effects=dusk.effects or {}
end
function Light.stop()
 if not Light.base then return end
 Light.base=nil
 for k,v in day do L[k]=v end
 for _,l in lamps do l.Enabled=false end
 heat.Adornee=nil
 grade.Parent=nil bloom.Parent=nil heat.Parent=nil
end
local function cancel()
 Light.skip=Light.round
 Light.stop()
end
player.CharacterRemoving:Connect(cancel)
player.CharacterAdded:Connect(cancel)
game.Players.PlayerRemoving:Connect(function(p) if p==player then cancel() end end)
player:GetAttributeChangedSignal("MenuOpen"):Connect(function()
 if player:GetAttribute("MenuOpen") then cancel() end
end)
local function ease(x)
 x=math.clamp(x,0,1)
 return x*x*(3-2*x)
end
function Light.step(s,base,top,t,now)
 -- MapClient must save the daylight baseline before the first grade.
 if not ready then return end
 if Light.base and Light.base~=base then cancel() end
 if not base or Light.skip==s.round or player:GetAttribute("MenuOpen") then Light.stop() return end
 local k=1
 if s.phase=="OBJECT_REVEAL" then k=ease(1+now-s.deadline)
 elseif s.phase=="RESULTS" then k=1-ease(now-s.start)
 elseif s.phase~="COUNTDOWN" and s.phase~="DROP" and s.phase~="RESOLUTION" then k=0 end
 if k<=0 then Light.stop() return end
 if not Light.base then
  Light.base=base Light.top=top Light.round=s.round Light.power=0
  for key in dusk do if key~="effects" then day[key]=L[key] end end
  grade.Parent=L
  if effects.bloom~=0 then bloom.Parent=L end
  local show=workspace:FindFirstChild("DropShow")
  if show then
   for _,stack in show:GetChildren() do
    local m=stack:FindFirstChild("Payload")
    if m and math.abs(m:GetPivot().X-base.X)<1 then heat.Adornee=m heat.Parent=show break end
   end
  end
 end
 local dip=if t>=1.17 then 0 else ease((t-1.05)/.095)
 for key,v in dusk do
  if key=="effects" then continue end
  local a=day[key]
  L[key]=if typeof(a)=="number" then a+(v-a)*k else a:Lerp(v,k)
 end
 L.ExposureCompensation-=dip*.84
 grade.TintColor=Color3.new(1,1,1):Lerp(rgb(203,226,255),k*(effects.tint or 1))
 grade.Contrast=(effects.contrast or .052)*k
 grade.Brightness=-.006*k-.055*dip
 bloom.Intensity=(effects.bloom or .32)*k
 local burn=ease(t)*(1-ease((t-1.17)/2.9))
 local warm=k*(1-.88*dip)
 heat.FillTransparency=1-.76*burn
 heat.OutlineTransparency=1-warm*(.36+.64*burn)
 lamp(1,base+V(0,59,-8),18,1.6*warm)
 lamp(2,base+V(0,top*.68,-8),25,2*warm)
 lamp(3,base+V(0,3,8),16,.65*warm)
 local pos=heat.Adornee and heat.Adornee:GetPivot().Position or base
 lamp(4,pos+V(0,3,3),17,1.4*burn*warm)
 if Light.power>0 and effects.flash~=false then
  local age=now-Light.start
  local v=Light.power*k*(math.exp(-age*11)+.22*math.exp(-age*2.4))
  lamp(5,Light.origin+V(0,3,-3),38,v,rgb(255,155,56))
  lamp(6,base+V(0,4,0),34,v*.26)
 end
end
function Light.hit(o,power)
 if not ready then return end
 Light.origin=o Light.start=workspace:GetServerTimeNow() Light.power=power
 if effects.flash==false then return end
 lamp(5,o+V(0,3,-3),38,power,rgb(255,173,72))
 if not Light.base then return end
 lamp(6,Light.base+V(0,4,0),34,power*.26)
end
return Light
