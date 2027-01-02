-- Local show. Nothing is simulated, tagged as a real bay or added to Lighting.
local F=script.Parent
local models,S,impact=require(F.Models),require(F.Style),require(F.Impact)
local player=game.Players.LocalPlayer
local run=game.RunService
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local spot=V(0,6,13)
local order={2,3,5,4,1,6}
local sizes={2.25,1.96,1.92,2.34,1.87,2.12}
local cues={tick={9125819208,.26},fall={9120724273,.5},hit={9116488438,.82},wood={9120805690,.54},clunk={9116541162,.72}}
local demo,cast,scene,avatar,original,connection,spawned,badgeChanged,trimChanged
local B={}
local function cue(name)
 if impact.volume<=0 then return end
 local spec=cues[name]
 local sound=Instance.new("Sound")
 sound.Name=name
 sound.SoundId="rbxassetid://"..spec[1]
 sound.Volume=spec[2]*impact.volume
 sound.Parent=demo
 sound:Play()
 game.Debris:AddItem(sound,1.6)
end
function B.volume()
 for _,s in demo:GetChildren() do
  if s:IsA("Sound") then s.Volume=cues[s.Name][2]*impact.volume end
 end
end
function B.clunk() if demo then cue("clunk") end end
local function inert(p)
 p.CanCollide=false p.CanTouch=false p.CanQuery=false
end
local function prepare(m)
 for _,p in m:GetDescendants() do
  if p:IsA("BasePart") then
   p.Anchored=true
   inert(p)
  elseif p:IsA("SurfaceGui") then p:Destroy() end
 end
 m.Parent=cast
end
-- Clone locally so the real character can walk, respawn and play normal animations.
local function dress(character)
 if not demo or character~=player.Character or not character:FindFirstChild("Head") then return end
 local old=character.Archivable
 character.Archivable=true
 local m=character:Clone()
 character.Archivable=old
 local root=m:FindFirstChild("HumanoidRootPart")
 if not root then m:Destroy() return end
 local joints={}
 for _,v in m:GetDescendants() do
  if v:IsA("BaseScript") or v:IsA("Sound") or v:IsA("Animator") or v:IsA("BillboardGui") or v:IsA("ForceField") then
   v:Destroy()
  elseif v:IsA("Humanoid") then
   v.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
   v.AutoRotate=false
   v.EvaluateStateMachine=false
  elseif v:IsA("BasePart") then
   v.Anchored=v==root
   inert(v)
   v.LocalTransparencyModifier=0
  elseif v:IsA("Motor6D") or v:IsA("AnimationConstraint") then
   v.Transform=CFrame.identity
   if v.Name:find("Shoulder") or v.Name=="Neck" then joints[v]=if v:IsA("Motor6D") then v.C0.Rotation else CFrame.identity end
  end
 end
 m.Name="Presenter"
 m.PrimaryPart=root
 if avatar then avatar.model:Destroy() end
 avatar={model=m,joints=joints,height=math.max(2.25,math.abs(root.Position.Y-m.Head.Position.Y)+m.Head.Size.Y*.5)}
 local key=Instance.new("Attachment",root)
 key.Position=V(2,3,-4)
 local lamp=Instance.new("PointLight",key)
 lamp.Brightness=1.7 lamp.Range=9 lamp.Color=S.white
 local torso=m:FindFirstChild("UpperTorso") or m:FindFirstChild("Torso")
 if torso then
  local U=require(F.UIKit)
  local badge=Instance.new("SurfaceGui",torso)
  badge.Name="Nameplate"
  badge.CanvasSize=Vector2.new(300,220)
  badge.LightInfluence=0
  local tag=U.plate(badge,"Tag",S.selected,4)
  tag.Position=UDim2.fromScale(.1,.53)
  tag.Size=UDim2.fromScale(.8,.258)
  U.caption(tag.Face,"Owner","◆ "..player.DisplayName,.5,.46,.88,1,30,S.black)
  badge.Enabled=player:GetAttribute("DropBadge")==true
  avatar.badge=badge
 end
 m.Parent=demo
end
local function prop(name,pos,size,color)
 local p=Instance.new("Part")
 p.Name=name p.Anchored=true
 inert(p)
 p.Size=size p.Position=pos p.Color=color
 p.Material=Enum.Material.SmoothPlastic
 p.Parent=cast
 return p
