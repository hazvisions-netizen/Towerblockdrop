-- Client-only cosmetic response. The caller supplies the server-resolved layer outcome.
local TweenService=game:GetService("TweenService")
local Debris=game:GetService("Debris")

local folder=workspace:FindFirstChild("DropImpactFX")
if not folder then
 folder=Instance.new("Folder")
 folder.Name="DropImpactFX"
 folder.Parent=workspace
end

local CAP=48
local live=0
local FX={}
local lastRing={}
local materials={
 Wood={Color3.fromRGB(239,161,83),Enum.Material.Wood},
 Bamboo={Color3.fromRGB(143,209,107),Enum.Material.Wood},
 Brick={Color3.fromRGB(228,92,66),Enum.Material.Brick},
 Rubber={Color3.fromRGB(56,214,179),Enum.Material.SmoothPlastic},
 Concrete={Color3.fromRGB(218,212,198),Enum.Material.Concrete},
 Steel={Color3.fromRGB(231,174,65),Enum.Material.Metal},
}
local spreads={3.4,7.8,5.2,4.1,6.4,3.0}

local function randomFor(origin,material,objectId,broken)
 local key=0
 for i=1,#material do key+=string.byte(material,i)*i end
 local seed=math.floor(math.abs(origin.X*31+origin.Z*17))+objectId*101+key+(broken and 7 or 0)
 local state=math.max(1,seed%2147483647)
 return function()
  state=(state*48271)%2147483647
  return state/2147483647
 end
end

local function piece(position,size,color,material,shape,rotation)
 if live>=CAP then return end
 local p=Instance.new("Part")
 p.Name="ImpactAccent"
 p.Anchored=true
 p.CanCollide=false
 p.CanTouch=false
 p.CanQuery=false
 p.CastShadow=false
 p.Shape=shape or Enum.PartType.Block
 p.Size=size
 p.Color=color
 p.Material=material
 p.CFrame=CFrame.new(position)*(rotation or CFrame.identity)
 p.Parent=folder
 live+=1
 p.Destroying:Connect(function() live=math.max(0,live-1) end)
 return p
end

local function fade(p,destination,size,duration,style)
 if not p then return end
 Debris:AddItem(p,duration+.1)
 TweenService:Create(p,TweenInfo.new(duration,style or Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
  CFrame=destination,
  Size=size,
  Transparency=1,
 }):Play()
end

local function direction(angle)
 return Vector3.new(math.cos(angle),0,math.sin(angle))
end

local function ring(origin,color,radius,reduced)
 local count=if reduced then 3 else 4
 local startRadius=radius*.5
 for i=1,count do
  local angle=(i/count)*math.pi*2
  local dir=direction(angle)
  local p=piece(origin+dir*startRadius+Vector3.new(0,.1,0),Vector3.new(.1,.07,.48),color,Enum.Material.Neon)
  fade(p,CFrame.new(origin+dir*radius+Vector3.new(0,.16,0))*CFrame.Angles(0,-angle,0),
   Vector3.new(.045,.035,.8),.22)
 end
end

local function dust(origin,color,random,reduced)
 local count=if reduced then 1 else 3
 for i=1,count do
  local offset=Vector3.new((random()-.5)*9,.15,(random()-.5)*7)
  local p=piece(origin+offset,Vector3.new(.18,.14,.18),color,Enum.Material.SmoothPlastic,Enum.PartType.Ball)
  local diameter=if reduced then 1 else 2.6
  fade(p,CFrame.new(origin+offset+Vector3.new(0,.42,0)),Vector3.new(diameter,.5,diameter),.38)
 end
end

