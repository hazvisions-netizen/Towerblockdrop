-- DA-134. MapClient restores daylight. DropLight.remember supplies phase times on arrival.
local L=game.Lighting
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local sin,cos,pi=math.sin,math.cos,math.pi
local rgb=Color3.fromRGB
local Harbour={
 -- Match DropClient startup on first arrival and every return, in either load order.
 day={ClockTime=14,GeographicLatitude=23,Brightness=2.7,ShadowSoftness=.48,
 Ambient=rgb(102,107,133),OutdoorAmbient=rgb(143,148,167),ColorShift_Top=rgb(18,10,3),
 FogStart=156,FogEnd=705,FogColor=rgb(160,225,248),ExposureCompensation=.035,
 EnvironmentDiffuseScale=.22,EnvironmentSpecularScale=.13},
 dusk={Brightness=2.05,ExposureCompensation=-.16,Ambient=rgb(86,95,135),OutdoorAmbient=rgb(134,144,175),
 FogColor=rgb(39,80,140),FogStart=60,FogEnd=695,effects={bloom=.06,flash=true,tint=.11,contrast=.04}},
}
local function animate(root,rest,fx)
 local tide,ship=root.Tide,root.Carrier
 local waves,drift,birds,sprays,lamps={},{},{},{},{}
 local impact=require(script.Parent.Impact)
 local horn=Instance.new("Sound",fx)
 horn.Name="HarbourHorn" horn.SoundId="rbxassetid://9119077419" -- Pro Sound Effects, Ship Horn USS Constellation 2
 horn.PlaybackSpeed=.78
 local function mist(parent,cf,w,h,rate,color)
  local p=Instance.new("Part")
  p.Size=V(w,.2,4) p.Transparency=1 p.CanCollide=false p.CanQuery=false p.CanTouch=false
  p.Anchored=true p.CFrame=cf p.Parent=parent
  local e=Instance.new("ParticleEmitter",p)
  e.Texture="rbxasset://textures/particles/smoke_main.dds"
  e.Color=ColorSequence.new(color or rgb(211,250,255)) e.LightInfluence=0
  e.Lifetime=NumberRange.new(.6,1.1) e.Speed=NumberRange.new(h*.24,h*.54)
  e.Size=NumberSequence.new(h*.43,h) e.Transparency=NumberSequence.new(.24,1)
  e.Rate=rate e.SpreadAngle=Vector2.new(28,24)
  return p,e
 end
 local bow,spume=mist(fx,C(),24,23,0)
 local function track(obj,list)
  rest[obj]=obj:GetPivot()
  table.insert(list,obj)
 end

 local lifts,lines,vehicles={},{},{}
 local beamBase=root.Terminals.Beacon:GetPivot()*C(0,44,0)
 local post=Instance.new("Part",fx)
 post.Size=V(.1,.1,.1) post.Transparency=1 post.Anchored=true
 post.CanCollide=false post.CanQuery=false post.CanTouch=false
 local origin=Instance.new("Attachment",post)
 local far=Instance.new("Attachment",post) far.Position=V(-72,0,0)
 local beam=Instance.new("Beam",post)
 beam.Attachment0=origin beam.Attachment1=far beam.Width0=3 beam.Width1=17
 beam.Color=ColorSequence.new(rgb(255,246,182)) beam.FaceCamera=true
 beam.Transparency=NumberSequence.new(.55,1)
 for _,v in root:GetDescendants() do
  if v:IsA("Texture") then table.insert(waves,v)
  elseif v.Name=="Gull" and v.Parent==root.Flock then track(v,birds)
  elseif v.Name=="Spray" then sprays[v]=v.Parent:GetPivot():ToObjectSpace(v:GetPivot())
  elseif v.Name=="Lamp" then table.insert(lamps,v)

  elseif v.Name=="Spreader" then track(v,lifts)
  elseif v.Name=="Hoist" then lines[v]={v.Size,v.CFrame}
  elseif v.Name=="Freight" then track(v,vehicles)
  elseif v.Name=="Buoy" or v.Name=="Tug" or v.Name=="Float" or v.Name=="Cloud" or v.Name=="Skiff" then track(v,drift) end
 end
 rest[ship]=ship:GetPivot() rest[tide]=tide:GetPivot()
 local lastPhase,called,approach,lit
 local function smooth(p) p=math.clamp(p,0,1) return p*p*(3-2*p) end
 local function move(s,t,calm)
  local phase=s.phase
  local age=math.max(0,workspace:GetServerTimeNow()-(s.start or 0))
  local u=math.clamp(age/math.max(.01,(s.deadline or 1)-(s.start or 0)),0,1)
  local reveal=phase=="OBJECT_REVEAL"
  local passing=reveal or phase=="COUNTDOWN"
  local progress=if reveal then u*.5 elseif passing then .5+u*.5 else 0
  local amp=if calm then .24 else 1
  -- One shipping lane. Meet the countdown at x=-32 with matching tangent.
  -- An early READY hands the actual approach position to the first stretch.
  local x=-528
  if phase=="WAITING" then x=246
  elseif phase=="RESET" then x=558-312*smooth(u)
  elseif phase=="BUILDING" then x=246-55*u
  elseif reveal then
   if lastPhase~="OBJECT_REVEAL" then
    approach=if lastPhase=="BUILDING" then ship:GetPivot().X else 191
   end
   x=191-223*smooth(u)-11*u*(1-u)^2+240*u*u*(1-u)
   x+=(approach-191)*(1-smooth(u*1.55))
  elseif phase=="COUNTDOWN" then
   x=-32-240*u-256*u*u
  end
  local z=-111-22*smooth((math.abs(x)-78)/242)
  ship:PivotTo(C(x,.7+.37*sin(t)*amp,z))
  bow.CFrame=C(x-164,3,z+26)
  lastPhase=phase
  if passing and called~=s.round then
   called=s.round
   if reveal and age<1 and impact.volume>0 then horn:Play() end
  end
  horn.Volume=impact.volume*(if calm then .27 else .55)*math.clamp(1-(progress-.4)*4,0,1)
  if not passing and horn.IsPlaying then horn:Stop() end
  local wave=if passing then sin(progress*pi) elseif phase=="RESULTS" then .38*(1-u) else 0
  spume.Rate=if passing and progress<.78 and not calm then 65 else 0
  for i,v in waves do v.OffsetStudsU=t*(i*2-3)*2.5 v.OffsetStudsV=t*.92*i end
  tide:PivotTo(rest[tide]*C(0,.14*sin(1.5*t),0))
  for i,m in drift do
   local base=rest[m]
   local b=sin(t*1.73+i*1.53)
   if m.Name=="Cloud" then m:PivotTo(base+V(55*sin(t*.033+i),0,0))
   else
    local surge=math.exp(-((base.X-95+progress*238)^2)/450)*wave
    local boat=m.Name=="Tug" or m.Name=="Skiff"
    local meet=if m.Name=="Tug" then 11*wave else 0
    m:PivotTo(base*C(if boat then 5*sin(t*.49+i)+meet else 0,amp*((if boat then .56 else .22)*b+(if base.Z>38 then .12 else .86)*surge),0)*A(.042*b,0,.034*b))
   end
  end
  for m,cf in sprays do
   local on=passing and progress>.08 and progress<.77 and not calm
   m:PivotTo(if on then m.Parent:GetPivot()*cf*A(0,.06*sin(t*3),.07*sin(t*4)) else C(0,-325,0))
  end
  local scatter=if passing then smooth(progress*2) elseif phase=="DROP" or phase=="RESOLUTION" then 1 elseif phase=="RESULTS" then 1-smooth(u) else 0
  for i,m in birds do
   local t1=t*.28+i
   m:PivotTo(rest[m]*C(23*sin(t1)+math.sign(rest[m].X)*scatter*168,6*sin(2*t1)+amp*48*wave,22*cos(t1))*A(0,t1+pi/2,.23*cos(t1)))
  end
  for i,m in lifts do
   local dy=(7+9*sin(t*.73+2*i))*m.Parent:GetScale()
   m:PivotTo(rest[m]+V(0,dy,0))
   for _,v in m.Parent:GetChildren() do
    local home=lines[v]
    if home then
     v.Size=home[1]-V(dy,0,0)
     v.CFrame=home[2]+V(0,dy/2,0)
    end
   end
  end
  for i,m in vehicles do m:PivotTo(rest[m]*C(36*sin(t*.31+2*i),0,0)) end
  post.CFrame=beamBase*A(0,t*.78,0)
  local dusk=phase=="COUNTDOWN" or phase=="DROP" or phase=="RESOLUTION"
  if dusk~=lit then
   lit=dusk beam.Enabled=dusk
   for _,p in lamps do p.Material=if dusk then Enum.Material.Neon else Enum.Material.SmoothPlastic end
  end
 end
 return move,function()
  for v,home in lines do v.Size=home[1] v.CFrame=home[2] end
  for m,cf in sprays do m:PivotTo(rest[m.Parent]*cf) end
  for _,v in waves do v.OffsetStudsU=0 v.OffsetStudsV=0 end
  for _,p in lamps do p.Material=Enum.Material.SmoothPlastic end
 end
