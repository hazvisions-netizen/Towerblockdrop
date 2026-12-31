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
 -- Batch stars into sparse, static rows. Never update them on the render step.
 for i=1,32 do
  local row=Instance.new("TextLabel")
  row.Font=Enum.Font.Code
  row.TextSize=if i%3==0 then 24 else 16
  row.TextColor3=if i%3==0 then rgb(223,241,255) else rgb(142,178,255)
  row.TextTransparency=if i%3==0 then .06 else .21
  row.BackgroundTransparency=1
  row.Size=UDim2.new(1,0,0,32)
  row.Position=UDim2.fromOffset(0,i*32+rng:NextInteger(-12,12))
  local cells={}
  local n=math.floor(3090/row.TextSize)
  for j=1,n do
   local band=math.abs(i/32-.18-.8*j/n)<.071
   cells[j]=if rng:NextNumber()<(if band then .23 else .023) then (if rng:NextNumber()<.23 then "✦" else "•") else " "
  end
  row.Text=table.concat(cells)
  row.Parent=gui
 end
 gui.Parent=parent
 return gui
end
-- Draw on a billboard to keep the planet round at the edge of the wide phone lens.
local function planet(anchor)
 local gui=Instance.new("BillboardGui")
 gui.Size=UDim2.fromScale(355,355)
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
 local lastBurn,parked,haulTime=nil,false,0
 local function step(dt)
  avg+=(dt-avg)*.04
  local reduced=player:GetAttribute("ReducedMotion")
  local quiet=reduced or avg>.036
  local frozen=phase=="COUNTDOWN" or phase=="DROP" or phase=="RESOLUTION"
  if frozen and lastFrozen then return end
  lastFrozen=frozen
  local u=math.clamp((workspace:GetServerTimeNow()-start)/span,0,1)
  local launch=phase=="OBJECT_REVEAL"
  local burn=launch and not quiet and u<.66
  local height=if frozen or phase=="RESULTS" then 340 elseif launch then 340*(u*.73+u*u*.27) else 0
  if launch or height~=parked then
   -- Clear the gantry, then bank into the sky between MENU and the payload.
   local bank=math.clamp((height-15)/99,0,1)
   ship:PivotTo((saved[ship]+V(53*bank*bank*(3-2*bank),height,0))*A(0,0,-.82*bank*(1-bank)))
   parked=height
  end
  local level=if burn then .05 elseif launch and not reduced and u<.7 then .55 else 1
  if lastBurn~=level then
   flame.Enabled=burn
   for _,p in fire do p.Transparency=level end
   lastBurn=level
  end
  if burn then flame.Brightness=4.5*(1-u) end
  local age=u*2.4
  if burn and age<1 then
   for i=1,16 do
    local a=i*pi/8
    dust[i].Transparency=.06+.94*age^3
    dust[i].Position=saved[ship]*V(cos(a)*(6+age*21),.8+(23+i%4*5)*age*(1-age),sin(a)*(6+age*21))
   end
  elseif dust[1].Transparency<1 then
   for i=1,16 do dust[i].Transparency=1 end
  end
  if frozen and dt>0 then return end
  clock+=dt*(if reduced then .18 else .88)
  tickTime+=dt
  tracks[1](clock,quiet)
  -- The floor of the crater is hidden by the near rim from the rail.
  if not launch and phase~="RESULTS" then
   haulTime+=dt*(if reduced then .18 else .88)
   tracks[2](haulTime,quiet)
  end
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
   turn(clock*.018-.22)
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
