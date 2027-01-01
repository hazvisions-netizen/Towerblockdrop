-- Local gestures on each observer. No animation uploads or character physics changes.
local players=game:GetService("Players")
local me=players.LocalPlayer
local input=game:GetService("UserInputService")
local run=game:GetService("RunService")
local A=CFrame.Angles

local function rig(character)
 local joints={}
 for _,m in character:GetDescendants() do
  if m:IsA("Motor6D") or m:IsA("AnimationConstraint") then
   local name=m.Name:gsub(" ","")
   joints[name]={motor=m,axis=m.C0.Rotation}
  end
 end
 joints.Root=joints.Root or joints.RootJoint
 if joints.Root and joints.Neck and joints.LeftShoulder and joints.RightShoulder then return joints end
end

local function pose(j,offset)
 if j then
  j.original=j.motor.Transform
  j.motor.Transform=j.axis:Inverse()*offset*j.axis*j.original
 end
end

local function react(j,s,row,t,calm,yaw)
 local tilt,lean,lift,left,right,bend,spread=0,0,0,0,0,0,0
 local amount=math.clamp(t*5,0,1)
 if s.phase=="OBJECT_REVEAL" or s.phase=="COUNTDOWN" then
  tilt,right,left=.55,2.12,.42
 elseif s.phase=="DROP" and t>1.17 then
  lean=if calm then 0 else .22*math.sin(t*7)+.045*math.sin(t*29)
  left,right,spread=.76,.76,.72
 elseif s.confirmed and s.phase=="RESULTS" then
  local won=row and row.rank==1 and row.hit and row.hit.alive>0
  local held=row and row.hit and row.hit.alive>0
  if not row then
   for _,other in s.rows do if other.hit and other.hit.alive>0 then held=true break end end
  end
  if held then
   local wave=if calm then 0 else math.sin(t*10)
   lift=if calm then 0 else (if won then 2.5 else 1.2)*math.max(0,wave)
   lean=if won then wave*.32 else 0
   left,right,spread=2.94+wave*.35,2.94-wave*.35,if won then .84 else .44
  else
   tilt,left,right,bend,spread=-.36,2.85,2.85,1.55,-.46
  end
 end
 local k=amount*(if calm then .48 else 1)
 pose(j.Root,CFrame.new(0,lift*amount,0)*A(0,-yaw,lean*k))
 pose(j.Neck,A(tilt*k,0,0))
 for _,side in {"Left","Right"} do
  local sign=if side=="Left" then -1 else 1
  pose(j[side.."Shoulder"],A(0,0,-sign*spread*k)*A((if sign<0 then left else right)*k,0,0))
  pose(j[side.."Elbow"],A(bend*k,0,0))
 end
end

local style=require(script.Parent.Style)
local function disc(parent,name,size,label)
 local b=Instance.new("TextButton")
 b.Name=name
 b.AnchorPoint=Vector2.one*.5
 b.Size=UDim2.fromOffset(size,size)
 b.Position=UDim2.fromScale(.5,.5)
 b.BackgroundColor3=style.black
 b.BackgroundTransparency=.28
 b.TextColor3=style.white
 b.FontFace=style.body
 b.TextSize=style.size.label
 b.Text=label
 b.Selectable=false
 Instance.new("UICorner",b).CornerRadius=UDim.new(1,0)
 local line=Instance.new("UIStroke",b)
 line.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
 line.Color=style.white
 line.Thickness=2
 b.Parent=parent
 return b
end

