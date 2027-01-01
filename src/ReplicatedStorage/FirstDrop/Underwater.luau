-- The water is sky and light only. Images generated in art/underwater/light.js.
local L=game.Lighting
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local sin,cos,pi=math.sin,math.cos,math.pi
local rgb=Color3.fromRGB
local Sea={
 day={ClockTime=14.8,GeographicLatitude=24,Brightness=2.7,ShadowSoftness=.18,
  Ambient=rgb(108,124,188),OutdoorAmbient=rgb(158,175,212),ColorShift_Top=rgb(33,18,3),
  FogStart=80,FogEnd=540,FogColor=rgb(22,52,144),ExposureCompensation=-.05,
  EnvironmentDiffuseScale=.16,EnvironmentSpecularScale=.12},
 dusk={Brightness=1.96,ExposureCompensation=-.16,Ambient=rgb(83,87,132),
  OutdoorAmbient=rgb(142,155,182),FogColor=rgb(15,28,98),FogStart=54,FogEnd=380,
  effects={bloom=.14,flash=true,tint=.16,contrast=.04}},
}
local function water(root,dome,hide)
 dome.CelestialBodiesShown=false dome.StarCount=0
 for _,s in {"Bk","Ft","Lf","Rt"} do dome["Skybox"..s]="rbxassetid://132378894176157" end
 dome.SkyboxUp="rbxassetid://136036456072744"
 dome.SkyboxDn="rbxassetid://89884251463522"
 for _,v in L:GetChildren() do if v:IsA("Sky") or v:IsA("Atmosphere") then hide(v) end end
 for _,v in workspace.Terrain:GetChildren() do if v:IsA("Clouds") then hide(v) end end
 dome.Parent=L
 local ripple,shafts={},{}
 for _,d in root:GetDescendants() do
  if d:IsA("Texture") then table.insert(ripple,d)
  elseif d:IsA("Beam") then table.insert(shafts,d) end
 end
 return function(t)
  for i,v in ripple do
   local r=v.StudsPerTileU
   v.OffsetStudsU=r*(t*.026+.043*sin(t*.8+i))
   v.OffsetStudsV=r*(.08*cos(t*.61+i)-t*.019)
  end
  for i,v in shafts do v.Width1=v.Width0*(2.8+.6*sin(t*.82+i)) end
 end
end
local function clamp(t) return math.clamp(t,0,1) end
local function smooth(t) t=clamp(t) return t*t*(3-2*t) end
local function swim(w,t,calm)
 local amp=if calm then .32 else 1
 local dive=smooth((t-1.25)/1.45)
 local beat=sin(clamp((t-1.32)/1.2)*pi)
 local head=C(-114+119*t,55+3*sin(t*2)-25*dive,-98-9*t-145*dive-9*math.min(t,0)^2)
  *A(0,.12+.74*dive,.07*cos(t*2)-.11*dive)
 w.Head:PivotTo(head)
 for _,m in w.Head:GetChildren() do
  if m.Name=="Cheek" then
   local blink=1-.95*math.max(0,1-math.abs(t+1.06)*8)
   local cf=m:GetPivot()*C(20*m:GetAttribute("Side"),1.2,42.5)*A(0,.21*m:GetAttribute("Side"),0)
   local eye=m.Eye
   cf*=A(0,-.84*m:GetAttribute("Side")*(1-smooth((t+.55)/.57)),0)
   eye:PivotTo(cf)
   eye.Look:PivotTo(cf*C(1.7*cos(t*2.1),-1.25*sin(t*2),2.82))
   for _,p in eye:GetDescendants() do
    if p:IsA("BasePart") then p.LocalTransparencyModifier=1-blink end
   end
   m.Lid.Transparency=blink
  end
 end
 local prev=head
 for i=1,6 do
  local m=w["Spine"..i]
  local theta=amp*(.082*sin(t*3.1-i*.65)-beat*.022)
  local pose=prev*A(0,-.043*cos(t*2-i*.43)-.075*dive,theta)*C(if i==1 then -53 else -22,0,0)
  m:PivotTo(pose)
  for _,v in m:GetChildren() do
   if v.Name=="Flipper" or v.Name=="Fluke" then
    local sign=v:GetAttribute("Side")
    if i==1 then v:PivotTo(pose*C(21,-12,sign*28)*A(sign*.26*sin(t*2)*amp,0,-.1))
    else v:PivotTo(pose*C(-10,0,0)*A(sign*.58*beat,0,-.48*beat)) end
   end
  end
  prev=pose
 end
 return head
