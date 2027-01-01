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
 -- Ease through the central crane gap before the dive, without raising the eye.
 if t>0 then t=t+.052*sin(2*pi*t/1.66)*math.max(0,1-t/2.7)*2.4 end
 local dive=smooth((t-1.18)/1.52)
 local beat=sin(clamp((t-1.03)/1.2)*pi)
 local head=C(-109+110*t,65+3*sin(t*2)-137*dive,-108-10*t-103*dive-8*math.min(t,0)^2)
  *A(0,.09+.29*dive,.08*cos(t*2)-.305*sin(dive*pi))
 w.Head:PivotTo(head)
 for _,m in w.Head:GetChildren() do
  if m.Name=="Cheek" then
   local blink=smooth(1.35-math.abs(t+1.06)*8)
   local cf=m:GetPivot()*C(20*m:GetAttribute("Side"),1,41.8)*A(0,.21*m:GetAttribute("Side"),0)
   local eye=m.Eye
   cf*=A(0,-.66*m:GetAttribute("Side")*(1-smooth((t+.55)/.57)),0)
   eye:PivotTo(cf)
   eye.Look:PivotTo(cf*C(1.7*cos(t*2.1),-1.25*sin(t*2),2.82))
   eye.Lid.Size=V(19,math.max(.05,20*blink),3)
   eye.Lid.CFrame=cf*C(0,10-10*blink,8)
   eye.Lash.CFrame=cf*C(0,10-11*blink,9.6)
   eye.Lid.Transparency=if blink>0 then 0 else 1
   eye.Lash.Transparency=eye.Lid.Transparency
  end
 end
 local prev=head
 for i=1,6 do
  local m=w["Spine"..i]
  local theta=amp*(.082*sin(t*3.1-i*.65)-beat*.022)
  local pose=prev*A(0,-.043*cos(t*2-i*.43)-.005*dive,theta+(if i<=2 then -.082 else .045))*C(if i==1 then -53 else -22,0,0)
  m:PivotTo(pose)
  for _,v in m:GetChildren() do
   if v.Name=="Flipper" or v.Name=="Fluke" then
    local sign=v:GetAttribute("Side")
    if i==1 then v:PivotTo(pose*C(21,-12,sign*28)*A(sign*.26*sin(t*2)*amp,0,-.1))
    else v:PivotTo(pose*C(-10,0,0)*A(sign*.79*beat,.48*beat,-.58*beat)) end
   end
  end
  prev=pose
 end
 return head
