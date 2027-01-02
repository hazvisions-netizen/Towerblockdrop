-- Local show. Nothing is simulated, tagged as a real bay or added to Lighting.
local F=script.Parent
local models,S,impact=require(F.Models),require(F.Style),require(F.Impact)
local player=game.Players.LocalPlayer
local run=game.RunService
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local spot=V(0,10,12)
local order={2,3,1,5,4,6}
local sizes={2.15,1.61,1.92,2.34,1.62,2.12}
local cues={tick={9125819208,.26},fall={9120724273,.5},hit={9116488438,.82},wood={9120805690,.54},clunk={9116541162,.72}}
local demo,cast,scene,avatar,original,connection,spawned,badgeChanged,trimChanged
local B={}
local page
function B.panel(on)
 page=on
 if demo then
  demo.Parent=if on then nil else workspace
  for _,s in demo:GetChildren() do if s:IsA("Sound") then s:Destroy() end end
 end
end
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
   if v.Name:find("Shoulder") or v.Name=="Neck" or v.Name=="Waist" then joints[v]=if v:IsA("Motor6D") then v.C0.Rotation else v.Attachment0.CFrame.Rotation end
  end
 end
 m.Name="Presenter"
 m.PrimaryPart=root
 if avatar then avatar.model:Destroy() end
 avatar={model=m,joints=joints,height=math.max(2.25,math.abs(root.Position.Y-m.Head.Position.Y)+m.Head.Size.Y*.5)}
 local key=Instance.new("Attachment",root)
 key.Position=V(2,3,-4)
 local lamp=Instance.new("PointLight",key)
 avatar.lamp=lamp lamp.Brightness=1.7 lamp.Range=9 lamp.Color=S.white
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
 local bounds,size=m:GetBoundingBox()
 avatar.height=math.clamp(bounds.Y+size.Y/2-root.Position.Y,avatar.height,4.6)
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
 local e=Instance.new("ParticleEmitter",anchor)
 e.Rate=0
 e.Texture=if cloud then "rbxassetid://138960279916455" else "rbxassetid://114421421912204"
 e.Color=if cloud then ColorSequence.new(S.white,scene.tint:Lerp(S.white,.51)) else ColorSequence.new(S.yellow,S.hot[1])
 if candy then e.Color=ColorSequence.new(S.green,S.red) end
 e.Lifetime=if cloud then NumberRange.new(1.3,2.35) else NumberRange.new(.4,.98)
 e.Size=if cloud then NumberSequence.new(6,19) else NumberSequence.new(2.1,0)
 e.LightEmission=if cloud then .13 else .92
 e.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(.35,if cloud then .27 else 0),NumberSequenceKeypoint.new(1,1)})
 e.SpreadAngle=Vector2.new(105,105)
 e.Speed=if cloud then NumberRange.new(6,17) else NumberRange.new(22,44)
 e.Drag=if cloud then 2 else .6
 e.Acceleration=V(0,if cloud then 3 else -42,0)
 e.RotSpeed=NumberRange.new(-100,100)
 e:Emit(if cloud then 17 else 25)
 return e
end
local function begin(index)
 cast:ClearAllChildren()
 local id=order[index]
 local pay=models.payload(id)
 pay:ScaleTo(sizes[id])
 prepare(pay)
 local floorList={}
 local kind=({"Wood","Brick","Concrete","Bamboo","Steel","Rubber"})[index]
 for i=1,4 do
  local floor=models.floor(spot+V(0,(i-1)*4,0),i,kind)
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
 scene={tint=Color3.fromHex(require(F.Materials)[kind].color),index=index,pay=pay,floors=floorList,bulbs=bulbs,light=light,age=0,step=0,broken=0}
