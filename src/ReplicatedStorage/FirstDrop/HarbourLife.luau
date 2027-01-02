-- DA-134. MapClient restores daylight. DropLight.remember supplies phase times on arrival.
local L=game.Lighting
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local sin,cos,pi=math.sin,math.cos,math.pi
local rgb=Color3.fromRGB
local Harbour={
 -- Match DropClient startup on first arrival and every return, in either load order.
 day={ClockTime=14,GeographicLatitude=23,Brightness=2.7,ShadowSoftness=.48,
 Ambient=rgb(102,107,133),OutdoorAmbient=rgb(143,148,167),ColorShift_Top=rgb(18,10,3),
 FogStart=185,FogEnd=794,FogColor=rgb(160,225,248),ExposureCompensation=.035,
 EnvironmentDiffuseScale=.22,EnvironmentSpecularScale=.13},
 dusk={Brightness=2.05,ExposureCompensation=-.16,Ambient=rgb(86,95,135),OutdoorAmbient=rgb(134,144,175),
 FogColor=rgb(39,80,140),FogStart=60,FogEnd=695,effects={bloom=.06,flash=true,tint=.11,contrast=.04}},
}
-- All actors use the server's build clock. Park each group as a unit on early READY or cleanup.
local function stories(root,rest,mist,fx)
 local stage=root.Stories
 local current,haunt
 local splash,spray=mist(fx,C(),4,8,0)
 local origins={}
 for _,m in stage:GetDescendants() do
  if m:IsA("Model") then origins[m]=m:GetPivot() end
 end
 rest[root.FishCam.Curious]=root.FishCam.Curious:GetPivot()
 local function place(m,cf)
  m:PivotTo(cf)
 end
 local function ramp(x) return math.clamp(x,0,1) end
 local function arc(x) return sin(pi*ramp(x)) end
 local tow=Instance.new("Part",fx)
 tow.Anchored=true tow.CanCollide=false tow.CanQuery=false tow.CanTouch=false
 tow.Color=rgb(255,228,156) tow.Transparency=1
 local parts={}
 local function fade(m,u)
  if not parts[m] then
   parts[m]={}
   for _,v in m:GetDescendants() do if v:IsA("BasePart") then table.insert(parts[m],v) end end
  end
  local a=1-ramp(math.min(u,1-u)*12)
  if parts[m][1].LocalTransparencyModifier~=a then
   for _,v in parts[m] do v.LocalTransparencyModifier=a end
  end
 end
 local function hide(m)
  if not m then return end
  fade(m,.5)
  m:PivotTo(origins[m])
  for _,v in m:GetDescendants() do
   if origins[v] then v:PivotTo(origins[v]) end
  end
 end
 local actions={}
 function actions.Ducks(m,u)
  local f=ramp((u-.13)*3.7)
  local box=m.Box
  local p=C(-119,32-31*f*f,-52)*A(0,-.25,-.22*f)
  place(box,p)
  place(m.Rig,C(-119,32+3*f,-52)*A(0,-.25,0))
  local a=ramp((f-.78)*5)*1.7
  for _,s in {-1,1} do
   place(if s<0 then box.Left else box.Right,p*C(s*9,0,4.1)*A(0,s*a,0))
  end
  if f==1 then
   splash.CFrame=C(-119,2,-48) spray.Rate=if u<.51 then 78 else 0
  end
  for i=1,10 do
   local k=ramp((u-.31-i*.013)*1.88)
   local x=-119+((i%3)*6+32)*k
   local z=-47+8*sin(i*2)*k+9*k
   place(m["Duck"..i],C(x,1-6*(1-ramp(k*12))+arc(k*3)*6+.4*sin(u*23+i),z)*A(0,1+.3*sin(i+u*7),0))
  end
 end
 function actions.Chase(m,u)
  local x=-294+111*u
  place(m.Runaway,C(x,6.78+1.4*arc(u*5-2),-28.6)*A(0,-.17,-.13*sin(u*47)))
  place(m.Driver,C(x-17-9*sin(u*pi),6.1,-28.6)*A(0,pi,.035*sin(u*28)))
 end
 function actions.Pod(m,u)
  for i,v in {m.Mother,m.Calf} do
   local k=ramp((u-(i-1)*.34)*1.64)
   local x=-21-60*k
   local y=-5+(if i==1 then 26 else 17)*arc(k)
   place(v,C(x,y,-51+i*2)*A(.1,0,(k-.5)*2.6))
   if k>0 and math.abs(y-1)<3 then splash.CFrame=C(x,1,-51+i*2) spray.Rate=62 end
  end
 end
 function actions.Pelican(m,u)
  local k=ramp(u*2.8)
  local p=C(92-29*(1-k),7.66+16*(1-k)^2,12)*A(-.39*arc(u*4-1.9),-.61,0)
  place(m.Bird,p)
  for _,s in {-1,1} do
   local flap=(1-k)*sin(u*57)-1.12*k
   place(if s==1 then m.Bird.Starboard else m.Bird.Port,p*C(s*1.62,2,0)*A(0,0,s*flap))
  end
  local f=ramp((u-.51)*2.28)
  place(m.Escape,C(88-8*f,11.86-14*f+10*arc(f),17+8*f)*A(f*3-1.4,-1,0))
  if f>.87 then splash.CFrame=C(81,1,24) spray.Rate=46 end
 end
 function actions.Catch(m,u)
  local k=ramp((u-.57)*2.68)
  local p=root.FishingBoat:GetPivot()*C(5+10*k,3.4-11*k,0)*A(0,0,-1.19*(1-ramp(u*3))-.98*k)
  place(m.Worker,p)
  local j=ramp((u-.34)*1.69)
  place(m.Monster,C(-86-8*j,-6+16*arc(j),33)*A(-1.12+2.87*j,-.47,0))
  if j>.71 then splash.CFrame=C(-90,1,32) spray.Rate=78 end
 end
 function actions.Ski(m,u)
  local x=70-154*u
  local z=-47+2*sin(u*8)
  local a=V(x+8,2.72,z)
  local b=V(x+31,3.61+4*arc(5*u-2),z+3*sin(u*7))
  place(m.Speedboat,C(x,1,z)*A(0,.1*cos(u*8),-.12))
  local p=C(b)*C(2.64,-2.45,0)*A(0,0,-.14)
  place(m.Skier,p)
  place(m.Skier.Arm,p*C(.92,2.79,0)*A(0,0,.67*sin(u*31)))
  tow.Size=V(.16,.16,(a-b).Magnitude) tow.CFrame=CFrame.lookAt((a+b)*.5,b)
  tow.Transparency=0
  splash.CFrame=C(a) spray.Rate=55
 end
 local names={"Ducks","Chase","Pod","Pelican","Catch","Ski"}
 return function(s,age,t,calm)
  if not s then hide(current) if haunt then hide(stage.Ghost) end return end
  local round=s.round or 0
  local u=(age-3)/5
  local running=s.phase=="BUILDING" and not calm and u>=0 and u<1
  local name=names[1+(round-1+math.floor(round/20))%6]
  local active=if running then stage[name] else nil
  local ghost=running and (round+math.floor(round/20))%12==3
  if active~=current then
   hide(current) current=active
   tow.Transparency=1
  end
  spray.Rate=0
  if active then actions[name](active,u) fade(active,u) end
  if ghost then
   fade(stage.Ghost,u)
   place(stage.Ghost,C(114-u*195,2+sin(11*u)+6*arc(u),-73)*A(0,.14,.07*sin(u*10)))
  elseif haunt then hide(stage.Ghost) end
  haunt=ghost
  local k=if calm then 0 else (t%6)/6
  local f=arc(k)
  place(root.FishCam.Curious,root.FishCam:GetPivot()*C(-10*cos(k*pi)*cos(k*pi),2.8-2.24*f,-17+13.44*f^3)*A(.09,.45*(1-f),.21*sin(k*4*pi)))
 end