end
-- Only a pose provider. The test shot ends on exactly the reveal pose.
Sea.cams={{name="Whale",frame=function(root,elapsed)
 root:SetAttribute("WhaleRide",workspace:GetServerTimeNow())
 local h=swim(root.Whale,math.clamp(elapsed-2,-2,0),false)
 local p=h:PointToWorldSpace(V(-73,7,100))
 return CFrame.lookAt(p,p+V(1,-.21,-.04-elapsed*.064))
end}}
-- One seeded programme per server. A Studio preview uses the same poses as the live show.
local function stories(root,mist,home)
 local seed=131
 for i=1,#game.JobId do seed=(seed*31+game.JobId:byte(i))%2147483647 end
 local cast=root.Stories
 local mom,diver,oct=root.Turtle,root.Diver,root.Octopus
 local chest,puff,ray=cast.Chest,cast.Puffer,cast.Manta
 local scale=cast:GetAttribute("StageScale")
 local function C(x,y,z) return CFrame.new(x*scale,y*scale,z*scale) end
 local show,park={},{}
 for _,m in cast:GetChildren() do park[m]=home(m) end
 for _,m in {mom,diver,oct} do park[m]=home(m) end
 local bubbles=mist(chest:FindFirstChildOfClass("Part"))
 bubbles.Speed=NumberRange.new(14,25)
 local flash=mist(diver:FindFirstChildOfClass("Part"))
 flash.Texture="rbxasset://textures/particles/sparkles_main.dds"
 flash.Lifetime=NumberRange.new(.24) flash.Size=NumberSequence.new(13)
 local arms={}
 for _,m in oct:GetChildren() do
  if m.Name=="Arm" then table.insert(arms,{m,oct:GetPivot():ToObjectSpace(m:GetPivot())}) end
 end
 local function hide()
  for m in show do m:PivotTo(park[m]) end
  table.clear(show)
  bubbles.Rate=0 bubbles:Clear() flash:Clear()
 end
 local function move(m,cf) show[m]=true m:PivotTo(cf) end
 local function heist(t,amp,offset)
  local rise=smooth(t/1.25)
  local steal=smooth((t-1.8)/.92)
  local caught=smooth((t-2.8)/.26)
  local dive=smooth((t-3.82)/1.18)
  local look=math.min(t,3.05)
  local pose=offset*C(-157+39*rise-43*dive,-78+83*rise-94*dive,-87+90*rise-101*dive)*A(0,1.49-.48*caught,.19*amp*cos(look*2))
  move(oct,pose)
  local stash=(offset*C(-101,5,12)):Lerp(pose*C(6,-7,17),steal)*A(.12,.52,.2*steal)
  move(chest,stash)
  for i,row in arms do
   local arm,rel=unpack(row)
   local cf=pose*rel
   local reach=if i==1 then smooth((t-.53)/1.25) else 0
   local start=cf.Position
   local dest=stash.Position+V(1,4,0)*scale
   for j=1,13 do
    local a=(if j<=4 then .27 else -.23)*rise+.091*amp*cos(look*1.9-j*.37+i)
    cf=cf*A(a,.033*sin(look+i),0)*C(0,0,2.15)
    local joint=arm[tostring(j)]
    if reach>0 then
     local function at(u)
      return start:Lerp(dest,u)+V(4,-9,7)*scale*sin(pi*u)
     end
     local p,q=at((j-1)/13),at(j/13)
     joint:PivotTo(cf:Lerp(CFrame.lookAt((p+q)/2,p)*A(0,0,pi),reach))
    else joint:PivotTo(cf) end
   end
  end
 end
 local playing,stage,flashed,offset,crowd,started,programme
 local gui=game.Players.LocalPlayer.PlayerGui
 return function(s,age,calm)
  local t=age-3
  local round=s.round or 0
  local choice=if (round+seed)%12==0 then 7 else (round+seed+math.floor((round+seed)/12))%6+1
  if game.RunService:IsStudio() and root:GetAttribute("Preview") then
   choice=root:GetAttribute("Preview")
   t=workspace:GetServerTimeNow()-(root:GetAttribute("PreviewAt") or 0)
  end
  local preview=game.RunService:IsStudio() and root:GetAttribute("Preview")
  local key=if preview then root:GetAttribute("PreviewAt") else s.start
  if programme~=key then programme=key started=nil stage=nil end
  local tip=gui:FindFirstChild("OneMove")
  local card=tip and tip:FindFirstChildOfClass("Frame")
  local pill=tip and tip:FindFirstChildOfClass("TextButton")
  local blocked=tip and tip.Enabled and card and card.Visible
  local small=tip and tip.Enabled and pill and pill.Visible
  if s.phase~="BUILDING" or t<0 or blocked then
   if playing then hide() playing=nil end
   return
  end
  if not started then
   if not preview and (s.deadline or 0)-workspace:GetServerTimeNow()<5 then return end
   started=if preview then 0 else t
  end
  t-=started
  if t>=5 then
   if playing then hide() playing=nil end
   return
  end
  local cam=workspace.CurrentCamera
  local size=cam.ViewportSize
  local hud=gui:FindFirstChild("FirstDrop")
  local wide=not (hud and hud.Build.Visible)
  if not stage or wide~=crowd then
   crowd=wide
   local x=if wide then .061 elseif small then .211 else .115
   local rayToReef=cam:ViewportPointToRay(size.X*x,size.Y*(if wide then .445 else .475))
   local focus=rayToReef.Origin+rayToReef.Direction*((if wide then 176 elseif small then 155 else 99)*scale*.75/math.tan(math.rad(cam.FieldOfView*.5)))
   stage=CFrame.lookAt(focus,V(cam.CFrame.X,focus.Y,cam.CFrame.Z))*A(0,pi,0)
   offset=stage*C(0,-9,if wide or small then -49 else -24)*A(0,-1.49,0)*C(118,-5,-3)
  end
  -- The actor stays in world space. Suppress it when the player pans into the HUD or a bay.
  local screen,visible=cam:WorldToViewportPoint(stage.Position)
  local u,v=screen.X/size.X,screen.Y/size.Y
  if not visible or u>(if wide then .112 else .225) or v<.31 or v>.565
   or (small and screen.X-48<pill.AbsolutePosition.X+pill.AbsoluteSize.X) then
   if playing then hide() playing=nil end
   return
  end
  if choice~=playing then
   hide() playing=choice flashed=false
  end
  local amp=if calm then .22 else 1
  local wave=amp*sin(t*4)
  local enter=1-smooth(t/1.12)
  local leave=smooth((t-3.85)/1.15)
  local base=stage*C(-75*(enter+leave),-4*(enter+leave),0)
  if choice==1 then
   move(mom,base*C(amp*(t-2.5)*4,1.6*wave,0)*A(.11,-.59,.17*wave))
   mom.Baby:PivotTo(mom:GetPivot()*C(0,5.46+amp*4*sin(pi*clamp((t-1.8)/.88)),0)*A(0,-.18-.6*smooth(t-2),0))
  elseif choice==2 then
   local open=smooth((t-1.3)*2.7)-smooth((t-3.32)*2.41)
   move(chest,base*C(0,-2,0)*A(0,-.34,.05*wave))
   chest.Lid:PivotTo(chest:GetPivot()*C(0,2,-4)*A(1.51*open,0,0))
   bubbles.Rate=if open>.6 then (if calm then 9 else 57) else 0
   move(cast.Follower1,base*C(5+11*smooth((t-1.62)*1.32),6+wave+8*open,0)*A(0,pi*(1-smooth((t-1.44)*4)),0))
  elseif choice==3 then
   move(cast.Hermit,base*C(5*amp*sin(t*1.77),-3+math.abs(wave),0)*A(0,.32*cos(t*2),.26*wave+.49*amp*sin(pi*clamp(t-2))))
  elseif choice==4 then
   local inflate=smooth((t-1.99)*3)-smooth((t-3.19)*1.78)
   move(diver,base*C(-6-4*inflate,0,0)*A(0,.85,.12*wave+.45*amp*inflate))
   if t>=2 and not flashed then flashed=true if not calm then flash:Emit(2) end end
   puff:ScaleTo(scale*(.78+1.21*inflate))
   move(puff,base*C(5+inflate,2+wave,1)*A(.09,-.45,.16*wave))
  elseif choice==5 then
   for i=1,5 do
    local m=cast["Lamp"..i]
    local lit=t>.55+i*.48 and t<3.9+.12*i
    move(m,base*C((i-3)*5,3*cos(i+t)+wave+(if lit then 2 else 0),-i%2))
    m.Shade.Color=if lit then Color3.fromHSV(i*.16,.71,1) else rgb(126,77,174)
    m.Shade.Material=if lit then Enum.Material.Neon else Enum.Material.SmoothPlastic
   end
  elseif choice==6 then
   local function loop(u)
    local a=2*pi*smooth((u-.76)/2.65)*amp
    return base*C(8*sin(a),-6*cos(a),0)*A(0,-.6,a)
   end
   move(ray,loop(t))
   for _,wing in ray:GetChildren() do
    if wing.Name=="Wing" then
     local side=wing:GetAttribute("Side")
     wing:PivotTo(ray:GetPivot()*C(0,0,3*side)*A(side*.48*wave,0,0))
    end
   end
   for i=1,5 do move(cast["Follower"..i],loop(t-i*.22)*C(-i*1.88,i%2,1)) end
  else heist(t,amp,offset) end
 end
