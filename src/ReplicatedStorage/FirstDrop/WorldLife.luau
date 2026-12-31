-- Local scenery only. All motion is relative to the authored pose.
local Run=game:GetService("RunService")
local player=game.Players.LocalPlayer
local C,A= CFrame.new,CFrame.Angles
local sin,cos=math.sin,math.cos
return function(root)
 local yard=root.Parent.Parent
 local home,hidden,steam={},{},{}
 local streamed
 local function hide(p)
  hidden[p]=hidden[p] or p.LocalTransparencyModifier
  p.LocalTransparencyModifier=1
 end
 if root.Name=="Rooftop" then
  hide(yard.Harbor)
  streamed=workspace.ChildAdded:Connect(function(p)
   if p.Name=="Baseplate" and p:IsA("BasePart") then hide(p) end
  end)
  if workspace:FindFirstChild("Baseplate") then hide(workspace.Baseplate) end
  for _,p in root.Parent.Harbour:GetDescendants() do if p:IsA("BasePart") then hide(p) end end
 end
 local heli=root:FindFirstChild("Chopper")
 local origin=heli and heli:GetPivot()
 local source,target,beam
 if heli then
  source=Instance.new("Attachment",heli.Lamp)
  target=Instance.new("Attachment",root:FindFirstChildWhichIsA("BasePart"))
  beam=Instance.new("Beam",source)
  beam.Enabled=false beam.Attachment0=source beam.Attachment1=target
  beam.FaceCamera=true beam.Width0=2 beam.Width1=22 beam.LightEmission=1
  beam.Transparency=NumberSequence.new(.28,.95)
  beam.Color=ColorSequence.new(Color3.fromRGB(255,232,162))
 end
 for _,p in root:GetDescendants() do
  local n=p.Name
  if n=="Steam" then
   local e=Instance.new("ParticleEmitter",p)
   e.Texture="rbxasset://textures/particles/smoke_main.dds"
   e.Size=NumberSequence.new(2,8) e.Transparency=NumberSequence.new(.58,1)
   e.Rate=4 e.Lifetime=NumberRange.new(2) e.Speed=NumberRange.new(4)
   e.Acceleration=Vector3.new(6,1,0)
   table.insert(steam,e)
  elseif n=="Flag" or n=="Car" or n=="Fan" or n=="Mist" or n=="Beacon" then
   home[p]=p.CFrame
  end
 end
 local state,connection,watch
 local function stop()
  if not connection.Connected then return end
  connection:Disconnect() watch:Disconnect()
  if streamed then streamed:Disconnect() end
  for p,v in hidden do p.LocalTransparencyModifier=v end
  for p,cf in home do
   p.CFrame=cf
   if p.Name=="Beacon" then p.Transparency=0 end
  end
  for _,e in steam do e:Destroy() end
  if heli then
   source:Destroy() target:Destroy()
   heli:PivotTo(origin) heli.Rotor.CFrame=origin*C(0,7,0)
  end
 end
 local elapsed,t,avg,event,nextEvent=0,0,1/60,-10,12
 connection=Run.Heartbeat:Connect(function(dt)
  elapsed+=dt avg+=(dt-avg)*.04
  local calm=player:GetAttribute("ReducedMotion")
  local slow=calm or avg>.035
  if elapsed<(if slow then .095 else .042) then return end
  t+=elapsed*(if calm then .18 else 1)
  elapsed=0
  local phase=state and state.phase
  if phase=="BUILDING" and t>=nextEvent then event=t nextEvent=t+math.random(11,18) end
  local gust=if phase=="BUILDING" and t-event<3 then sin((t-event)*1.047) else 0
  for _,e in steam do e.Rate=if slow then 1 else 4+gust*12 end
  for p,cf in home do
   local n=p.Name
   if n=="Car" then p.CFrame=C((cf.X+t*p:GetAttribute("Speed")+700)%1400-700,cf.Y,cf.Z)
   elseif n=="Flag" then p.CFrame=cf*C(-4,0,0)*A(0,sin(t*3+cf.X)*(.21+.32*gust),0)*C(4,0,0)
   elseif n=="Fan" then p.CFrame=cf*A(0,t*3,0)
   elseif n=="Mist" then p.CFrame=cf*C(21*sin(t*.17),0,0)
   else p.Transparency=.34+.33*sin(t*3+cf.X) end
  end
  if not heli then return end
  local u=if phase=="OBJECT_REVEAL" and not calm then math.clamp((workspace:GetServerTimeNow()-state.start)/3,0,1) else 0
  local bank=sin(u*math.pi)
  heli:PivotTo(C(116*sin(t*.21),84+4*sin(t)-bank*12,-98+26*cos(t*.21)+26*bank)*A(.06,1.57-cos(t*.21)*1.3-bank*.7,.13*bank))
  heli.Rotor.CFrame=heli:GetPivot()*C(0,7,0)*A(0,t*15,0)
  beam.Enabled=bank>.05
  if beam.Enabled then target.WorldPosition=Vector3.new(152*u-76,10,-6) end
 end)
 watch=root.AncestryChanged:Connect(function()
  if not root:IsDescendantOf(workspace) then stop() end
 end)
 return {update=function(s) state=s end,stop=stop}
end