end
local function smash(i)
 local center=spot+V(0,i*4,0)
 local rng=Random.new(i+scene.index*33)
 cue(if i==1 then "clunk" else "wood")
 burst(center,true)
 burst(center,false)
 if i==1 then
  for side=-1,1,2 do burst(center+V(side*7,-3,3),true) end
  local smoke=burst(spot+V(2,2,0),true)
  smoke.Size=NumberSequence.new(2,6)
  smoke.Speed=NumberRange.new(2,4)
  smoke.Rate=5
 end
 for j,p in scene.floors[i]:GetChildren() do
  if not p:IsA("BasePart") then continue end
  local start=p.CFrame
  local dx=rng:NextNumber(-10,10)
  local dz=rng:NextNumber(-6,6)
  local y=.5+(1-math.abs(dx)/10)*rng:NextNumber(1,4)
  if p.Size.Z>8 then p.Size=V(p.Size.X,p.Size.Y,5) end
  local target=C(spot+V(dx,y,dz))*A(rng:NextNumber(-.55,.55),rng:NextNumber(-3,3),math.pi*.46)
  local peak=start.Position+V(dx*1.45,rng:NextNumber(7,21),dz*1.8)
  table.insert(scene.bits,{p,start,peak,target,rng:NextNumber(.9,1.59),scene.age})
 end
 -- Two pieces per deck head straight for distinct lanes in the uncovered half.
 for j=1,2 do
  local lane=(i-1)*2+j
  local p=prop("Splinter",center,V(1.68,1.15,if scene.index==1 or scene.index==4 then 4.6 else 2.5),scene.tint)
  table.insert(scene.bits,{p,p.CFrame,nil,nil,.88+j*.23,scene.age,lane})
 end
end
local function pulse(t,center,width)
 return math.exp(-((t-center)/width)^2)
end
local function act(cam,aspect,t,flash)
 if not avatar then return end
 local calm=impact.reduced
 local jump=pulse(t,.17,.13)
 local duck=pulse(t,.62,.31)
 local finish=pulse(t,2.36,.81)
 local point=if scene.index%3==2 then finish else 0
 local laugh=if scene.index%3==0 then finish else 0
 local cheer=finish-point-laugh
 local look=pulse(t,-.91,.43)+pulse(t,1.29,.38)+point
 local sway=if calm then 0 else math.sin(t*3)
 local lift=if calm then 0 else math.sin(t*5)*.018
 local d=avatar.height/(.72*math.min(.317,aspect*.18))
 local x=.603+.009*sway
 local y=.772+.11*duck-.129*jump-.046*cheer+lift-.024*laugh*math.sin(t*18)
 avatar.lamp.Brightness=1.7+flash*9
 avatar.model:PivotTo(cam*C((x-.5)*aspect*d*.72,(.5-y)*d*.72,-d)*A(-.08+.47*duck-.19*laugh,math.pi+.44+.34*look+.09*sway,.085*sway-.13*jump))
 for joint,rest in avatar.joints do
  local pose
  if joint.Name=="Neck" then
   pose=A(.39*look-.37*duck+.15*cheer+.25*laugh+lift,-.35+.56*look,.08*sway)
  elseif joint.Name=="Waist" then
   pose=A(-.18*duck+lift,.08*sway,.055*sway)
  else
   local sign=if joint.Name:find("Right") then 1 else -1
   local reach=if sign==-1 then point else 0
   pose=A(.15+duck*1.42+jump*.39+reach*.86+laugh*.91+lift,0,
    sign*(.19+cheer*1.92+duck*2.6+jump*1.19+reach*1.53+lift*4))
  end
  joint.Transform=rest:Inverse()*pose*rest
 end
end
local function gear()
 if avatar and avatar.badge then avatar.badge.Enabled=player:GetAttribute("DropBadge")==true end
 if cast then cast.Trim.Color=if player:GetAttribute("DropTrim") then S.green else S.yellow end