return function(hud)
 game:GetService("GuiService").TouchControlsEnabled=false
 local stick=disc(hud,"Stick",84,"")
 local knob=disc(stick,"Knob",40,"")
 knob.BackgroundColor3=style.yellow
 knob.Active=false
 local jump=require(script.Parent.UIKit).roundButton(hud,"Jump",68)
 stick.Visible=false
 jump.Visible=false
 local finger,walking,faint
 local function outline(dim)
  if faint==dim then return end
  faint=dim
  stick.ZIndex=if dim then 2 else 4
  for _,part in {stick,knob} do
   part.BackgroundTransparency=if dim then 1 else .28
   part.UIStroke.Transparency=if dim then .79 else 0
  end
 end
 local function begin(touch)
  if touch.UserInputType==Enum.UserInputType.Touch and not finger then finger=touch end
 end
 stick.InputBegan:Connect(begin)
 knob.InputBegan:Connect(begin)
 jump.InputBegan:Connect(function(touch)
  local hum=me.Character and me.Character:FindFirstChildOfClass("Humanoid")
  if hum and touch.UserInputType==Enum.UserInputType.Touch and hum.FloorMaterial~=Enum.Material.Air then
   hum:ChangeState(Enum.HumanoidStateType.Jumping)
  end
 end)
 local state,mine
 local rows,active={},{}
 run:BindToRenderStep("CrowdStick",Enum.RenderPriority.Input.Value+1,function()
  local enabled=state and hud.Enabled and not hud.Collection.Visible and not me:GetAttribute("MenuOpen")
   and not me:GetAttribute("TutorialActive") and (state.phase~="BUILDING" or not mine or mine.ready)
  local show=enabled and input.TouchEnabled==true or false
  stick.Visible=show
  jump.Visible=show
  if show then
   local portrait=hud.AbsoluteSize.X<hud.AbsoluteSize.Y
   local raised=portrait and hud.Standings.Visible and (state.phase=="DROP" or state.phase=="RESOLUTION")
   local y=if raised then -240 elseif portrait then -175 else -118
   stick.Position=UDim2.new(0,56,1,y)
   local inset=50
   jump.Position=UDim2.new(1,-inset,1,if portrait then y else -48)
  end
  if finger and (not show or finger.UserInputState==Enum.UserInputState.End or finger.UserInputState==Enum.UserInputState.Cancel) then finger=nil end
  outline(show and state.phase=="RESULTS" and not finger)
  if finger then
   local d=(Vector2.new(finger.Position.X,finger.Position.Y)-stick.AbsolutePosition-stick.AbsoluteSize*.5)/32
   d/=math.max(1,d.Magnitude)
   knob.Position=UDim2.new(.5,d.X*30,.5,d.Y*30)
   me:Move(Vector3.new(d.X,0,d.Y),true)
   walking=true
  elseif walking then
   walking=false
   knob.Position=UDim2.fromScale(.5,.5)
   me:Move(Vector3.zero)
  end
 end)
 -- Return the joints to the Animator before it samples the next walk or idle.
 run.PreAnimation:Connect(function()
  for c,j in active do
   if not c.Parent then active[c]=nil continue end
   for _,v in j do
    if v.original then v.motor.Transform=v.original v.original=nil end
   end
  end
 end)
 run.PreSimulation:Connect(function()
  if not state then return end
  local calm=me:GetAttribute("ReducedMotion")
  local now=workspace:GetServerTimeNow()
  local watching=not me:GetAttribute("MenuOpen") and not me:GetAttribute("TutorialActive")
  local phase=state.phase
  local show=watching and (phase=="OBJECT_REVEAL" or phase=="COUNTDOWN" or phase=="DROP" or phase=="RESULTS")
  for _,player in players:GetPlayers() do
   local c=player.Character
   local root=c and c:FindFirstChild("HumanoidRootPart")
   local h=c and c:FindFirstChildOfClass("Humanoid")
   if not root or not h then continue end
   local j=active[c]
   if not show or h.MoveDirection.Magnitude>.01 or root.AssemblyLinearVelocity.Magnitude>1 or h.Health<=0 then
    active[c]=nil
   else
    j=j or rig(c)
    if j then
     active[c]=j
     local _,yaw=root.CFrame:ToOrientation()
     react(j,state,rows[player.UserId],now-(state.drop and phase=="DROP" and state.drop or state.start)-player.UserId%17*.012,calm,yaw)
    end
   end
  end
 end)
 return function(s)
  state=s
  table.clear(rows)
  for _,r in s.rows do rows[r.id]=r end
  mine=rows[me.UserId]
 end
end
