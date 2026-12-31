-- Client-only scenery. Save the authored poses once, including late arrivals.
local run=game:GetService("RunService")
local player=game.Players.LocalPlayer
local C,A,V=CFrame.new,CFrame.Angles,Vector3.new
local sin,cos,pi,clamp=math.sin,math.cos,math.pi,math.clamp
local function ease(x)
 x=clamp(x,0,1)
 return x*x*(3-2*x)
end
local moving={Flag=true,Fan=true,Mist=true,Beacon=true,Plant=true,
 Cable=true,SwingSign=true,Sock=true,Police=true}
local sock=C(147,11.2,-9)
local lastEvent

-- The fuselage points down local +X. Align it to the flight tangent.
local function aircraft(heli)
 local main,tail,lamp=heli.Rotor,heli.TailRotor,heli.Lamp
 local origin=heli:GetPivot()
 local blade,prop,bulb=main:GetPivot(),tail:GetPivot(),lamp:GetPivot()
 local mast=origin:ToObjectSpace(blade)
 local axle=origin:ToObjectSpace(prop)
 local mount=origin:ToObjectSpace(bulb)
 local source=Instance.new("Attachment",lamp.Lens)
 local target=Instance.new("Attachment",heli.PrimaryPart)
 local beams={}
 for i=1,3 do
  local beam=Instance.new("Beam")
  beam.Enabled=false beam.Attachment0=source beam.Attachment1=target
  beam.FaceCamera=true beam.Width0=1.36+i*.36 beam.Width1=1+i*8
  beam.LightEmission=.72 beam.LightInfluence=0 beam.Brightness=1.35
  beam.Transparency=NumberSequence.new(1-.58/i,1-.22/i)
  beam.Color=ColorSequence.new(Color3.fromRGB(255,245,177),Color3.fromRGB(255,186,74))
  beam.Parent=source
  table.insert(beams,beam)
 end
 local angle,rot,parked=.3,0,false
 local lower=0
 local entry,heading,yaw,previous
 local function step(phase,u,dt,calm,quiet)
  local show=phase=="OBJECT_REVEAL"
  if quiet or (show and u>=.97) then
   if not parked then
    for _,b in beams do b.Enabled=false end
    heli:PivotTo(C(0,-444,0))
    parked=true
   end
   return
  end
  local screen=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
  local aspect=if screen then screen.X/math.max(screen.Y,1) else 2.16
  local inset=clamp((2.16-aspect)*42,-20,36)
  local pos,bank,dip
  if not show then
   angle+=dt*(if calm then .045 else .43)
   -- Orbit along the left sightline, above the menu and outside the crane row.
   local depth=84+8*cos(angle)
   yaw=math.atan2(-8*sin(angle),11.36*sin(angle)+6*cos(angle))
   lower=clamp(lower+dt*(if phase=="BUILDING" then .8 else -1),0,1)
   pos=V(-1.42*depth+6*sin(angle)+inset,18+.8*depth+2*sin(angle)-16*ease(lower),55-depth)
   bank=if calm then -.025 else -.15
   dip=if calm then 0 else -.054*cos(angle)^2
   if phase=="RESULTS" and not calm then pos+=V(0,165*(1-ease(u*2.6)),0) end
  else
   if previous~=phase then
    entry=heli:GetPivot().Position
    heading=yaw or 0
    if parked or not previous then entry=V(-121+inset,86,-30) lower=0 end
   end
   -- A banking turn, then accelerate up and out of shot before the countdown.
   local facing=if cos(heading)>0 then -.14 else pi+.14
   local turn=(facing-heading+pi)%(2*pi)-pi
   yaw=heading+turn*ease(u/.69)
   local climb=math.max(0,(u-.71)/.25)
   local speed=if calm then 1 else 3.2+u*1.8+climb^2*173
   entry+=V(cos(yaw),0,-sin(yaw))*math.min(dt,.07)*speed
   pos=entry+V(0,if calm then 0 else 119*climb^2-2*sin(u*pi)+16*ease(lower)*ease(u/.21),0)
   bank=if calm then 0 else -.15*(1-ease(u/.18))-.31*sin(clamp(u/.69,0,1)*pi)*math.sign(turn)
   dip=if calm then 0 else -.15*sin(u*pi)+.22*climb
  end
  previous=phase parked=false
  local cf=C(pos)*A(0,yaw,0)*A(bank,0,dip)
  heli:PivotTo(cf)
  rot+=dt*(if calm then 2 else 17)
  main:PivotTo(cf*mast*A(0,rot,0))
  tail:PivotTo(cf*axle*A(0,0,-rot*1.81))
  heli.Blur.Transparency=if calm then .97 else .88
  heli.TailLight.Transparency=if calm or rot%20<5 then 0 else .78
  local sweep=show and not calm and u>.025 and u<.74
  if beams[1].Enabled~=sweep then for _,b in beams do b.Enabled=sweep end end
  if sweep then
   local x=74-148*(u-.025)/.715
   local to=V(x,10,math.abs(x)*.19-10)
   lamp:PivotTo(CFrame.lookAt((cf*mount).Position,to))
   target.WorldPosition=to
  else lamp:PivotTo(cf*mount) end
 end
 local function stop()
  source:Destroy() target:Destroy()
  heli:PivotTo(origin)
  main:PivotTo(blade) tail:PivotTo(prop) lamp:PivotTo(bulb)
  heli.Blur.Transparency=1 heli.TailLight.Transparency=0
 end
 return step,stop
