local L=game.Lighting
local rgb=Color3.fromRGB
local moon={
 day={ClockTime=16.42,GeographicLatitude=33,Brightness=2.62,ShadowSoftness=.04,
  Ambient=rgb(113,127,166),OutdoorAmbient=rgb(150,151,173),ColorShift_Top=rgb(21,9,2),
  FogStart=3000,FogEnd=5000,ExposureCompensation=-.14,EnvironmentDiffuseScale=.25,EnvironmentSpecularScale=0},
 dusk={ClockTime=16.25,Brightness=1.89,ExposureCompensation=-.22,Ambient=rgb(110,99,105),
  OutdoorAmbient=rgb(135,124,123),effects={bloom=.026,lunar=true,tint=0,contrast=.02}},
}
-- Original textures and generator in art/moon. No runtime image APIs.
local function planet(anchor)
 local gui=Instance.new("BillboardGui")
 gui.Size=UDim2.fromScale(355,355)
 gui.ClipsDescendants=false
 gui.LightInfluence=0
 local label=Instance.new("ImageLabel")
 label.Size=UDim2.fromScale(1,1)
 label.BackgroundTransparency=1
 label.Image="rbxassetid://137529910477633"
 label.Parent=gui
 gui.Parent=anchor
 return gui
end
function moon.start(root)
 local restore={}
 for _,obj in L:GetChildren() do
  if obj:IsA("Atmosphere") then
   restore[obj]=obj.Density
   obj.Density=0
  elseif obj:IsA("SunRaysEffect") then
   restore[obj]=obj.Enabled
   obj.Enabled=false
  end
 end
 -- Use one unlit skybox so sunlight cannot pick out the wall joins.
 local original=L:FindFirstChildOfClass("Sky")
 local sky=original or Instance.new("Sky")
 local previous={CelestialBodiesShown=sky.CelestialBodiesShown}
 sky.CelestialBodiesShown=false
 for _,key in {"SkyboxBk","SkyboxDn","SkyboxFt","SkyboxLf","SkyboxRt","SkyboxUp"} do
  previous[key]=sky[key]
  sky[key]="rbxassetid://122231124900212"
 end
 if not original then sky.Parent=L end
 for _,wall in root.Firmament:GetChildren() do wall.LocalTransparencyModifier=1 end
 local globe=planet(root.Earth)
 local rs=game:GetService("RunService")
 local player=game.Players.LocalPlayer
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local sin,cos,pi=math.sin,math.cos,math.pi
 local ship=root.Rocket
 local life=require(script.Parent.MoonLife)(root)
 local flame=ship.Plume.PointLight
 local saved,lamps,fire={[ship]=ship:GetPivot()},{},{}
 for _,p in root:GetDescendants() do
  if p.Name=="Beacon" then lamps[p]=p.Color end
  if p.Name=="Plume" or p.Name=="Exhaust" then table.insert(fire,p) end
 end
 -- One small, reusable pool for ballistic regolith. No emitters or physics.
 local dust={}
 for i=1,16 do
  local p=Instance.new("Part")
  p.Name="Dust" p.Shape=Enum.PartType.Ball
  p.Size=V(1,1,1)*(if i<=16 then 2+i%3 else .6)
  p.Anchored=true p.Locked=true p.CanCollide=false p.CanQuery=false p.CanTouch=false
  p.CastShadow=false p.Transparency=1 p.Color=rgb(249,211,175)
  p.Parent=root
  dust[i]=p
 end
 local phase,start,span,round="WAITING",0,3,0
 local function update(s)
  round=s.round or 0
  phase,start=s.phase,s.start or 0
  span=math.max(.05,(s.deadline or start+3)-start)
 end
 local latest=require(script.Parent.DropLight).latest
 if latest then update(latest) end
 local lastFrozen=false
 local avg,clock,tickTime=.016,0,0
 local lastBurn,parked=nil,false
 local arms,meteors={},{}
 for _,m in root:GetChildren() do
  if m.Name=="LaunchArm" then arms[m]=m:GetPivot() saved[m]=m:GetPivot() end
  if m.Name=="Meteor" then table.insert(meteors,m) saved[m]=m:GetPivot() end
 end
 -- Latch the dust budget per flight. Keep the engine and the pad light independent of frame time.
 local lowDust,burning=false,false
 local pad=root.LandingWash
 local culled={}
 local lite=game:GetService("UserInputService").TouchEnabled and workspace.CurrentCamera.ViewportSize.Y<500
 if lite then
  for _,p in root:GetDescendants() do
   if p.Name=="Shard" and p.Position.Magnitude>310 and p.Size.Magnitude<15 then
    culled[p]=p.LocalTransparencyModifier
    p.LocalTransparencyModifier=1
   end
  end
 end
 local function step(dt)
  avg+=(dt-avg)*.04
  local reduced=player:GetAttribute("ReducedMotion")
  local quiet=reduced or avg>.036
  local frozen=phase=="COUNTDOWN" or phase=="DROP" or phase=="RESOLUTION"
  if frozen and lastFrozen then return end
  life.step(dt,phase,reduced or false,avg>.036,round,workspace:GetServerTimeNow()-start)
  lastFrozen=frozen
  local u=math.clamp((workspace:GetServerTimeNow()-start)/span,0,1)
  local launch=phase=="OBJECT_REVEAL"
  local landing=phase=="RESULTS"
  local flight=launch or landing
  if flight and not burning then lowDust=avg>.036 end
  burning=flight
  local h=if launch then 91*(1-(1-math.min(1,u*5))^2)+42*u+228*u^12 elseif landing then 350*(1-math.min(1,u/.78))^2 else 0
  local height=if frozen then 361 else h
  if height~=parked then
   local bank=math.clamp((height-15)/83,0,1)
   ship:PivotTo((saved[ship]+V(54*bank*bank*(3-2*bank),height,0))*A(0,0,-.57*bank*(1-bank)))
   for arm,cf in arms do arm:PivotTo(cf*A(0,0,-1.27*math.min(1,height/16))) end
   parked=height
  end
  local burn=flight and height<309 and (launch or u<.79)
  local level=if burn then (if landing then .42 else .04) else 1
  if lastBurn~=level then
   for _,p in fire do p.Transparency=level end
   lastBurn=level
  end
  flame.Enabled=burn and not reduced and height<92
  flame.Brightness=if landing then 3 else 6
  pad.Transparency=if reduced or not burn then 1 else .36+.64*math.min(1,height/146)
  local age=if launch then u*1.68 elseif landing then (u-.68)*3.2 else -1
  for i=1,16 do
   local p=dust[i]
   if not reduced and age>=0 and age<1 and (not lowDust or i%2==0) then
    local a=i*pi/8
    p.Transparency=.12+.88*age^3
    p.Size=V(14,10,13)*(1+age)
    p.Position=saved[ship]*V(cos(a)*(8+age*62),2+(if launch then 318 else 78)*age*(1-age),sin(a)*(8+age*54))
   elseif phase=="BUILDING" and i<=5 and not quiet then
    local f=(clock*.44+i*.2)%1
    p.Size=V(3,3,3)*(1+f)
    p.Transparency=.42+.58*f
    p.Position=saved[ship]*V(-7-10*f,9+8*f,5)
   else p.Transparency=1 end
  end
  for i,m in meteors do
   local t=(clock+3-i*.24)%27
   m.Transparency=if phase=="BUILDING" and not quiet and t<1.45 then .24 else 1
   if m.Transparency<1 then
    local v=V(212-305*t+i*47,490-202*t,-820)
    m.CFrame=CFrame.lookAt(v,v+V(-305,-202,0))
   end
  end
  if frozen and dt>0 then return end
  clock+=dt*(if reduced then .18 else .88)
  tickTime+=dt
  if tickTime>.15 or dt==0 then
   tickTime=0
   for p,color in lamps do p.Color=color:Lerp(rgb(53,60,120),.33+.33*sin(clock*3+p.Position.X)) end
  end
 end
 step(0)
 local conn=rs.RenderStepped:Connect(step)
 local function stop()
  conn:Disconnect()
  for _,p in dust do p:Destroy() end
  if ship.Parent then
   for m,cf in saved do m:PivotTo(cf) end
   for p,v in culled do p.LocalTransparencyModifier=v end
   pad.Transparency=1
   life.stop()
   for p,color in lamps do p.Color=color end
   for _,p in fire do p.Transparency=1 end
   flame.Enabled=false flame.Brightness=1
   for _,m in meteors do m.Transparency=1 end
  end
  if original then
   for key,value in previous do sky[key]=value end
  else sky:Destroy() end
  local walls=root:FindFirstChild("Firmament")
  if walls then
   for _,wall in walls:GetChildren() do wall.LocalTransparencyModifier=0 end
  end
  for obj,value in restore do
   if obj:IsA("Atmosphere") then obj.Density=value else obj.Enabled=value end
  end
  globe:Destroy()
 end
 return {update=update,stop=stop}
end
return moon