end
local function burst(pos,cloud,candy)
 local anchor=Instance.new("Attachment",cast.Base)
 anchor.WorldPosition=pos
 local emitter=Instance.new("ParticleEmitter")
 emitter.Rate=0
 emitter.Texture=if cloud then "rbxassetid://138960279916455" else "rbxassetid://114421421912204"
 emitter.Color=if cloud then ColorSequence.new(S.white,S.grey) else ColorSequence.new(S.yellow,S.hot[1])
 if candy then emitter.Color=ColorSequence.new(S.green,S.red) end
 emitter.Lifetime=if cloud then NumberRange.new(.52,1.13) else NumberRange.new(.31,.68)
 emitter.Size=if cloud then NumberSequence.new(5,14) else NumberSequence.new(1.38,0)
 emitter.LightEmission=if cloud then .06 else .87
 emitter.Transparency=NumberSequence.new(if cloud then .22 else 0,1)
 emitter.SpreadAngle=Vector2.new(105,105)
 emitter.Speed=if cloud then NumberRange.new(6,17) else NumberRange.new(26,48)
 emitter.Acceleration=V(0,if cloud then 6 else -41,0)
 emitter.RotSpeed=NumberRange.new(-90,90)
 emitter.Parent=anchor
 emitter:Emit(if cloud then 9 else 19)
end
local function begin(index)
 cast:ClearAllChildren()
 local id=order[index]
 local pay=models.payload(id)
 pay:ScaleTo(sizes[id])
 prepare(pay)
 local floorList={}
 for i=1,4 do
  local floor=models.floor(spot+V(0,(i-1)*4,0),i,if index%2==1 then "Wood" else "Brick")
  prepare(floor)
  floorList[i]=floor
 end
 prop("Base",spot-V(0,.56,0),V(17,1,17),S.top)
 prop("Trim",spot+V(0,-.32,8.51),V(17,.4,.2),if player:GetAttribute("DropTrim") then S.green else S.yellow)
 local bulbs={}
 for i=-1,1 do
  local p=prop("Light",spot+V(i*2,15.5,6.68),V(1.6,.72,.23),S.grey)
  p.Material=Enum.Material.Neon
  bulbs[i+2]=p
 end
 local light=Instance.new("PointLight",bulbs[2])
 light.Color=S.yellow
 light.Range=17
 light.Brightness=0
 scene={index=index,pay=pay,floors=floorList,bulbs=bulbs,light=light,age=0,step=0,broken=0}
end
local function smash(i)
 local center=spot+V(0,i*4,0)
 local rng=Random.new(i+scene.index*33)
 local debris=scene.floors[i]
 if i==4 then
  for _,p in scene.bulbs do p.Transparency=1 end
  cue("hit")
  scene.light.Brightness=4
  if player:GetAttribute("DropBurst") then burst(center+V(0,5,0),false,true) end
 elseif i==3 then cue("wood") end
 if i%2==1 then burst(center,true) burst(center,false) end
 for j,p in debris:GetChildren() do
  if not p:IsA("BasePart") then continue end
  local side=if p.Position.X>0 then 1 else -1
  local toCamera=j%7==0
  local dx=side*rng:NextNumber(4,19)
  local dz=rng:NextNumber(-6,10)
  if toCamera then dx=-rng:NextNumber(9,24) dz=36 end
  local endPos=spot+V(dx,if toCamera then -14 else rng:NextNumber(.4,2),dz)
  local rot=A(rng:NextNumber(-.5,.5),rng:NextNumber(-3,3),math.pi*.48)
  local start=p.CFrame
  local peak=start.Position+V(dx*.55,rng:NextNumber(4,13),dz*.76)
  local t=if toCamera then .91 else rng:NextNumber(.55,1.03)
  local target=C(endPos)*rot
  if p.Size.Z>8 then p.Size=V(p.Size.X,p.Size.Y,5) end
  table.insert(scene.bits,{p,start,peak,target,t,scene.age})
 end
end
local function act(cam,aspect,t)
 if not avatar then return end
 local duck=math.exp(-((t-.26)^2)/.11)
 local cheer=if impact.reduced then 0 else math.exp(-((t-1.43)^4)/.26)
 local lift=if impact.reduced then 0 else math.sin(t*6)*.075
 local d=avatar.height/(.72*math.min(.277,aspect*.142))
 local x=.118*aspect
 avatar.model:PivotTo(cam*C(x*d*.72,(-.292-.052*duck+.06*cheer+lift*.1)*d*.72,-d)*A(-.19+.32*duck,math.pi+.31,cheer*.119-.08*duck))
 for joint,rest in avatar.joints do
  if joint.Name=="Neck" then
   joint.Transform=rest:Inverse()*A(-duck*.5+cheer*.24+lift,0,0)*rest
  else
   local sign=if joint.Name:find("Right") then 1 else -1
   joint.Transform=rest:Inverse()*A(.24+duck*1.64+cheer*.51,0,sign*(.09+cheer*2.81+lift))*rest
  end
 end
