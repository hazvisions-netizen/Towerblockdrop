-- DA-134 tropical lagoon. MapClient owns baseline lighting, DropLight supplies late joins.
local L=game.Lighting
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local sin,cos,pi=math.sin,math.cos,math.pi
local rgb=Color3.fromRGB
local Lagoon={
 day={ClockTime=13.65,GeographicLatitude=23,Brightness=3.1,ShadowSoftness=.08,
 Ambient=rgb(102,130,174),OutdoorAmbient=rgb(149,174,201),ColorShift_Top=rgb(31,17,1),
 FogStart=268,FogEnd=908,FogColor=rgb(160,225,248),ExposureCompensation=-.06,
 EnvironmentDiffuseScale=.22,EnvironmentSpecularScale=.13},
 dusk={Brightness=2.05,ExposureCompensation=-.16,Ambient=rgb(86,95,135),OutdoorAmbient=rgb(134,144,175),
 FogColor=rgb(39,80,140),FogStart=60,FogEnd=695,effects={bloom=.06,flash=true,tint=.11,contrast=.04}},
}
local function animate(root,rest,fx,faces)
 local tide,ship=root.Tide,root.Carrier
 local waves,drift,birds,sprays,lamps={},{},{},{},{}
 local impact=require(script.Parent.Impact)
 local horn=Instance.new("Sound",fx)
 horn.Name="LagoonHorn" horn.SoundId="rbxassetid://9119077419" -- Pro Sound Effects, Ship Horn USS Constellation 2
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
 local _,cloud=mist(fx,C(8,3,-136),210,92,0)
 local bow,spume=mist(fx,C(),24,23,0)
 local function track(obj,list)
  rest[obj]=obj:GetPivot()
  table.insert(list,obj)
 end
 for _,v in root:GetDescendants() do
  if v:IsA("Texture") then table.insert(waves,v)
  elseif v.Name=="Gull" and v.Parent==root.Arch then track(v,birds)
  elseif v.Name=="Spray" then sprays[v]=v.Parent:GetPivot():ToObjectSpace(v:GetPivot())
  elseif v.Name=="Lamp" then table.insert(lamps,v)
  elseif v.Name=="Falls" then
   mist(fx,v:GetPivot()*C(0,2,8),31,19,26)
   for _,p in v:GetChildren() do
    if p.Size.Y>20 then
     local a=Instance.new("Attachment",p)
     a.Position=V(0,p.Size.Y*.47,2)
     local e=Instance.new("ParticleEmitter",a)
     e.Texture="rbxasset://textures/particles/smoke_main.dds" e.Rate=8
     e.EmissionDirection=Enum.NormalId.Bottom e.Speed=NumberRange.new(55,67)
     e.Lifetime=NumberRange.new(p.Size.Y/62) e.Size=NumberSequence.new(3,6)
     e.Transparency=NumberSequence.new(.31,.88) e.LightInfluence=0
     table.insert(faces,a)
    end
   end
  elseif v.Name=="Palm" or v.Name=="Skiff" or v.Name=="Buoy" or v.Name=="Tug" or v.Name=="Float" or v.Name=="Cloud" then track(v,drift) end
 end
 local hull={}
 for _,v in ship:GetDescendants() do if v:IsA("BasePart") then table.insert(hull,v) end end
 rest[ship]=ship:GetPivot() rest[tide]=tide:GetPivot()
 local lastPhase,called,transition,lastAlpha,approach
 local function conceal(alpha)
  if alpha==lastAlpha then return end
  lastAlpha=alpha
  for _,p in hull do p.LocalTransparencyModifier=alpha end
 end
 local function move(s,t,calm)
  local phase=s.phase
  local age=math.max(0,workspace:GetServerTimeNow()-(s.start or 0))
  local u=math.clamp(age/math.max(.01,(s.deadline or 1)-(s.start or 0)),0,1)
  local reveal=phase=="OBJECT_REVEAL"
  local passing=reveal or phase=="COUNTDOWN"
  local progress=if reveal then u*.5 elseif passing then .5+u*.5 else 0
  local build=phase=="BUILDING" or phase=="WAITING"
  if reveal and lastPhase=="BUILDING" then
   transition=os.clock() approach=ship:GetPivot()
   if not calm then cloud:Emit(75) end
  end
  local cut=if transition and reveal then math.clamp((os.clock()-transition)/.54,0,1) else 1
  if passing and called~=s.round then
   called=s.round
   if reveal and age<1 and impact.volume>0 then horn:Play() end
  end
  horn.Volume=impact.volume*(if calm then .27 else .55)*math.clamp(1-(progress-.33)*4,0,1)
  if not passing and horn.IsPlaying then horn:Stop() end
  local wave=if passing then sin(progress*pi) elseif phase=="RESULTS" then .38*(1-u) else 0
  local amp=if calm then .23 else 1
  local alpha=if build then 0 elseif passing then math.max(1-math.clamp(math.abs(2*cut-1)*1.26-.26,0,1),math.clamp((progress-.82)*7.5,0,1)) else 1
  if cut<.5 and approach then
   ship:PivotTo(approach)
  elseif build then
   ship:PivotTo(C(67-26*u,.49*sin(t),-347+59*u)*A(0,1.02,0))
  elseif passing then
   local x=if calm then -42-180*progress else -7-278*progress
   ship:PivotTo(C(x,.61*sin(t),-105)*A(0,.036,0))
   bow.CFrame=C(x-154,3,-78)
   if calm then alpha=math.max(alpha,math.clamp((progress-.64)*4,0,1)) end
  end
  conceal(alpha)
  lastPhase=phase
  spume.Rate=if passing and progress<.78 and not calm then 65 else 0
  for i,v in waves do v.OffsetStudsU=t*(i*2-3)*2.5 v.OffsetStudsV=t*.92*i end
  tide:PivotTo(C(0,.14*sin(1.5*t),0))
  for i,m in drift do
   local base=rest[m]
   local b=sin(t*1.73+i*1.53)
   if m.Name=="Palm" then m:PivotTo(base*A(.032*sin(t+i),0,.062*b))
   elseif m.Name=="Cloud" then m:PivotTo(base+V(55*sin(t*.033+i),0,0))
   else
    local surge=math.exp(-((base.X-95+progress*238)^2)/450)*wave
    local boat=m.Name=="Tug" or m.Name=="Skiff"
    m:PivotTo(base*C(if boat then 5*sin(t*.49+i) else 0,amp*((if boat then .56 else .22)*b+(if base.Z>38 then .12 else .86)*surge),0)*A(.042*b,0,.034*b))
   end
  end
  for m,cf in sprays do
   local on=passing and progress<.77 and not calm
   m:PivotTo(if on then m.Parent:GetPivot()*cf*A(0,.06*sin(t*3),.07*sin(t*4)) else C(0,-325,0))
  end
  for i,m in birds do
   local t1=t*.28+i
   m:PivotTo(rest[m]*C(23*sin(t1),6*sin(2*t1)+amp*48*wave,22*cos(t1))*A(0,t1+pi/2,.23*cos(t1)))
  end
  for _,p in lamps do p.Color=if passing or phase=="DROP" then rgb(255,149,42) else rgb(255,228,142) end
 end
 return move,function()
  conceal(0)

  for m,cf in sprays do m:PivotTo(rest[m.Parent]*cf) end
  for _,v in waves do v.OffsetStudsU=0 v.OffsetStudsV=0 end
  for _,p in lamps do p.Color=Color3.fromHex("FFDA67") end
 end
end
function Lagoon.start(root)
 local hidden,rest,faces={},{},{}
 local sky=Instance.new("Sky")
 local link,reset
 local fx=Instance.new("Folder",root) fx.Name="LagoonFX"
 local function stop()
  if link then link:Disconnect() end
  if reset then reset() end
  for _,a in faces do a:Destroy() end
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
  move,reset=animate(root,rest,fx,faces)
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
return Lagoon
