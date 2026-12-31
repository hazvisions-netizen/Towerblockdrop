local L=game.Lighting
local rgb=Color3.fromRGB
local moon={
 day={ClockTime=16.42,GeographicLatitude=-9,Brightness=3.35,ShadowSoftness=.04,
  Ambient=rgb(125,139,193),OutdoorAmbient=rgb(153,165,211),ColorShift_Top=rgb(6,8,17),
  FogStart=3000,FogEnd=5000,ExposureCompensation=.02,EnvironmentDiffuseScale=.25},
 dusk={ClockTime=16.7,Brightness=2.13,ExposureCompensation=-.09,Ambient=rgb(88,107,158),
  OutdoorAmbient=rgb(111,129,187),effects={bloom=.1,flash=false,tint=.34,contrast=.02}},
}
local function stars(parent,index)
 local gui=Instance.new("SurfaceGui")
 gui.Face=Enum.NormalId.Front
 gui.LightInfluence=0
 gui.SizingMode=Enum.SurfaceGuiSizingMode.FixedSize
 gui.CanvasSize=Vector2.new(2048,2048)
 local rng=Random.new(index*129)
 for i=1,166 do
  local x=rng:NextNumber()
  local band=i>91
  local y=if band then .14+.32*x+rng:NextNumber(-.05,.05) else rng:NextNumber(0,.55)
  local size=if band then 4 else rng:NextInteger(3,7)
  local dot=Instance.new("Frame")
  dot.BorderSizePixel=0
  dot.BackgroundColor3=if i%3==0 then rgb(143,181,255) else rgb(243,246,255)
  dot.BackgroundTransparency=if band then .33 else rng:NextNumber(.05,.55)
  dot.Position=UDim2.fromScale(x,y)
  dot.Size=UDim2.fromOffset(size,size)
  if i%12==0 then
   dot.Rotation=45
   dot.Size=UDim2.fromOffset(7,7)
  end
  dot.Parent=gui
 end
 gui.Parent=parent
 return gui