end
local function render(dt)
 local cam=workspace.CurrentCamera
 if not cam or cam.ViewportSize.Y<2 then return end
 cam.CameraType=Enum.CameraType.Scriptable
 cam.FieldOfView=39.6
 if page then
  cam.CFrame=CFrame.lookAt(V(16,12,55),V(0,21,0))
  cam.Focus=C(spot)
  return
 end
 local quiet=impact.reduced
 if quiet and (scene.age>0 or scene.index~=1) then begin(1) end
 if not quiet then scene.age+=dt end
 if scene.age>=5.43 then begin(scene.index%#order+1) end
 local a=scene.age
 local t=a-1.97
 local aspect=cam.ViewportSize.X/cam.ViewportSize.Y
 local angle=(scene.index-1)%3+1
 local yaw=({-.36,1.23,-.69})[angle]+math.sin(a*.85)*.085
 local pitch=({.05,-.32,-.94})[angle]
 local axes=A(0,yaw,0)*A(pitch,0,0)
 local settle=math.clamp((t-.09)/1.19,0,1)
 settle=settle*settle*(3-2*settle)
 local punch=if t<.09 then 0 else pulse(t,.19,.095)
 local z=math.max(79,112/aspect)+angle*1.3-a*.52-settle*23-punch*6
 local frame=C(spot)*axes*C(-.288*aspect*z*.72,((if angle==3 then .103 else .214)-settle*(if angle==3 then .062 else .135))*z*.72,z)*A(.019*punch,0,.028*punch)
 cam.CFrame=frame
 cam.Focus=C(spot)
 local flash=if t<0 then 0 else math.max(0,1-t*5)
 act(frame,aspect,t,flash)
 local tick=math.clamp(math.floor((a-.15)/.47)+1,0,3)
 if tick>scene.step then
  scene.step=tick
  cue("tick")
  scene.bulbs[tick].Color=S.yellow
  scene.light.Brightness=1.8
 end
 if a>=1.5 and not scene.bits then
  scene.bits={}
  for _,v in scene.bulbs do v.Color=S.black end
  cue("fall")
 end
 local id=order[scene.index]
 local f=math.clamp((a-1.5)/.47,0,1)
 local travel=math.clamp((t-.115)/.69,0,1)
 local bounce=math.clamp((t-.805)/.91,0,1)
 local arc=4*bounce*(1-bounce)
 local height=({2,7,.83,2.7,4,3})[id]
 local y=if t<0 then 19-3*f*f else 16-13.25*travel+height*arc
 local roll=if id==1 then -1.53*bounce elseif id==5 then .93*arc else .19*arc
 local x=if id==1 then -4+9*bounce elseif id==3 then 0 else -2+3*bounce
 local tilt=if id==2 then .39*(1-travel)-.32*arc elseif id==5 then .42*(1-travel)+.34*arc else 0
 local rot=A(0,yaw-.28,0)*A(tilt,0,roll+.085*travel)
 local pos=spot+axes.RightVector*x+V(0,y,0)
 if id==1 then
  local mid=V(0,2*sizes[id],0)
  pos+=mid-rot*mid
 end
 scene.pay:PivotTo(C(pos)*rot)
 if t<0 then return end
 if not scene.hit then
  scene.hit=true
  cue("hit")
  for _,p in scene.bulbs do p.Transparency=1 end
  burst(spot+V(0,16,3),false,player:GetAttribute("DropBurst"))
 end
 scene.light.Range=29
 scene.light.Brightness=flash*19
 while scene.broken<4 and t>=.115+scene.broken*.18 do
  smash(4-scene.broken)
  scene.broken+=1
 end
 for j=#scene.bits,1,-1 do
  local bit=scene.bits[j]
  local k=math.min(1,(a-bit[6])/bit[5])
  local start=bit[2]
  if bit[7] then
   local lane=bit[7]
   local d=z*(1-k)+3
   local side=.30+math.sin(lane*3.81)*.116
   local up=.33*math.sin(lane*1.6)
   local pos=frame*V(side*aspect*.72*d,(up+.22*math.sin(k*math.pi))*.72*d,-d)
   bit[1].CFrame=C(start.Position:Lerp(pos,math.min(1,2*k)))*A(k*8,lane,k*6)
   if k>.85 then bit[1].Transparency=(k-.85)/.15 end
   if k==1 then bit[1]:Destroy() end
  else
   local pos=start.Position:Lerp(bit[3],k):Lerp(bit[3]:Lerp(bit[4].Position,k),k)
   bit[1].CFrame=C(pos)*start.Rotation:Lerp(bit[4].Rotation,k)*A(k*math.pi*2,0,0)
  end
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
