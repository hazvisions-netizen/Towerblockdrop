local L=game.Lighting
local rgb=Color3.fromRGB
local moon={
 day={ClockTime=16.42,GeographicLatitude=-9,Brightness=2.62,ShadowSoftness=.04,
  Ambient=rgb(113,127,166),OutdoorAmbient=rgb(150,151,173),ColorShift_Top=rgb(21,9,2),
  FogStart=3000,FogEnd=5000,ExposureCompensation=-.14,EnvironmentDiffuseScale=.25,EnvironmentSpecularScale=.08},
 dusk={ClockTime=16.7,Brightness=2.13,ExposureCompensation=-.09,Ambient=rgb(88,107,158),
  OutdoorAmbient=rgb(111,129,187),effects={bloom=.048,lunar=true,tint=.34,contrast=.02}},
}
local function stars(parent,index)
 local gui=Instance.new("SurfaceGui")
 gui.Face=Enum.NormalId.Front
 gui.LightInfluence=0
 gui.SizingMode=Enum.SurfaceGuiSizingMode.FixedSize
 gui.CanvasSize=Vector2.new(2048,2048)
 local rng=Random.new(index*129)
 local side=math.abs(parent.Position.X)>500
 for i=1,3 do
  local veil=Instance.new("Frame",gui)
  veil.Size=UDim2.fromScale(1,1)
  veil.BackgroundColor3=rgb(67,74,161)
  local ramp=Instance.new("UIGradient",veil)
  ramp.Rotation=if side then 66 else 114
  local j=.31+i*.018
  ramp.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(j-.17/i,1),NumberSequenceKeypoint.new(j,.67),NumberSequenceKeypoint.new(j+.2/i,1),NumberSequenceKeypoint.new(1,1)})
 end
 -- Batch stars into sparse, static rows. Never update them on the render step.
 for i=1,32 do
  local row=Instance.new("TextLabel")
  row.Font=Enum.Font.Code
  row.TextSize=if i%3==0 then 32 else 24
  row.TextColor3=if i%3==0 then rgb(223,241,255) else rgb(142,178,255)
  row.TextTransparency=if i%3==0 then .06 else .21
  row.BackgroundTransparency=1
  row.Size=UDim2.new(1,0,0,32)
  row.Position=UDim2.fromOffset(0,i*32+rng:NextInteger(-12,12))
  local cells={}
  local n=math.floor(3090/row.TextSize)
  for j=1,n do
   local band=math.abs(i/32- .54-(if side then -.86 else .86)*(j/n-.5))<.071
   cells[j]=if rng:NextNumber()<(if band then .37 else .076) then (if rng:NextNumber()<.23 then "✦" else "•") else " "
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
 -- Shade a spherical relief map locally, with a vector fallback on memory-limited clients.
 local ok,img=pcall(function()
  return game:GetService("AssetService"):CreateEditableImage({Size=Vector2.new(128,128)})
 end)
 if ok and img then
  local label=Instance.new("ImageLabel",gui)
  label.Size=UDim2.fromScale(.785,.785)
  label.Position=UDim2.fromScale(.1075,.1075)
  label.BackgroundTransparency=1
  label.ImageContent=Content.fromObject(img)
  local pixels=buffer.create(65536)
  local atlas={}
  local points={}
  for j=0,127 do
   local y=(63.5-j)/64
   local row={}
   for i=0,255 do
    local u=i/20
    local v=y*1.91
    local n=math.noise(u,v,7.2)+.44*math.noise(3*u,3*v,1)+.16*math.noise(11*u,11*v,2)
    local clouds=math.noise(u*1.8,v*2.8+.48*math.sin(u*2),5)+.36*math.noise(7*u,12*v,5)
    local c=if n>.24 then 0x53CB77 elseif n>.08 then 0xA6DF7E elseif n>.035 then 0x28DFEF else 0x1762EC
    if clouds>.24 or math.abs(y)>.92+n*.13 then c=0xF6FFFF end
    row[i]=if n>.05 and n<.21 and (i*37+j*11)%7==0 then c+0x1000000 else c
   end
   atlas[j]=row
   for i=0,127 do
    local x=(i-63.5)/64
    local z=math.sqrt(math.max(0,1-x*x-y*y))
    if z>0 then
     local sun=math.clamp(.23+.62*z+.55*y-.6*x,.075,1)
     table.insert(points,{(j*128+i)*4,j,math.floor(math.atan2(x,z)*40.74),sun,(1-z)^3})
    end
   end
  end
  gui.Destroying:Connect(function() img:Destroy() end)
  gui.Parent=anchor
  local last
  return gui,function(t)
   local shift=math.floor(67-t*41)
   if shift==last then return end
   last=shift
   for _,v in points do
    local c=atlas[v[2]][(v[3]+shift)%256]
    local s,h=v[4],v[5]
    local r,g,b=math.floor(c/65536)%256*s,math.floor(c/256)%256*s,c%256*s
    if s<.35 and c>0xFFFFFF then r,g,b=255,179,69 end
    buffer.writeu32(pixels,v[1],0xFF000000+math.floor(math.min(255,r+h*65))+256*math.floor(math.min(255,g+h*176))+65536*math.floor(math.min(255,b+25+h*216)))
   end
   img:WritePixelsBuffer(Vector2.zero,Vector2.new(128,128),pixels)
  end
 end
 local shapes={}
 local function patch(lon,lat,w,h,color)
  table.insert(shapes,{oval(color,0,0,w,h),math.rad(lon),math.rad(lat),w,h})
 end
 for i,t in {{-34,41,26,13},{-32,29,24,17},{-15,34,15,14},{-22,17,11,15},{-15,8,9,8},{-5,1,16,12},{2,-8,17,15},{-4,-21,12,16},{-8,-35,7,15},{-8,-48,5,12},{34,33,19,11},{49,44,26,13},{48,8,21,20},{51,-10,11,19},{83,22,24,13},{110,-28,18,13},{152,32,26,23},{-155,2,18,24},{-105,42,21,17}} do
  patch(t[1],t[2],t[3]*.01,t[4]*.01,({"27C991","78EB95","4BDFA0"})[i%3+1])
 end
 for i=1,45 do patch(i*137,58*math.sin(i*12.19),.055+i%4*.019,.023+i%3*.012,"E4FBFF") end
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
   for p,v in culled do p.LocalTransparencyModifier=v end
   pad.Transparency=1
   life.stop()
   for p,color in lamps do p.Color=color end
   for _,p in fire do p.Transparency=1 end
   flame.Enabled=false flame.Brightness=1
   for _,m in meteors do m.Transparency=1 end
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