end
-- Draw on a billboard to keep the planet round at the edge of the wide phone lens.
local function planet(anchor)
 local gui=Instance.new("BillboardGui")
 gui.Size=UDim2.fromScale(385,385)
 gui.LightInfluence=0
 gui.ClipsDescendants=false
 local function oval(color,x,y,w,h,alpha)
  local f=Instance.new("Frame")
  f.AnchorPoint=Vector2.new(.5,.5)
  f.BackgroundColor3=Color3.fromHex(color)
  f.BackgroundTransparency=alpha or 0
  f.Size=UDim2.fromScale(w,h)
  f.Position=UDim2.fromScale(x,y)
  f.BorderSizePixel=0
  Instance.new("UICorner",f).CornerRadius=UDim.new(1,0)
  f.Parent=gui
  return f
 end
 for i=8,1,-1 do oval("1089FF",.5,.5,.79+i*.026,.79+i*.026,.94-i^(-1)*.28) end
 oval("97F4FF",.5,.5,.795,.795)
 local ocean=oval("FFFFFF",.5,.503,.772,.772)
 local gradient=Instance.new("UIGradient",ocean)
 gradient.Rotation=127
 gradient.Color=ColorSequence.new({
  ColorSequenceKeypoint.new(0,rgb(147,251,255)),ColorSequenceKeypoint.new(.42,rgb(21,143,255)),
  ColorSequenceKeypoint.new(.72,rgb(23,68,201)),ColorSequenceKeypoint.new(1,rgb(14,18,84))})
 local shapes={}
 local function patch(lon,lat,w,h,color)
  table.insert(shapes,{oval(color,0,0,w,h),math.rad(lon),math.rad(lat),w,h})
 end
 for i,t in {{-34,41,26,13},{-32,29,24,17},{-15,34,15,14},{-22,17,11,15},{-15,8,9,8},{-5,1,16,12},{2,-8,17,15},{-4,-21,12,16},{-8,-35,7,15},{-8,-48,5,12},{34,33,19,11},{49,44,26,13},{48,8,21,20},{51,-10,11,19},{83,22,24,13},{110,-28,18,13},{152,32,26,23},{-155,2,18,24},{-105,42,21,17}} do
  patch(t[1],t[2],t[3]*.01,t[4]*.01,({"27C991","78EB95","4BDFA0"})[i%3+1])
 end
 for i=1,37 do patch(i*137,58*math.sin(i*12.19),.12+i%4*.021,.023+i%3*.012,"E4FBFF") end
 oval("F5FFFF",.5,.154,.244,.047)
 oval("BDCFFF",.5,.846,.236,.045)
 gui.Parent=anchor
 return gui,function(t)
  for _,v in shapes do
   local a=v[2]+t
   local depth=math.cos(a)
   local f=v[1]
   f.Visible=depth>.14
   if f.Visible then
    local x,y=math.sin(a)*math.cos(v[3]),math.sin(v[3])
    f.Position=UDim2.fromScale(.5+.343*x,.5-.343*y)
    f.Size=UDim2.fromScale(v[4]*depth,v[5]*math.cos(v[3]))
    f.Rotation=-13+14*x*y
    f.BackgroundTransparency=math.clamp(.13-.25*x-.22*y,0,.63)
   end
  end
 end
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
 local sky={}
 for i,wall in root.Firmament:GetChildren() do
  if wall.Position.Y>=0 then table.insert(sky,stars(wall,i)) end
 end
 local globe,turn=planet(root.Earth)
 local rs=game:GetService("RunService")
 local player=game.Players.LocalPlayer
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local sin,cos,pi=math.sin,math.cos,math.pi
 local ship,dish,drift,cord=root.Rocket,root.Dish,root.Drifter,root.Lifeline
 local flame=ship.Plume.PointLight
 local saved,lamps,fire,tracks={},{},{},{}
 for _,m in {ship,dish,root.Jumper,drift,root.Hauler,root.Buggy,cord} do saved[m]=m:GetPivot() end
 local length=cord.Size
 for _,p in root:GetDescendants() do
  if p.Name=="Beacon" then lamps[p]=p.Color end
  if p.Name=="Plume" or p.Name=="Exhaust" then table.insert(fire,p) end
 end
 -- One small, reusable pool for ballistic regolith. No emitters or physics.
 local dust={}
 for i=1,24 do
  local p=Instance.new("Part")
  p.Name="Dust" p.Shape=Enum.PartType.Ball
  p.Size=V(1,1,1)*(if i<=16 then 2+i%3 else .6)
  p.Anchored=true p.Locked=true p.CanCollide=false p.CanQuery=false p.CanTouch=false
  p.CastShadow=false p.Transparency=1 p.Color=rgb(227,219,255)
  p.Parent=root
  dust[i]=p
 end
 local function track(m,cx,y,cz,x,z,speed)
  local wheels={}
  for _,p in m:GetChildren() do
   if p.Name=="Wheel" then
    wheels[p]=m:GetPivot():ToObjectSpace(p:GetPivot())
   end
  end
  local offset=16+4*#tracks
  table.insert(tracks,function(t,quiet)
   if not t then
    for wheel,base in wheels do wheel:PivotTo(saved[m]*base) end
    return
   end
   local a=t*speed
   local pos=V(cx+x*sin(a),y,cz+z*cos(a))
   local v=V(x*cos(a),0,-z*sin(a))
   local cf=CFrame.lookAt(pos,pos-v)
   m:PivotTo(cf)
   for wheel,base in wheels do wheel:PivotTo(cf*base*A(t*speed*(x+z)/4,0,0)) end
   for i=1,4 do
    local p=dust[offset+i]
    local u=(t*1.7+i*.25)%1
    p.Transparency=if quiet then 1 else .09+u^3*.91
    p.Position=cf*V((if i%2==0 then 5 else -5),.3+9*u*(1-u),-6-8*u)
   end
  end)
 end
 track(root.Buggy,-129,-12.79,-10,36,36,.36)
 track(root.Hauler,0,-149.26,-202,139,107,.14)
 local phase,start,span="WAITING",0,3
 local function update(s)
  phase,start=s.phase,s.start or 0
  span=math.max(.05,(s.deadline or start+3)-start)
 end
 local latest=require(script.Parent.DropLight).latest
 if latest then update(latest) end
 local lastFrozen=false
 local avg,clock,tickTime=.016,0,0
 local function step(dt)
  avg+=(dt-avg)*.04
  local reduced=player:GetAttribute("ReducedMotion")
  local quiet=reduced or avg>.036
  local frozen=phase=="COUNTDOWN" or phase=="DROP" or phase=="RESOLUTION"
  if frozen and lastFrozen then return end
  lastFrozen=frozen
  local u=math.clamp((workspace:GetServerTimeNow()-start)/span,0,1)
  local launch=phase=="OBJECT_REVEAL"
  local burn=launch and not quiet and u<.93
  local height=if frozen or phase=="RESULTS" then 340 elseif launch then 340*(u*.73+u*u*.27) else 0
  local cf=saved[ship]+V(0,height,0)
  if ship:GetPivot().Y~=cf.Y then ship:PivotTo(cf) end
  flame.Enabled=burn
  flame.Brightness=if burn then 4.5*(1-u) else 0
  for _,p in fire do p.Transparency=if burn then .05 elseif launch and not reduced then .55 else 1 end
  for i=1,16 do
   local p=dust[i]
   local age=u*2.4
   p.Transparency=if burn and age<1 then .06+.94*age^3 else 1
   if p.Transparency<1 then
    local a=i*pi/8
    p.Position=saved[ship]*V(cos(a)*(6+age*21),.8+(23+i%4*5)*age*(1-age),sin(a)*(6+age*21))
   end
  end
  if frozen and dt>0 then return end
  clock+=dt*(if reduced then .18 else .88)
  tickTime+=dt
  tracks[1](clock,quiet)
  -- The floor of the crater is hidden by the near rim from the rail.
  if not launch and phase~="RESULTS" then tracks[2](clock,quiet) end
  local jump=(clock*.31)%1
  root.Jumper:PivotTo(saved[root.Jumper]*C(0,38*jump*(1-jump),0)*A(.13*sin(jump*pi*2),0,0))
  local float=saved[drift]*C(0,1.42*sin(clock),0)*A(0,.26*sin(clock*.8),.14*cos(clock))
  drift:PivotTo(float)
  local a,b=V(81,5,1),float*V(0,3,-1.6)
  cord.Size=V(.19,.19,(a-b).Magnitude)
  cord.CFrame=CFrame.lookAt((a+b)/2,b)
  dish:PivotTo(C(saved[dish].Position)*A(0,.85*sin(clock*.39),0)*saved[dish].Rotation)
  if tickTime>.15 or dt==0 then
   tickTime=0
   turn(clock*.028)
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
   for _,move in tracks do move(nil,true) end
   cord.Size=length
   for p,color in lamps do p.Color=color end
   for _,p in fire do p.Transparency=1 end
   flame.Enabled=false flame.Brightness=1
  end
  for _,gui in sky do gui:Destroy() end
  for obj,value in restore do
   if obj:IsA("Atmosphere") then obj.Density=value else obj.Enabled=value end
  end
  globe:Destroy()
 end
 return {update=update,stop=stop}
end
return moon
