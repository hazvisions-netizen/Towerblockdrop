local TweenService=game:GetService("TweenService")
local Debris=game:GetService("Debris")

local folder=workspace:FindFirstChild("DropImpactFX")
if not folder then
 folder=Instance.new("Folder")
 folder.Name="DropImpactFX"
 folder.Parent=workspace
end

local cap=48
local module={}

local palette={
 Wood={Color3.fromRGB(239,161,83),Enum.Material.Wood},
 Brick={Color3.fromRGB(228,92,66),Enum.Material.Brick},
 Rubber={Color3.fromRGB(56,214,179),Enum.Material.SmoothPlastic},
 Concrete={Color3.fromRGB(218,212,198),Enum.Material.Concrete},
 Steel={Color3.fromRGB(231,174,65),Enum.Material.Metal},
}

local function fragment(origin,size,color,material,shape,target,sizeTo,lifetime,transparency,rotation)
 if #folder:GetChildren()>=cap then return end
 local p=Instance.new("Part")
 p.Name="CosmeticImpact"
 p.Anchored=true
 p.CanCollide=false
 p.CanTouch=false
 p.CanQuery=false
 p.CastShadow=false
 p.Shape=shape or Enum.PartType.Block
 p.Size=size
 p.Color=color
 p.Material=material
 p.Transparency=transparency or 0
 p.CFrame=CFrame.new(origin)*(rotation or CFrame.identity)
 p.Parent=folder

 Debris:AddItem(p,lifetime+.08)
 TweenService:Create(p,TweenInfo.new(lifetime,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
  CFrame=CFrame.new(target)*(rotation or CFrame.identity),
  Size=sizeTo,
  Transparency=1,
 }):Play()
 return p
end

local function rng(seed)
 local state=math.max(1,math.floor(seed)%2147483647)
 return function()
  state=(state*48271)%2147483647
  return state/2147483647
 end
end

function module.burst(origin,material,objectId,broken,reduced)
 if typeof(origin)~="Vector3" then return end
 local spec=palette[material]
 if not spec then return end
 objectId=math.clamp(tonumber(objectId) or 1,1,3)
 local random=rng(math.floor(math.abs(origin.X*31+origin.Z*17))+objectId*101+(broken and 7 or 0))
 local spread=({7,10,8})[objectId]
 local amount=if reduced then 2 elseif broken then 8 else 4
 -- A short interrupted pressure wave leaves the point of contact visible.
 if broken and not reduced then
  for k=1,10 do
   local angle=k*math.pi*.2
   local dir=Vector3.new(math.cos(angle),0,math.sin(angle))
   local reach=if objectId==2 then 12 else 9
   local a=origin+dir*2+Vector3.new(0,.32,0)
   local b=origin+dir*reach+Vector3.new(0,.58,0)
   local rotation=CFrame.lookAt(Vector3.zero,dir)*CFrame.Angles(0,math.pi/2,0)
   fragment(a,Vector3.new(.14,.16,1.5),Color3.fromRGB(255,236,189),Enum.Material.Neon,Enum.PartType.Block,b,Vector3.new(.1,.06,3.5),.26,.25,rotation)
  end
 end

 fragment(origin,Vector3.new(.22,.08,.22),spec[1],Enum.Material.Neon,Enum.PartType.Ball,
  origin+Vector3.new(0,.18,0),Vector3.new(1.2,.12,1.2),.16,.12)

 if material=="Rubber" then
  fragment(origin+Vector3.new(0,.12,5),Vector3.new(10,.18,3),spec[1],Enum.Material.SmoothPlastic,Enum.PartType.Ball,
   origin+Vector3.new(0,1.2,6),Vector3.new(7,1.2,1.6),.29,.08)

 end

 local count=amount
 if material=="Wood" then count+=1 end
 if material=="Steel" then count=if reduced then 2 else 10 end
 for i=1,count do
  local angle=i*2.4+random()*.55
  local radius=spread*(.86+random()*.55)
  local rise=if material=="Brick" or material=="Concrete" then .48+random()*.7 else .3+random()*.62
  local start=origin+Vector3.new(math.cos(angle)*.18,.08,math.sin(angle)*.18)
  local finish=origin+Vector3.new(math.cos(angle)*radius,rise,math.sin(angle)*radius)
  local size
  local color,mat=spec[1],spec[2]
  if material=="Wood" then
   size=Vector3.new(.07+random()*.04,.55+random()*.38,.07)
  elseif material=="Brick" then
   size=Vector3.new(.18+random()*.14,.14+random()*.12,.16+random()*.12)
  elseif material=="Concrete" then
   size=Vector3.new(.24+random()*.2,.2+random()*.16,.22+random()*.18)
  elseif material=="Steel" then
   size=Vector3.new(.045,.3+random()*.3,.045)
   color=Color3.fromRGB(255,208,96)
   mat=Enum.Material.Neon
  else
   size=Vector3.new(.2,.2,.2)
  end
  size*=if material=="Steel" then 4 else 3
  local p=fragment(start+Vector3.new(math.cos(angle)*4,0,math.sin(angle)*4),size,color,mat,Enum.PartType.Block,finish+Vector3.new(0,random()*5,0),size*.32,.34+random()*.2)
  if p and (material=="Wood" or material=="Steel") then
   p.CFrame*=CFrame.Angles(random()*.45,0,angle)
  end
 end

 if material=="Brick" or material=="Concrete" then
  local dustColor=if material=="Brick" then Color3.fromRGB(221,153,125) else Color3.fromRGB(205,199,184)
  local dust=if reduced then 1 else 4
  for i=1,dust do
   local jitter=Vector3.new((-1)^i*(i+1),.25,5)
   local diameter=(if material=="Concrete" then 4.5 else 3)*(if reduced then .72 else 1)
   fragment(origin+jitter,Vector3.new(.24,.18,.24),dustColor,Enum.Material.SmoothPlastic,Enum.PartType.Ball,
    origin+jitter+Vector3.new((-1)^i*3,1.7,1),Vector3.new(diameter,2.4,diameter),.52,.33)
  end
 end

 if broken and (material=="Concrete" or material=="Steel") and not reduced then
  local countStress=if material=="Steel" then 3 else 2
  for i=1,countStress do
   local a=random()*math.pi*2
   local edge=origin+Vector3.new(math.cos(a)*5,.16,6.4)
   local endp=edge+Vector3.new(math.cos(a)*.48,.16,math.sin(a)*.48)
   fragment(edge,Vector3.new(.1,.15,1.8),
    if material=="Steel" then Color3.fromRGB(255,194,72) else Color3.fromRGB(128,119,108),
    if material=="Steel" then Enum.Material.Neon else Enum.Material.Concrete,Enum.PartType.Block,
    endp,Vector3.new(.025,.025,.12),.19)
  end
 end
end

function module.clear()
 for _,p in folder:GetChildren() do p:Destroy() end
end

return module