end
local function gear()
 if avatar and avatar.badge then avatar.badge.Enabled=player:GetAttribute("DropBadge")==true end
 if cast then cast.Trim.Color=if player:GetAttribute("DropTrim") then S.green else S.yellow end
end
local function render(dt)
 local cam=workspace.CurrentCamera
 if not cam or cam.ViewportSize.Y<2 then return end
 local quiet=impact.reduced
 if quiet and (scene.age>0 or scene.index~=1) then begin(1) end
 if not quiet then scene.age+=dt end
 if scene.age>=5.15 then begin(scene.index%#order+1) end
 local a=scene.age
 local aspect=cam.ViewportSize.X/cam.ViewportSize.Y
 local yaw=({-.275,.42,-.07})[(scene.index-1)%3+1]
 local axes=A(0,yaw,0)*A(.032,0,0)
 local z=math.max(69,96/aspect)
 local frame=C(spot)*axes*C(-.294*aspect*z*.72,.277*z*.72,z)
 cam.CameraType=Enum.CameraType.Scriptable
 cam.FieldOfView=39.6
 cam.CFrame=frame
 cam.Focus=C(spot)
 local t=a-2.42
 act(frame,aspect,t)
 local tick=math.clamp(math.floor((a-.15)/.47)+1,0,3)
 if tick>scene.step then
  scene.step=tick
  cue("tick")
  scene.bulbs[tick].Color=S.yellow
  scene.light.Brightness=1.8
 end
 if a>=1.41 and not scene.released then
  scene.released=true
  for _,v in scene.bulbs do v.Color=S.black end
 end
 if a>=1.93 and not scene.bits then scene.bits={} cue("fall") end
 local f=math.clamp((a-1.93)/.49,0,1)
 local y=if t<0 then 20-4*f*f else math.max(.9,16-t*36)
 local spin=math.clamp(t*1.87,0,1)
 local tilt=if scene.index==1 then .76 elseif scene.index==3 then .48 else .18
 scene.pay:PivotTo(C(spot+V(-4+spin*3,y,1))*A(0,yaw-.24+spin*.19,0)*A(tilt*(1-spin),0,.14-spin*.31))
 if t<0 then return end
 while scene.broken<4 and t>=scene.broken/9 do
  smash(4-scene.broken)
  scene.broken+=1
 end
 scene.light.Brightness=math.max(0,4-t*10)
 for j=#scene.bits,1,-1 do
  local bit=scene.bits[j]
  local k=math.min(1,(a-bit[6])/bit[5])
  local pos=bit[2].Position:Lerp(bit[3],k):Lerp(bit[3]:Lerp(bit[4].Position,k),k)
  bit[1].CFrame=C(pos)*bit[2].Rotation:Lerp(bit[4].Rotation,k)*A(k*math.pi*2,0,0)
  if k==1 then table.remove(scene.bits,j) end
 end
end
function B.start()
 if demo then return end
 local cam=workspace.CurrentCamera
 original={cam.CameraType,cam.CFrame,cam.Focus,cam.FieldOfView}
 demo=Instance.new("Folder",workspace)
 demo.Name="MenuDemo"
 cast=Instance.new("Model",demo)
 begin(1)
 connection=player.CharacterAppearanceLoaded:Connect(dress)
 local function ready(character)
  if character:WaitForChild("Head",8) then dress(character) end
 end
 badgeChanged=player:GetAttributeChangedSignal("DropBadge"):Connect(gear)
 trimChanged=player:GetAttributeChangedSignal("DropTrim"):Connect(gear)
 spawned=player.CharacterAdded:Connect(ready)
 if player.Character then task.defer(ready,player.Character) end
 run:BindToRenderStep("MenuBackdrop",Enum.RenderPriority.Camera.Value+2,render)
end
function B.stop()
 if not demo then return end
 run:UnbindFromRenderStep("MenuBackdrop")
 connection:Disconnect()
 spawned:Disconnect()
 badgeChanged:Disconnect()
 trimChanged:Disconnect()
 demo:Destroy()
 demo,avatar,cast,scene=nil,nil,nil,nil
 local cam=workspace.CurrentCamera
 cam.CameraType,cam.CFrame,cam.Focus,cam.FieldOfView=table.unpack(original)
end
return B