end
-- Only a pose provider. The test shot ends on exactly the reveal pose.
Sea.cams={{name="Whale",frame=function(root,elapsed)
 local h=swim(root.Whale,math.clamp(elapsed-2,-2,0),false)
 local p=h:PointToWorldSpace(V(-10,7,72))
 return CFrame.lookAt(p,p+V(1,-.18,.06-elapsed*.055))
end}}
local function animate(root,fx,emitters)
 local impact=require(script.Parent.Impact)
 local call=Instance.new("Sound")
 call.Name="WhaleCall" call.SoundId="rbxassetid://9126210261" -- Pro Sound Effects, Whale Vocal Underwater (Roblox)
 call.PlaybackSpeed=.76 call.Volume=0 call.Parent=fx
 local w=root.Whale
 local pods,plants,drifters,paddles,arms,springs={},{},{},{},{},{}
 local saved={}
 local function home(v) saved[v]=v:GetPivot() return saved[v] end
 local function mist(parent)
  local p=Instance.new("ParticleEmitter")
  p.Texture="rbxassetid://128583031024175"
  p.Color=ColorSequence.new(rgb(177,255,255),rgb(106,186,255))
  p.Speed=NumberRange.new(7,12) p.Lifetime=NumberRange.new(1.7,2.9)
  p.LightEmission=.68 p.SpreadAngle=Vector2.new(14,14)
  p.Size=NumberSequence.new(1.36) p.Rate=0 p.Parent=parent table.insert(emitters,p)
  return p
 end
 local tail=mist(w.Spine6:FindFirstChildOfClass("Part"))
 tail.Size=NumberSequence.new(7) tail.Speed=NumberRange.new(22,44) tail.SpreadAngle=Vector2.new(68,68)
 local gaze=mist(root.Treasure.Crab:FindFirstChildOfClass("Part"))
 gaze.Texture="rbxasset://textures/particles/sparkles_main.dds"
 gaze.Color=ColorSequence.new(rgb(255,212,90))
 for _,m in root:GetDescendants() do
  if m.Name=="Shoal" then
   local fish={}
   for _,f in m:GetChildren() do
    table.insert(fish,{f,m:GetPivot():ToObjectSpace(f:GetPivot())})
   end
   table.insert(pods,{home(m),fish})
  elseif m.Name=="Fan" or m.Name=="Kelp" then
   local pieces={}
   for _,p in m:GetChildren() do
    local rel=m:GetPivot():ToObjectSpace(home(p))
    local j=tonumber(p.Name:match("%d+"))
    table.insert(pieces,{p,rel,j})
   end
   table.insert(plants,{m:GetPivot(),pieces})
  elseif m.Name=="Jelly" or m.Name=="Diver" or m.Name=="Sub" or m.Name=="Turtle" then
   table.insert(drifters,m) home(m)
  elseif m.Name=="Paddle" then
   table.insert(paddles,{m,root.Turtle:GetPivot():ToObjectSpace(m:GetPivot())})
  elseif m.Name=="Arm" then
   table.insert(arms,{m,root.Octopus:GetPivot():ToObjectSpace(home(m))})
  elseif m.Name=="Vent" then table.insert(springs,mist(m:FindFirstChildOfClass("Part"))) end
 end
 local active,played,burst=false,nil,false
 local drift=0
 local function tickScene(s,t,calm,dt)
  local phase=s.phase
  local quiet=phase=="COUNTDOWN" or phase=="DROP" or phase=="RESOLUTION"
  if not quiet then drift+=dt*(if calm then .24 else 1) end
  local age=workspace:GetServerTimeNow()-(s.start or 0)
  local reveal=phase=="OBJECT_REVEAL" and age>=0 and age<2.7
  if reveal then
   if played~=s.round then
    played=s.round burst=false
    call.TimePosition=age*.76 call:Play()
   end
   active=true
   swim(w,age,calm)
   call.Volume=.69*impact.volume*clamp((2.65-age)*2)
   if age>=1.8 and not burst then tail:Emit(if calm then 9 else 77) burst=true end
   local fade=smooth((age-2.12)/.55)
   if fade>0 then for _,p in w:GetDescendants() do if p:IsA("BasePart") then p.LocalTransparencyModifier=fade end end end
  elseif active then
   active=false call:Stop()
   swim(w,0,true)
   for _,v in w:GetChildren() do v:PivotTo(v:GetPivot()+V(0,-650,0)) end
   for _,p in w:GetDescendants() do if p:IsA("BasePart") then p.LocalTransparencyModifier=0 end end
  end
  if quiet then tail:Clear() end
  gaze.Rate=if phase=="RESULTS" then 17 else 0
  for _,e in springs do e.Rate=if quiet then 0 elseif calm then 1 else 4 end
  local swell=if reveal and not calm then .24*sin(clamp((age-1.72)*1.2)*pi) else 0
  for _,plant in plants do
   local cf,parts=unpack(plant)
   for _,row in parts do
    local p,rel,k=unpack(row)
    p.CFrame=cf*A(0,0,-swell+.13*sin(1.58*t+cf.X*.21-k*.25))*rel
   end
  end
  for i,m in drifters do
   m:PivotTo(saved[m]*C(2*sin(t*.58+i),1.52*sin(t*.94+i),0)*A(.05*sin(t+i),.14*cos(.53*t+i),.07*sin(t+i)))
  end
  for i,row in paddles do
   local m,cf=unpack(row)
   m:PivotTo(root.Turtle:GetPivot()*cf*A(.5*sin(t*3.5+i)*math.sign(cf.Z),.24*sin(t*3+i),0))
  end
  for i,row in arms do
   local arm,localStart=unpack(row)
   local cf=root.Octopus:GetPivot()*localStart
   for j=1,13 do
    local a=(if j<=4 then .17 else -.32)+.078*cos(t*1.3-j*.37+i)
    cf=cf*A(a,.033*sin(t+i),0)*C(0,0,5)
    arm[tostring(j)]:PivotTo(cf)
   end
  end
  for i,row in pods do
   local cf,fish=unpack(row)
   local a=drift*.58+i
   local scatter=if reveal then smooth(age*2) elseif quiet then 1 elseif phase=="RESULTS" then 1-smooth(age) else 0
   for j,pair in fish do
    local m,rel=unpack(pair)
    local pos=cf*C(35*sin(a),6*cos(a*2),20*cos(a))*A(0,math.atan2(20*sin(a),35*cos(a)),0)
    m:PivotTo(pos*C(rel.Position*(1+.75*scatter))*C(0,sin(3*drift+j),0)*A(0,.15*sin(drift*7+j),.12*cos(drift*2+j)))
   end
  end
 end
 return tickScene,function()
  for _,v in w:GetChildren() do v:PivotTo(C(0,-580,-220)*C(v:GetAttribute("Rest"))) end
  for _,p in w:GetDescendants() do if p:IsA("BasePart") then p.LocalTransparencyModifier=0 end end
  for m,cf in saved do if m.Parent then m:PivotTo(cf) end end
 end
end
function Sea.start(root)
 assert(root:FindFirstChild("Whale") and root:FindFirstChild("Treasure"),"Incomplete sea cast")

 local fx=Instance.new("Folder",root)
 fx.Name="Current"
 local hidden,emitters={},{}
 local function hide(v) hidden[v]=v.Parent v.Parent=nil end
 local dome=Instance.new("Sky")
 local function restore()
  for _,v in emitters do v:Destroy() end
  fx:Destroy() dome:Destroy()
  for v,parent in hidden do v.Parent=parent end
 end
 local ok,move,reset,caustics=pcall(function()
  local wave=water(root,dome,hide)
  local tickScene,clear=animate(root,fx,emitters)
  return tickScene,clear,wave
 end)
 if not ok then restore() error(move) end
 local state=require(script.Parent.DropLight).latest or {phase="WAITING"}
 local clock=0
 local function step(dt)
  local calm=game.Players.LocalPlayer:GetAttribute("ReducedMotion")
  clock+=dt*(if calm then .28 else 1)
  caustics(clock)
  move(state,clock,calm,dt)
 end
 local con=game.RunService.RenderStepped:Connect(step)
 return {update=function(s) state=s end,stop=function()
  con:Disconnect() restore() reset()
 end}
end
return Sea