end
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
 local act=stories(root,rest,mist,fx)
 local bow,spume=mist(fx,C(),9,16,0)
 spume.Acceleration=V(16,-6,0)
 local smoke,stack=mist(fx,C(),7,18,6,rgb(206,232,245))
 stack.Acceleration=V(7,3,0) stack.Transparency=NumberSequence.new(.52,1)
 stack.Lifetime=NumberRange.new(1,2.4)
 local function jet(parent,a,b,dir0,dir1,width,color,alpha)
  local function point(p,d)
   local v=Instance.new("Attachment",parent)
   v.Position=p v.Axis=d.Unit
   return v
  end
  local v=Instance.new("Beam",parent)
  v.Attachment0=point(a,dir0) v.Attachment1=point(b,dir1)
  v.CurveSize0=dir0.Magnitude v.CurveSize1=dir1.Magnitude
  v.Width0=width v.Width1=width*1.58 v.Segments=34 v.FaceCamera=true
  v.LightInfluence=0 v.Transparency=NumberSequence.new(alpha,alpha+.18)
  v.Color=ColorSequence.new(Color3.fromHex(color))
  return v
 end
 for _,s in {-1,1} do
  for i,col in {"5AE5F3","EBFFFF","FFFFFF"} do
   jet(bow,V(0,i*.72,0),V(82,0,s*(39+i*2)),V(9,10-i,s*25),V(29,-6,s*7),7/i,col,.13*i)
  end
 end
 local function cannon(tug)
  local p,e=mist(fx,C(),5,12,0)
  local beams={}
  local base=V(48,9,0)
  for j,col in {"77E4FF","C0FAFF","FFFFFF"} do
   beams[j]=jet(p,base,V(),V(-16,42+j,.5),V(-16,-46-j,0),3.4/j,col,.11*j)
  end
  if tug:GetAttribute("Index")==2 then
   for k,col in {"FF4545","FF9027","FFEB43","65FF92","56D9FF","8667EB"} do
    local h=34-1.64*k
    table.insert(beams,jet(p,V(52-k,0,2),V(k,0,2),V(0,h,0),V(0,-h,0),1.25,col,.22))
   end
  end
  sprays[tug]=function(on,t)
   p.CFrame=tug:GetPivot()*C(-10,9,0)*A(0,.075*sin(t*3),0)*C(-base)
   e.Rate=if on then 26 else 0
   for _,b in beams do b.Enabled=on end
  end
 end
 local function track(obj,list)
  rest[obj]=obj:GetPivot()
  table.insert(list,obj)
 end

 local lifts,lines,vehicles,flags,clouds,windows={},{},{},{},{},{}
 local train=root.Terminals.Shunter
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
  elseif v.Name=="Flag" and v.Parent.Parent~=root.Stories then
   table.insert(flags,{v,v.Parent:GetPivot():ToObjectSpace(v:GetPivot())})
  elseif v.Name=="Window" then windows[v]=v.Color
  elseif v.Parent.Name=="Cloud" then table.insert(clouds,v)
  elseif v.Name=="Lamp" then table.insert(lamps,v)

  elseif v.Name=="Spreader" then track(v,lifts)
  elseif v.Name=="Hoist" then lines[v]={v.Size,v.CFrame}
  elseif v.Name=="Freight" then track(v,vehicles)
  elseif v.Name=="FishingBoat" or v.Name=="Buoy" or v.Name=="Tug" or v.Name=="Float" or v.Name=="Cloud" or v.Name=="Skiff" then
   track(v,drift)
   if v.Name=="Tug" then cannon(v) end
  end
 end
 rest[train]=train:GetPivot()
 local thief=root.Deck.Lunch.Gull
 rest[thief]=thief:GetPivot()
 local lunch=thief.Parent.Sandwich
 rest[lunch]=lunch:GetPivot()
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
  -- Both end poses put even the nearest point beyond the wide results frustum.
  local x=-735
  if phase=="WAITING" then x=246
  elseif phase=="RESET" then x=735-489*smooth(u)
  elseif phase=="BUILDING" then x=246-55*u
  elseif reveal then
   if lastPhase~="OBJECT_REVEAL" then
    approach=if lastPhase=="BUILDING" then ship:GetPivot().X else 191
   end
   x=191-223*smooth(u)-11*u*(1-u)^2+240*u*u*(1-u)
   x+=(approach-191)*(1-smooth(u*1.55))
  elseif phase=="COUNTDOWN" then
   x=-32-240*u-256*u*u-207*smooth((u-.67)/.33)
  end
  local z=-111-22*smooth((math.abs(x)-78)/242)
  ship:PivotTo(C(x,.7+.37*sin(t)*amp,z))
  bow.CFrame=C(x-181,1.7,z)
  smoke.CFrame=C(x+142,133,z)
  stack.Rate=if calm or math.abs(x)>450 then 0 else 6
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
    local boat=m.Name=="Tug" or (m.Name=="Skiff" and math.abs(base.X)<130)
    local meet=if m.Name=="Tug" then 11*wave else 0
    m:PivotTo(base*C(if boat then 5*sin(t*.49+i)+meet else 0,amp*((if boat then .56 else .22)*b+(if base.Z>38 then .12 else .86)*surge),0)*A(.042*b,0,.034*b))
   end
  end
  for _,spray in sprays do spray(passing and progress>.05 and progress<.83 and not calm,t) end
  train:PivotTo(rest[train]*C(91*sin(t*.21),0,0))
  for i,item in flags do
   local m,cf=item[1],item[2]
   m:PivotTo(m.Parent:GetPivot()*cf*A(0,.37*sin(t*4+i),.12*sin(t*3+i)))
  end
  local hop=math.max(0,-sin(t*1.6))*amp
  thief:PivotTo(rest[thief]*C(0,hop*1.4,0)*A(.56*math.max(0,sin(t*1.6)),0,0))
  lunch:PivotTo(rest[lunch]*C(0,hop*1.4,0)*A(0,0,hop*.51))
  act(s,age,t,calm)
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
  for i,m in vehicles do m:PivotTo(rest[m]*C(28*sin(t*.31+2*i),0,0)) end
  post.CFrame=beamBase*A(0,t*.78,0)
  local dusk=phase=="COUNTDOWN" or phase=="DROP" or phase=="RESOLUTION"
  if dusk~=lit then
   lit=dusk beam.Enabled=true
   beam.Transparency=NumberSequence.new(if dusk then .39 else .89,1)
   for _,p in clouds do p.Color=if dusk then rgb(112,172,255) else rgb(251,253,255) end
   for p,c in windows do
    p.Material=if dusk then Enum.Material.Neon else Enum.Material.SmoothPlastic
    p.Color=if dusk then rgb(255,204,120) else c
   end
   for _,p in lamps do p.Material=if dusk then Enum.Material.Neon else Enum.Material.SmoothPlastic end
  end
 end
 return move,function()
  act(nil)
  for v,home in lines do v.Size=home[1] v.CFrame=home[2] end
  for _,p in clouds do p.Color=rgb(245,252,255) end
  for p,c in windows do p.Material=Enum.Material.SmoothPlastic p.Color=c end
  for _,item in flags do item[1]:PivotTo(item[1].Parent:GetPivot()*item[2]) end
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
