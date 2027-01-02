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
 if key=="Close" then
  local g=U.new("Frame",p,key)
  g.AnchorPoint=Vector2.one*.5
  g.Position=at(x,y)
  g.Size=px(d,d)
  for _,c in {S.dark[3],S.white} do
   for _,angle in {-45,45} do
    box(g,.5,.5,if c==S.white then .208 else .37,if c==S.white then 1 else 1.19,c,.08).Rotation=angle
   end
  end
  return g
 end
 local pic=U.icon(p,S.menuIcon[key],x,y,d)
 pic.Image=S.menuAtlas
 local b=p:FindFirstAncestorWhichIsA("GuiButton")
 if b then
  local bounce=game.TweenService:Create(pic,TweenInfo.new(.11,Enum.EasingStyle.Quad,Enum.EasingDirection.Out,0,true),
   {Position=at(x,y)-px(0,4),Rotation=-10})
  local function pop()
   if impact.reduced or not b.Interactable then return end
   bounce:Cancel()
   pic.Position=at(x,y)
   pic.Rotation=0
   bounce:Play()
  end
  b.MouseEnter:Connect(pop)
  b.SelectionGained:Connect(pop)
  b.MouseButton1Down:Connect(pop)
 end
 return pic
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
   local coat=if sign==1 then Color3.fromHex("168FFF") else S.green
   local skin=Color3.fromHex("FFCB32")
   local cf=C(sign*3.04,-.38,-.62)*A(0,-sign*.28,sign*.105)
   local function add(x,y,z,w,h,d,c,r)
    return M.prop(stage,cf*C(x,y,z)*A(0,0,r or 0),V(w,h,d),c)
   end
   add(0,0,0,1.92,1.85,1,coat)
   add(0,0,.51,.11,1.85,.04,S.white)
   local head=add(0,1.58,0,1.39,1.43,1.43,skin,math.pi/2)
   head.Shape=Enum.PartType.Cylinder
   add(0,1.35,.724,.29,.077,.05,S.black)
   for s=-1,1,2 do
    add(.238*s,1.418,.697,.25,.08,.068,S.black,.58*s)
    add(.259*s,1.741,.674,.109,.262,.094,S.black).Shape=Enum.PartType.Ball
    add(s*.49,-1.78,0,.932,1.73,.91,S.top)
    add(s*.49,-2.52,.1,.95,.31,1.13,S.white)
    local arm=cf*C(s*1.23,.49,0)*A(0,0,if s==sign then s*2.48 else s*.25)
    M.prop(stage,arm*C(0,-.26,0),V(.79,1.36,.88),coat)
    M.prop(stage,arm*C(0,-1.23,0),V(.76,.62,.82),skin)
   end
   if sign==1 then
    add(0,2.23,0,1.65,1.06,1.64,coat).Shape=Enum.PartType.Ball
    add(0,2.16,.56,1.68,.132,1.21,coat)
    add(0,2.46,.734,.31,.31,.1,S.white).Shape=Enum.PartType.Ball
   else
    for j=-2,2 do
     add(.29*j,2.29-.055*math.abs(j),.15,.58,.64,1.33,Color3.fromHex("FFAA11"),.48).Shape=Enum.PartType.Ball
    end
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