function FX.burst(origin,material,objectId,broken,reduced)
 if typeof(origin)~="Vector3" then return end
 local spec=materials[material]
 if not spec then return end
 objectId=math.clamp(tonumber(objectId) or 1,1,6)
 local random=randomFor(origin,material,objectId,broken)
 local spread=spreads[objectId]
 local accent=spec[1]

 local area=math.floor(origin.X+.5)..":"..math.floor(origin.Z+.5)
 local now=os.clock()
 if now-(lastRing[area] or -10)>=.55 then
  lastRing[area]=now
  ring(origin,accent,spread*(if objectId==2 then 1.45 else 1.05),reduced)
 end

 local amount=if reduced then 1 elseif broken then (if objectId==2 then 8 elseif objectId==3 or objectId==4 then 4 else 6) else (if objectId==2 then 4 else 3)
 if material=="Rubber" then
  local squash=piece(origin+Vector3.new(0,.11,0),Vector3.new(5,.4,5),accent,Enum.Material.SmoothPlastic,Enum.PartType.Ball)
  if squash then
   local first=TweenService:Create(squash,TweenInfo.new(.07,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
    Size=Vector3.new(8,.18,7),
   })
   first.Completed:Connect(function(playback)
    if playback~=Enum.PlaybackState.Completed or not squash.Parent then return end
    fade(squash,CFrame.new(origin+Vector3.new(0,.16,0)),Vector3.new(.62,.28,.62),.2,Enum.EasingStyle.Back)
   end)
   first:Play()
  end
 end

 for i=1,amount do
  local angle=random()*math.pi*2
  local dir=direction(angle)
  local radius=spread*(1+random()*.65)
  local rise
  if objectId==1 then rise=.45+random()*.5
  elseif objectId==2 then rise=.2+random()*.48
  else rise=.12+random()*.23 end
  local destination=origin+dir*radius+Vector3.new(0,rise,0)
  local start=origin+dir*spread*.55+Vector3.new(0,.08,0)
  local size,color,kind
  local duration=.28+random()*.1

 if material=="Wood" or material=="Bamboo" then
   size=Vector3.new(.075,.52+random()*.3,.075)
   color=spec[1]
   kind=spec[2]
  if objectId==3 or objectId==4 then duration=.21 end
  elseif material=="Brick" then
   size=Vector3.new(.18+random()*.1,.14+random()*.08,.16+random()*.1)
   color=spec[1]
   kind=spec[2]
  if objectId==3 or objectId==4 then destination=origin+dir*(radius*.55)+Vector3.new(0,.1,0) end
  elseif material=="Concrete" then
   size=Vector3.new(.23+random()*.13,.18+random()*.1,.2+random()*.12)
   color=spec[1]
   kind=spec[2]
   destination=origin+dir*radius+Vector3.new(0,.1+random()*.17,0)
   duration=.34+random()*.1
 elseif material=="Steel" then
   size=Vector3.new(.045,.27+random()*.14,.045)
   color=Color3.fromRGB(255,204,102)
   kind=Enum.Material.Neon
   duration=.19
   destination=origin+dir*(radius*.78)+Vector3.new(0,.2+random()*.32,0)
  else
   size=Vector3.new(.13,.14,.13)
   color=accent
   kind=spec[2]
   destination=origin+dir*(radius*.7)+Vector3.new(0,.18,0)
  end

  size*=({1.1,1.55,2.4,1.85,1.7,1.3})[objectId]
  if objectId==2 then
   destination+=Vector3.new(dir.X*2,0,0)
   start+=Vector3.new(dir.X*1.4,0,0)
  elseif objectId==3 then
   start+=Vector3.new(0,.28,0)
  elseif objectId==4 then
   start+=Vector3.new(0,.12,0)
  end
  local rot=CFrame.Angles(random()*.25,angle,random()*.35)
  local shape=if material=="Bamboo" then Enum.PartType.Cylinder elseif i%2==0 then Enum.PartType.Wedge else Enum.PartType.Block
  local p=piece(start,size,color,kind,shape,rot)
  local targetRotation=if material=="Wood" or material=="Steel" then rot*CFrame.Angles(.3,0,.24) else rot
  if p and broken and not reduced then
   local arc=TweenService:Create(p,TweenInfo.new(duration*.55,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
    CFrame=CFrame.new(start:Lerp(destination,.65)+Vector3.new(0,1.2+random()*1.5,0))*targetRotation
   })
   arc.Completed:Once(function()
    if p.Parent then fade(p,CFrame.new(destination-Vector3.new(0,3,0))*targetRotation,size*.5,duration,Enum.EasingStyle.Linear) end
   end)
   arc:Play()
  else
   fade(p,CFrame.new(destination)*targetRotation,size*.2,duration)
  end
 end

 if material=="Brick" or material=="Concrete" or material=="Bamboo" then
  local tint=if material=="Brick" then Color3.fromRGB(220,151,123) else Color3.fromRGB(196,191,181)
  dust(origin,tint,random,reduced)
 end

 if broken and (material=="Steel" or material=="Concrete") and not reduced then
  for i=1,2 do
   local angle=random()*math.pi*2
   local dir=direction(angle)
   local start=origin+dir*2+Vector3.new(0,.22,0)
   local p=piece(start,Vector3.new(.035,.035,.3),Color3.fromRGB(255,226,145),Enum.Material.Neon)
   fade(p,CFrame.new(start+dir*5+Vector3.new(0,.27,0))*CFrame.Angles(0,-angle,0),
    Vector3.new(.02,.02,.04),.14)
  end
 end

end

function FX.clear()
 for _,p in folder:GetChildren() do p:Destroy() end
 table.clear(lastRing)
end

return FX