end

return function(root,atmosphere)
 local home,lights,windows,steam,stars,birds={},{},{},{},{},{}
 local lift,platform,blimp,hangar,fly,land
 local state,connection,watch,stopped
 local event,started,nextEvent=nil,0,0
 local dusk=-1
 local traffic,poses={},{}
 local function add(p)
  local n=p.Name
  if p:IsA("BasePart") then
   if n=="Car" or n=="Boat" then
    table.insert(traffic,p)
    table.insert(poses,{cf=p.CFrame,range=p:GetAttribute("Range"),speed=p:GetAttribute("Speed")})
   elseif moving[n] then home[p]={cf=p.CFrame,alpha=p.Transparency} end
   if n=="Steam" or n=="Firework" then
    local e=Instance.new("ParticleEmitter")
    e.Texture="rbxasset://textures/particles/smoke_main.dds"
    e.Size=NumberSequence.new(2,8) e.Transparency=NumberSequence.new(.58,1)
    e.Rate=3 e.Lifetime=NumberRange.new(2) e.Speed=NumberRange.new(4)
    e.Acceleration=V(6,1,0)
    if n=="Firework" then
     e.Texture="rbxasset://textures/particles/SquareParticle.png"
     e.Rate=0 e.Size=NumberSequence.new(4,1) e.Transparency=NumberSequence.new(0,1)
     e.Speed=NumberRange.new(37,52) e.SpreadAngle=Vector2.new(180,180)
     e.Drag=1.4 e.LightEmission=1 e.Brightness=3
     e.Acceleration=V(0,-32,0)
     e.Color=ColorSequence.new(Color3.fromRGB(255,224,136),Color3.fromRGB(255,77,129))
     table.insert(stars,e)
    else table.insert(steam,e) end
    e.Parent=p
   elseif p.Material==Enum.Material.Neon and p.Position.Z< -32 and n~="Sun" and n~="Cloud rim"
    and not p:FindFirstAncestor("Chopper") then
    lights[p]=p.Color
    dusk=-1
   end
  elseif p:IsA("SurfaceGui") and p.Parent.Name=="City" then
   windows[p]={brightness=p.Brightness,level=1}
   dusk=-1
  elseif p:IsA("Model") then
   if n=="Lift" then lift=p platform=p:GetPivot()
   elseif n=="Blimp" then blimp=p hangar=p:GetPivot()
   elseif n=="Pigeon" then table.insert(birds,{p,p:GetPivot()}) end
  end
 end
 for _,p in root:GetDescendants() do add(p) end
 watch=root.DescendantAdded:Connect(add)

 local function dim(k)
  k=math.round(k*10)/10
  if k==dusk then return end
  dusk=k
  for p,c in lights do p.Color=c:Lerp(Color3.fromRGB(53,56,94),k*.87) end
  for p,w in windows do p.Brightness=w.brightness*w.level*(1-.88*k) end
  if atmosphere then
   atmosphere.Color=Color3.fromRGB(255,179,165):Lerp(Color3.fromRGB(159,196,255),k)
   atmosphere.Density=.19+.1*k
  end
 end
 local function endEvent()
  if event==1 then
   for _,b in birds do
    local bird,pose=b[1],b[2]
    bird:PivotTo(pose)
    bird.Left.CFrame=pose*C(-1.62,0,0)
    bird.Right.CFrame=pose*C(1.62,0,0)
   end
  elseif event==2 and blimp then blimp:PivotTo(hangar)
  elseif event==3 and lift then lift:PivotTo(platform)
  elseif event==5 then for _,e in stars do e:Clear() end end
  event=nil
 end
 local function surprise(age,slow)
  if age>4.6 then endEvent() return end
  if event==1 then
   for i,b in birds do
    local bird=b[1]
    local t=math.max(0,age-i*.087)
    local cf=C(-80+i*2-33*t,6+i*.25+t*(28+i),15+i-18*t)*A(0,1,0)
    bird:PivotTo(cf)
    local wing=.88*sin(t*14+i)
    bird.Left.CFrame=cf*A(0,0,-wing)*C(-1.61,0,0)
    bird.Right.CFrame=cf*A(0,0,wing)*C(1.61,0,0)
   end
  elseif event==2 and blimp then
   blimp:PivotTo(C(-457+age*187,122+7*sin(age),-173))
  elseif event==3 and lift then
   lift:PivotTo(platform-V(0,(lift:GetAttribute("Lower") or 10)*sin(age*pi/4.6)^2,0))
  elseif event==5 then
   for i,e in stars do
    local cue=age-(i-1)*.81
    if cue>=0 and not e.Enabled then
     e.Enabled=true
     e:Emit(if slow then 18 else 54)
    end
   end
  end
 end
 local frames={}
 local function update(s)
  if stopped then return end
  if not state or state.phase~=s.phase or state.round~=s.round then
   endEvent()
   nextEvent=(s.start or 0)+math.random(10,12)
   if s.phase=="COUNTDOWN" or s.phase=="DROP" or s.phase=="RESOLUTION" then
    dim(1)
    if fly then fly(s.phase,0,0,false,true) end
   end
  end
  state=s
 end
 local t,elapsed,avg,nextWindow=0,0,1/60,0
 connection=run.Heartbeat:Connect(function(dt)
  local now=workspace:GetServerTimeNow()
  local phase=state and state.phase
  local quiet=phase=="COUNTDOWN" or phase=="DROP" or phase=="RESOLUTION"
  local u=if state and state.start and state.deadline>state.start then clamp((now-state.start)/(state.deadline-state.start),0,1) else 0
  local calm=player:GetAttribute("ReducedMotion")
  avg+=(dt-avg)*.04
  local wide=phase=="OBJECT_REVEAL" or phase=="RESULTS"
  local slow=calm or avg>.028 or quiet or wide
  if not fly then
   local h=root:FindFirstChild("Chopper")
   if h and h.PrimaryPart and h:FindFirstChild("Lamp") and h.Lamp.PrimaryPart and h:FindFirstChild("Rotor")
    and h.Rotor.PrimaryPart and h:FindFirstChild("TailRotor") and h.TailRotor.PrimaryPart
    and h.Lamp:FindFirstChild("Lens") and h:FindFirstChild("Blur") and h:FindFirstChild("TailLight") then
    fly,land=aircraft(h)
   end
  end
  if fly then fly(phase,u,dt,calm,quiet) end
  elapsed+=dt
  if elapsed<(if slow then .10 else .055) then return end
  t+=elapsed*(if calm then .18 else 1)
  elapsed=0
  dim(if quiet then 1 elseif phase=="OBJECT_REVEAL" then ease((u-.64)/.32)
   elseif phase=="RESULTS" then 1-ease(u*4) else 0)
  if calm and event then endEvent() end
  if phase=="BUILDING" and not calm and now>=nextEvent then
   event=if lastEvent then (lastEvent+math.random(1,4)-1)%5+1 else math.random(1,5)
   lastEvent=event started=now nextEvent=now+math.random(10,20)
   if event==5 then for _,e in stars do e.Enabled=false end end
  end
  if event then surprise(now-started,slow) end
  if t>nextWindow and dusk==0 then
   nextWindow=t+1.17
   for p,w in windows do
    if math.random()<.13 then
     w.level=if w.level==1 then .54 else 1
     p.Brightness=w.level*w.brightness
    end
   end
  end
  for _,e in steam do e.Rate=if slow then 1 else 3 end
  -- Streets are below the crowd sightline. Resume from the clock after the cut.
  if not wide then
   for i,v in poses do
    local x=(v.cf.X+t*v.speed+v.range)%(2*v.range)-v.range
    frames[i]=v.cf+V(x-v.cf.X,0,0)
   end
   workspace:BulkMoveTo(traffic,frames,Enum.BulkMoveMode.FireCFrameChanged)
  end
  for p,data in home do
   local n,cf=p.Name,data.cf
   if n=="Flag" then
    local w=p.Size.X*.5
    p.CFrame=cf*C(-w,0,0)*A(0,sin(t*3+cf.X)*.23,0)*C(w,0,0)
   elseif n=="Sock" then p.CFrame=sock*A(0,.29*sin(t*2),.08*sin(t*4))*sock:ToObjectSpace(cf)
   elseif n=="Fan" then p.CFrame=cf*A(0,t*3,0)
   elseif n=="Mist" then p.CFrame=cf*C(29*sin(t*.13),0,0)
   elseif n=="Plant" then p.CFrame=cf*A(0,0,.075*sin(t*2.1+cf.X))
   elseif n=="Cable" then p.CFrame=cf+V(0,0,.087*sin(t*2.3))
   elseif n=="SwingSign" then p.CFrame=cf*A(.11*sin(t*1.7),0,0)
   elseif n=="Police" then p.Transparency=if event==4 and sin(t*12+cf.Z*1.2)>0 then 0 else 1
   else p.Transparency=if quiet then .78 else .36+.33*sin(t*3+cf.X) end
  end
 end)
 local function stop()
  if stopped then return end
  stopped=true
  connection:Disconnect() watch:Disconnect()
  endEvent()
  if land then land() end
  for i,p in traffic do p.CFrame=poses[i].cf end
  for p,c in lights do p.Color=c end
  for p,w in windows do p.Brightness=w.brightness end
  for p,data in home do p.CFrame=data.cf p.Transparency=data.alpha end
  for _,e in steam do e:Destroy() end
  for _,e in stars do e:Destroy() end
 end
 return {update=update,stop=stop}
end