end
local function animate(root,fx,emitters)
 local impact=require(script.Parent.Impact)
 local call=Instance.new("Sound")
 call.Name="WhaleCall" call.SoundId="rbxassetid://9126210261" -- Pro Sound Effects, Whale Vocal Underwater (Roblox)
 call.PlaybackSpeed=.76 call.Volume=0 call.Parent=fx
 local w=root.Whale
 local pods,plants,drifters,paddles,springs={},{},{},{},{}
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
 local story=stories(root,mist,home)
 local crown=root.City.Pearl.Crown
 local hinge=home(crown)
 local glints={}
 for _,p in w:GetDescendants() do
  if p.Name=="Glint" then table.insert(glints,{p,p.Position.X}) p.Material=Enum.Material.Neon end
 end
 local light=root.Sunlight.Stone
 local a,b=Instance.new("Attachment",fx),Instance.new("Attachment",fx)
 a.Parent=light b.Parent=light
 a.Position=V(-52,-40,-243) b.Position=V(-52,-283,-243)
 local glow=Instance.new("Beam",fx)
 glow.Attachment0=a glow.Attachment1=b glow.Width0=550 glow.Width1=400
 glow.FaceCamera=true glow.Texture="rbxassetid://120190224188296"
 glow.TextureMode=Enum.TextureMode.Stretch glow.TextureSpeed=0
 glow.Color=ColorSequence.new(rgb(66,236,255)) glow.LightEmission=1
 glow.Enabled=false
 local tail=mist(w.Spine6:FindFirstChildOfClass("Part"))
 tail.Size=NumberSequence.new(3.8) tail.Speed=NumberRange.new(22,44) tail.SpreadAngle=Vector2.new(68,68)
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
  elseif m.Name=="Jelly" or m.Name=="Sub" then
   table.insert(drifters,m) home(m)
  elseif m.Name=="Paddle" then
   table.insert(paddles,{m,root.Turtle:GetPivot():ToObjectSpace(m:GetPivot())})

  elseif m.Name=="Vent" then table.insert(springs,mist(m:FindFirstChildOfClass("Part"))) end
 end
 local haze=Instance.new("Attachment",light)
 haze.Position=V(0,-246,-72)
 local dust=mist(haze)
 dust.SpreadAngle=Vector2.new(120,120)
 dust.Texture="rbxassetid://128583031024175"
 dust.Size=NumberSequence.new(.65) dust.Speed=NumberRange.new(1.8,6)
 dust.Lifetime=NumberRange.new(4,7)
 local glitter={}
 for i=-2,2 do
  local point=Instance.new("Attachment",light)
  point.Position=V(i*32,-194,-30)
  local e=mist(point)
  e.Color=gaze.Color e.Texture=gaze.Texture e.Size=NumberSequence.new(2.3)
  e.EmissionDirection=Enum.NormalId.Bottom e.Speed=NumberRange.new(11,17)
  table.insert(glitter,e)
 end
 local active,played,burst=false,nil,false
 local drift=0
 local leaves,poses={},{}
 local slow=0
 local function tickScene(s,t,calm,dt)
  local phase=s.phase
  if slow<45 then
   slow=if dt>.035 then slow+1 else math.max(0,slow-1)
   if slow==45 then
    for i=#pods,3,-3 do
     for _,pair in pods[i][2] do home(pair[1]) pair[1]:PivotTo(C(0,-610,0)) end
     table.remove(pods,i)
    end
   end
  end
  local quiet=phase=="COUNTDOWN" or phase=="DROP" or phase=="RESOLUTION"
  if not quiet then drift+=dt*(if calm then .24 else 1) end
  local age=workspace:GetServerTimeNow()-(s.start or 0)
  crown:PivotTo(hinge*A(.25+.24*cos(.91*drift),0,0))
  story(s,age,calm)
  local reveal=phase=="OBJECT_REVEAL" and age>=0 and age<2.7
  glow.Enabled=reveal
  if reveal then
   glow.Transparency=NumberSequence.new(.26+.74*smooth((age-1.86)/.76))
   for _,g in glints do g[1].Transparency=.32+.31*sin(g[2]*.16+age*5) end
   if played~=s.round then
    played=s.round burst=false
    call.TimePosition=age*.76 call:Play()
   end
   active=true
   swim(w,age,calm)
   call.Volume=.69*impact.volume*clamp((2.65-age)*2)
   if age>=1.8 and not burst then tail:Emit(if calm then 8 else 42) burst=true end
  elseif active or (root:GetAttribute("WhaleRide") and workspace:GetServerTimeNow()-root:GetAttribute("WhaleRide")>.12) then
   root:SetAttribute("WhaleRide",nil)
   active=false call:Stop()
   swim(w,0,true)
   for _,v in w:GetChildren() do v:PivotTo(v:GetPivot()+V(0,-650,0)) end
  end
  dust.Rate=if quiet then 0 else 22
  if quiet and dust.Enabled then for _,e in emitters do e:Clear() end end
  dust.Enabled=not quiet
  for _,spark in glitter do spark.Rate=if phase=="RESULTS" then (if calm then 2 else 9) else 0 end
  gaze.Rate=if phase=="RESULTS" then 17 else 0
  for _,e in springs do e.Rate=if quiet then 0 elseif calm then 1 else 4 end
  if quiet then return end
  local swell=if reveal and not calm then .24*sin(clamp((age-1.72)*1.2)*pi) else 0
  local index=0
  for _,plant in plants do
   local cf,parts=unpack(plant)
   local last,bend
   for _,row in parts do
    local p,rel,k=unpack(row)
    if last~=k then
     bend=cf*A(0,0,-swell+.13*sin(1.58*t+cf.X*.21-k*.25))
     last=k
    end
    index+=1 leaves[index]=p poses[index]=bend*rel
   end
  end
  workspace:BulkMoveTo(leaves,poses,Enum.BulkMoveMode.FireCFrameChanged)
  for i,m in drifters do
   local standOff=if m.Name=="Sub" then (if phase=="RESULTS" then 70*smooth(age*.85) elseif phase=="BUILDING" then 70*(1-smooth(age*.8)) else 0) else 0
   m:PivotTo(saved[m]*C(standOff+2*sin(t*.58+i),1.52*sin(t*.94+i),0)*A(.05*sin(t+i),.14*cos(.53*t+i),.07*sin(t+i)))
  end
  for i,row in paddles do
   local m,cf=unpack(row)
   m:PivotTo(root.Turtle:GetPivot()*cf*A(.5*sin(t*3.5+i)*math.sign(cf.Z),.24*sin(t*3+i),0))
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
  for _,p in glitter do p.Parent:Destroy() end
  a:Destroy() b:Destroy() haze:Destroy() root:SetAttribute("WhaleRide",nil)
  for _,v in w:GetChildren() do v:PivotTo(C(0,-580,-220)*C(v:GetAttribute("Rest"))) end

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
  if not root:IsDescendantOf(workspace) then return end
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
