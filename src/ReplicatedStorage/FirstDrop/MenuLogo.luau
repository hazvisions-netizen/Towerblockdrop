-- Shared art and button treatment for the home screen and its panels.
local F=script.Parent
local U,S=require(F.UIKit),require(F.Style)
local impact,sounds=require(F.Impact),require(F.UISounds)
local at,px=UDim2.fromScale,UDim2.fromOffset
local M={}
local function box(p,x,y,w,h,c,r)
 local a=U.new("Frame",p,"Shape")
 a.AnchorPoint=Vector2.one*.5
 a.Position=at(x,y)
 a.Size=at(w,h)
 a.BackgroundColor3=c
 a.BackgroundTransparency=0
 if r then Instance.new("UICorner",a).CornerRadius=UDim.new(r,0) end
 return a
end
function M.icon(p,key,x,y,d)
 local g=U.new("Frame",p,key)
 g.AnchorPoint=Vector2.one*.5
 g.Position=at(x,y)
 g.Size=px(d,d)
 local ink=S.dark[3]
 local function shape(cx,cy,w,h,c,r)
  box(g,cx,cy,w+.117,h+.117,ink,r)
  return box(g,cx,cy,w,h,c,r)
 end
 if key=="Close" then
  for _,c in {ink,S.white} do
   for _,angle in {-45,45} do
    box(g,.5,.5,if c==ink then .37 else .208,if c==ink then 1.19 else 1,c,.08).Rotation=angle
   end
  end
 elseif key=="Volume" then
  shape(.42,.5,.31,.73,S.yellow,.1)
  shape(.21,.5,.26,.354,S.yellow,.15)
  for j=1,2 do shape(.54+j*.185,.5,.09,.16+j*.2,S.white,.5) end
 elseif key=="Motion" then
  for j=-1,1 do
   box(g,.5+j*.28,.5,.252,.869,ink,.4).Rotation=22
   box(g,.5+j*.28,.5,.14,.75,if j==1 then S.white else S.yellow,.4).Rotation=22
  end
 elseif key=="Join" then
  shape(.79,.5,.16,.86,S.white,.2)
  for _,c in {ink,S.yellow} do
   local pad=if c==ink then .12 else 0
   for _,angle in {-45,45} do
    box(g,.476,.5+angle*.003,.168+pad,.54+pad,c,.14).Rotation=angle
   end
   box(g,.323,.5,.53+pad,.164+pad,c)
  end
 elseif key=="PARTY" then
  for i=1,2 do
   local a=i==1
   local u=a and .74 or .32
   shape(u,.76,a and .42 or .51,.24,S.white,.46)
   shape(u,a and .385 or .294,a and .26 or .34,a and .26 or .34,S.white,.5)
  end
 elseif key=="SHOP" then
  shape(.5,.6,.74,.61,S.hot[1],.12)
  box(g,.5,.24,.47,.4,ink,.46)
  box(g,.5,.24,.29,.21,S.black,.46)
  box(g,.5,.43,.3,.18,S.hot[1])
  box(g,.5,.83,.63,.047,S.yellow)
 elseif key=="ME" then
  shape(.5,.5,.8,.8,S.yellow,.25)
  for i=-1,1,2 do box(g,.5+i*.156,.4,.094,.20,ink,.5) end
  box(g,.5,.629,.47,.279,ink,.5)
  box(g,.5,.56,.35,.22,S.yellow,.5)
 elseif key=="SPIN" then
  box(g,.5,.5,1,1,ink,.5)
  for i=0,35 do
   local a=math.rad(i*10)
   box(g,.5+.205*math.sin(a),.5-.205*math.cos(a),.10,.44,({S.yellow,S.red,S.white,S.green,S.grey,S.hot[1]})[i//6+1]).Rotation=i*10
  end
  shape(.5,.5,.115,.115,S.white,.5)
 elseif key=="SETTINGS" then
  for _,c in {ink,S.white} do
   for i=0,3 do box(g,.5,.5,if c==ink then .29 else .194,if c==ink then 1.04 else .96,c,.15).Rotation=45*i end
  end
  box(g,.5,.5,.78,.78,S.white,.5)
  box(g,.5,.5,.32,.32,S.black,.5)
 elseif key=="Shield" then
  for i,c in {ink,S.yellow,S.black,S.top} do
   local d1=.82-i*.069
   box(g,.5,.51,d1,d1,c,.14).Rotation=45
   box(g,.5,.38,d1*1.31,d1*.72,c,.12)
  end
  U.tower(g,.5,.49,d*.52)
 end
 return g
end

function M.button(p,key,label,x,y,w,h,action,heavy)
 local b,f=U.button(p,key,action or function() end,heavy)
 b.AnchorPoint=Vector2.one*.5
 b.Position=at(x,y)
 b.Size=at(w,h)
 local title=U.text(f,"Title",label,.5,.46,.92,1,24,if heavy then S.white else S.yellow,heavy)
 local function focus(on)
  if on and b.Interactable then sounds.hover() end
  b.Cap.Edge.ImageColor3=if on then S.white elseif heavy then S.hot[3] elseif key=="PARTY" or key=="SPIN" or key=="SHOP" or key=="ME" then S.yellow else S.dark[3]
  f.Shine.ImageColor3=if on then S.yellow else S.white
 end
 b.MouseEnter:Connect(function() focus(true) end)
 b.MouseLeave:Connect(function() focus(false) end)
 b.SelectionGained:Connect(function() focus(true) end)
 b.SelectionLost:Connect(function() focus(false) end)
 local function press()
  if not b.Interactable or impact.reduced then return end
  local sweep=f.Plate:Clone()
  sweep.Name="Sweep"
  sweep.UIGradient:Destroy()
  sweep.ImageTransparency=if heavy then .28 else .62
  local shine=Instance.new("UIGradient",sweep)
  local k=NumberSequenceKeypoint.new
  shine.Transparency=NumberSequence.new({k(0,1),k(.38,1),k(.5,0),k(.62,1),k(1,1)})
  shine.Rotation=18
  shine.Offset=Vector2.new(-.8,0)
  sweep.Parent=f
  U.tween(shine,.22,{Offset=Vector2.new(.8,0)})
  game.Debris:AddItem(sweep,.24)
  if heavy then U.burst(f) end
 end
 b.MouseButton1Down:Connect(press)
 b.InputBegan:Connect(function(input) if input.KeyCode==Enum.KeyCode.ButtonA then press() end end)
 return b,title,f
end

function M.logo(p)
 local logo=U.new("Frame",p,"Logo")
 logo.AnchorPoint=Vector2.one*.5
 logo.Position=at(.52,.5)
 logo.Size=at(.96,.96)
 for i,str in {"DROP","ANYTHING!"} do
  local function layer(name,color,dx,dy)
   local a=U.text(logo,name,str,if i==1 then .332 else .5,if i==1 then .242 else .719,if i==1 then .667 else 1,.66,88,color,true)
   a.Position+=px(dx,dy)
   a.Rotation=-4
   a.TextScaled=true
   a.TextWrapped=false
   a.UIStroke.Thickness=if dx==0 then 1 else 4
   return a
  end
  layer("Extrusion",if i==1 then S.dark[3] else S.hot[2],3,5)
  layer("Type",if i==1 then S.white else S.yellow,0,0)
 end
 return logo
end
-- Staged product and avatar shots. No new assets or camera changes in the shared world.
M.box=box
function M.rays(p,x,y,d)
 local g=U.new("Frame",p,"Spotlight")
 g.AnchorPoint=Vector2.one*.5
 g.Position=at(x,y)
 g.Size=px(d,d)
 for j=1,18 do
  local ray=box(g,.5,.5,.096,if j%2==0 then 1 else .83,S.yellow)
  ray.Rotation=j*10
  local fade=Instance.new("UIGradient",ray)
  fade.Rotation=90
  local k=NumberSequenceKeypoint.new
  fade.Transparency=NumberSequence.new({k(0,1),k(.5,.45),k(1,1)})
 end
end
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
function M.stage(p,x,y,w,h,eye,target)
 local v=U.new("ViewportFrame",p,"Stage")
 v.Position=at(x,y)
 v.Size=at(w,h)
 v.Ambient=S.white:Lerp(S.grey,.48)
 v.LightColor=S.white
 v.LightDirection=V(-.6,-.9,-.75)
 local cam=Instance.new("Camera",v)
 cam.FieldOfView=31
 cam.CFrame=CFrame.lookAt(eye,target)
 v.CurrentCamera=cam
 return Instance.new("WorldModel",v)
end
function M.prop(parent,cf,size,color)
 local part=Instance.new("Part")
 part.Anchored=true
 part.Size=size
 part.Color=color
 part.CFrame=cf
 part.Parent=parent
 return part
end
function M.portrait(body,party)
 M.rays(body,if party then .263 else .204,.54,324)
 local stage=M.stage(body,-.018,.122,if party then .555 else .45,.856,V(0,.6,13.7),V(0,.05,0))
 for i,c in {S.black,S.yellow,S.top} do
  local plinth=M.prop(stage,C(0,-3.42+i*.16,0)*A(0,0,math.pi/2),V(.21,5-i*.18,5-i*.18),c)
  plinth.Shape=Enum.PartType.Cylinder
 end
 if party then
  for sign=-1,1,2 do
   local coat=if sign==1 then S.red else S.green
   local cf=C(sign*3.07,-.98,-.62)*A(0,-sign*.31,sign*.13)
   local function add(x,y,z,w,h,d,c,r)
    return M.prop(stage,cf*C(x,y,z)*A(0,0,r or 0),V(w,h,d),c)
   end
   add(0,0,0,1.78,1.9,1,coat)
   add(0,0,.51,.16,1.86,.03,S.white)
   add(0,1.66,0,1.53,1.37,1.38,S.selected[1])
   add(0,2.43,0,1.68,.54,1.51,coat)
   add(0,2.21,.76,1.79,.15,.78,coat)
   add(0,2.41,.78,.37,.27,.08,S.white)
   add(0,-.84,.51,1.79,.15,.09,S.white)
   add(0,.48,.53,.61,.38,.03,S.black)
   add(0,.49,.57,.38,.19,.03,S.yellow)
   for s=-1,1,2 do add(.135*s,1.37,.71,.31,.114,.06,S.black,.36*s) end
   for s=-1,1,2 do
    add(s*.32,1.78,.71,.135,.27,.06,S.black)
    add(s*.45,-1.7,0,.84,1.5,.86,S.top)
    add(s*.45,-2.34,.12,.87,.29,1.16,S.white)
    add(s*.67,1.97,.69,.21,.38,.08,S.top)
    add(s*1.73,1.26,0,.83,.21,.85,S.white,-s*.45)
    add(s*1.46,.66,0,.79,1.5,.83,coat,-s*.45)
    add(s*1.92,1.64,0,.72,.72,.72,S.selected[1])
   end
  end
 end
 local player=game.Players.LocalPlayer
 local function pose(char)
  if not stage.Parent or not char:FindFirstChild("HumanoidRootPart") then return end
  local old=char.Archivable
  char.Archivable=true
  local m=char:Clone()
  char.Archivable=old
  for _,v in m:GetDescendants() do
   if v:IsA("BaseScript") or v:IsA("Sound") or v:IsA("BillboardGui") or v:IsA("Animator") or v:IsA("ForceField") then v:Destroy()
   elseif v:IsA("BasePart") then v.LocalTransparencyModifier=0 v.Anchored=v==m.PrimaryPart
   elseif v:IsA("Motor6D") or v:IsA("AnimationConstraint") then
    local rest=if v:IsA("Motor6D") then v.C0.Rotation else v.Attachment0.CFrame.Rotation
    local sign=if v.Name:find("Right") then 1 else -1
    local move=if v.Name:find("Shoulder") then A(.12,0,sign*(if party then 2.15 else .33)) elseif v.Name=="Neck" then A(0,-.32,0) else CFrame.identity
    v.Transform=rest:Inverse()*move*rest
   end
  end
  if stage:FindFirstChild("Hero") then stage.Hero:Destroy() end
  m.Name="Hero"
  m.Parent=stage
  m:PivotTo(A(0,math.pi+.34,0))
  m:ScaleTo(m:GetScale()*6.05/math.max(4,m:GetExtentsSize().Y))
  local cf,size=m:GetBoundingBox()
  m:PivotTo(m:GetPivot()+V(0,size.Y/2-2.93-cf.Y,0))
 end
 local hook=player.CharacterAppearanceLoaded:Connect(pose)
 body.Destroying:Once(function() hook:Disconnect() end)
 if player.Character then pose(player.Character) end
end
return M