end
function Harbour.start(root)
 local hidden,rest={},{}
 local sky=Instance.new("Sky")
 local link,reset
 local fx=Instance.new("Folder",root) fx.Name="HarbourFX"
 local function stop()
  if link then link:Disconnect() end
  if reset then reset() end
  fx:Destroy() sky:Destroy()
  for v,p in hidden do v.Parent=p end
  for m,cf in rest do if m.Parent then m:PivotTo(cf) end end
 end
 local ok,result=pcall(function()
  for _,p in {L,workspace.Terrain} do
   for _,v in p:GetChildren() do
    if v:IsA("Sky") or v:IsA("Atmosphere") or v:IsA("Clouds") then hidden[v]=p v.Parent=nil end
   end
  end
  sky.SunAngularSize=9 sky.StarCount=0
  sky.SkyboxUp="rbxassetid://80724863494153" sky.SkyboxDn="rbxassetid://89884182728484"
  for _,side in {"Ft","Bk","Lf","Rt"} do sky["Skybox"..side]="rbxassetid://111963916668485" end
  sky.Parent=L
  local move
  move,reset=animate(root,rest,fx)
  local state=require(script.Parent.DropLight).latest or {phase="WAITING"}
  local t=0
  local function step(dt)
   if not root:IsDescendantOf(workspace) then return end
   local calm=game.Players.LocalPlayer:GetAttribute("ReducedMotion")
   t+=dt*(if calm then .32 else 1)
   move(state,t,calm)
  end
  step(0)
  link=game.RunService.RenderStepped:Connect(step)
  return {update=function(s) state=s end,stop=stop}
 end)
 if not ok then stop() error(result) end
 return result
end
return Harbour
