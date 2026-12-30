-- Local only. One pool slot per plot, independent of floor count and camera.
local RunService=game:GetService("RunService")
local materials=require(script.Parent.Materials)
local V=Vector3.new
local FX={}
local folder=Instance.new("Folder")
folder.Name="DropImpactFX"
folder.Parent=workspace

-- Width, crown height, spin, dust size, chips. Preserve DA-082's radial
-- sofa throw and tight .16 launch radius, even on angled outer plots.
local payload={
 {7,5,8,4,7},     -- ball: skipping fan
 {11,3,4,5,8},    -- sofa: broad sideways spray
 {8,8,6,6,8},     -- anvil: high fracture crown
 {9,2,3,7,6},     -- safe: low pressure wave
 {10,1.6,2,5,3},  -- mattress: drifting puff
 {6,7,10,3,5},    -- kettlebell: narrow spinning jet
}
local shape=Enum.PartType
local pieces={
 Wood={shape.Block,V(3.7,.88,1.3),-.65},
 Bamboo={shape.Cylinder,V(4,1,1),-.5},
 Brick={shape.Block,V(2.6,1.3,1.5),.1},
 Rubber={shape.Ball,V(1.9,1.9,1.9),0},
 Concrete={shape.Wedge,V(2.45,1.85,1.75),.25},
 Steel={shape.Block,V(2.9,.88,1.95),-.35},
}

local function part(name)
 local p=Instance.new("Part")
 p.Name=name
 p.Anchored=true
 p.CanCollide=false
 p.CanQuery=false
 p.CanTouch=false
 p.CastShadow=false
 p.Transparency=1
 p.Size=V(.2,.2,.2)
 p.Parent=folder
 return p
end

local function emitter(host,name,texture,life)
 local e=Instance.new("ParticleEmitter")
 e.Name=name
 e.Enabled=false
 e.Rate=0
 e.Texture="rbxasset://textures/particles/"..texture
 e.Lifetime=NumberRange.new(life)
 e.SpreadAngle=Vector2.new(80,80)
 e.LightInfluence=.15
 e.Parent=host
 return e
end

local pool={}
local function newSlot()
 local host=part("Contact")
 local dust=emitter(host,"Dust","smoke_main.dds",1.6)
 dust.Rotation=NumberRange.new(-180,180)
 dust.RotSpeed=NumberRange.new(-35,35)
 dust.Transparency=NumberSequence.new({
  NumberSequenceKeypoint.new(0,.24),NumberSequenceKeypoint.new(.67,.46),NumberSequenceKeypoint.new(1,1)})
 local chips=emitter(host,"Splinters","SquareParticle.png",1.12)
 chips.RotSpeed=NumberRange.new(-300,300)
 chips.Acceleration=V(0,-35,0)
 chips.Size=NumberSequence.new(.86,.25)
 chips.Transparency=NumberSequence.new(0,.85)
 local sparks=emitter(host,"Sparks","SquareParticle.png",.65)
 sparks.Color=ColorSequence.new(Color3.fromRGB(255,250,182),Color3.fromRGB(255,126,24))
 sparks.LightEmission=1
 sparks.Orientation=Enum.ParticleOrientation.VelocityParallel
 sparks.Squash=NumberSequence.new(-.8)
 sparks.Size=NumberSequence.new(.8,.06)
 sparks.Speed=NumberRange.new(13,25)
 sparks.Acceleration=V(0,-40,0)
 local slot={host=host,dust=dust,chips=chips,sparks=sparks,parts={}}
 for i=1,3 do slot.parts[i]=part("ImpactAccent") end
 table.insert(pool,slot)
 return slot
end

local angles={.2,2.96,4.65}
local active={}
local connection
local function animate(dt)
 for p,a in active do
  a.age+=dt
  local t=math.min(1,a.age/a.life)
  local flight=1-(1-t)^2
  local lift=4*t*(1-t)*a.height
  if a.bounce then lift=math.abs(math.sin(t*5.5))*(1-t)*a.height*1.6 end
  local pos=a.start+a.throw*flight+V(0,lift,0)
  p.CFrame=CFrame.new(pos)*CFrame.Angles(t*a.spin,a.angle,a.angle+t*a.spin*.6)
  p.Transparency=math.clamp((t-.72)/.28,0,1)
  if t>=1 then active[p]=nil end
 end
 if not next(active) then connection:Disconnect() connection=nil end
end

local function clear(slot)
 slot.dust:Clear()
 slot.chips:Clear()
 slot.sparks:Clear()
 for _,p in slot.parts do
  active[p]=nil
  p.Transparency=1
 end
 slot.untilTime=0
end

function FX.burst(origin,material,objectId,broken,reduced)
 local spec=pieces[material]
 if not spec or typeof(origin)~="Vector3" then return end
 local key=V(origin.X,0,origin.Z)
 local slot
 for _,s in pool do
  if s.key==key then slot=s break end
  if not s.key then slot=s end
 end
 if reduced then
  if slot and slot.key==key then clear(slot) end
  return
 end
 if not slot then
  if #pool>=6 then return end
  slot=newSlot()
 end
 slot.key=key
 -- Keep the first burst readable through rapid .34s layer hits. Clear
 -- before reusing any emitter so even a stalled frame cannot stack bursts.
 local now=os.clock()
 if now<(slot.untilTime or 0) then return end
 clear(slot)
 slot.untilTime=now+1.6
 local hit=payload[objectId] or payload[1]
 local color=Color3.fromHex(materials[material].color)
 local force=if broken then 1 else .8
 local width,height=math.max(7.8,hit[1]*force),hit[2]*force
 -- Keep soft puffs in front of the roof lip on an intact stack.
 slot.host.Position=origin+V(0,.45,4.6)
 local dust=slot.dust
 dust.Color=ColorSequence.new(color:Lerp(Color3.new(1,1,1),.42))
 dust.Size=NumberSequence.new(hit[4]*.78,hit[4]*1.65)
 dust.Speed=NumberRange.new(3,6)
 dust:Emit(if material=="Rubber" then 1 else 4)
 local chips=slot.chips
 chips.Color=ColorSequence.new(color)
 chips.Squash=NumberSequence.new(spec[3])
 chips.Speed=NumberRange.new(7,8+height*1.4)
 chips:Emit(if broken then hit[5] else 3)
 if material=="Steel" or (material=="Concrete" and broken) then slot.sparks:Emit(4) end

 for i=1,if broken then 3 else 2 do
  local p=slot.parts[i]
  local angle=angles[i]+objectId*.025
  local dir=V(math.cos(angle),0,math.sin(angle))
  local start=width*.16+(if objectId==2 then 1.4 else 0)
  p.Color=if i==2 then color:Lerp(Color3.new(1,1,1),.24) else color
  p.Material=Enum.Material[materials[material].surface]
  p.Shape=spec[1]
  p.Size=spec[2]*force*(1.15-i*.08)
  active[p]={age=0,life=1.24+i*.09,start=origin+dir*start+V(0,.4,2),
   throw=dir*(width-start)-V(0,if broken then math.min(7,origin.Y-7) else 2,0),
   height=height*(.8+i*.1),spin=hit[3]*(if i==2 then -1 else 1),
   angle=angle,bounce=material=="Rubber" or objectId==1}
 end
 if not connection then connection=RunService.Heartbeat:Connect(animate) end
end

function FX.clear()
 for _,slot in pool do
  clear(slot)
  slot.key=nil
 end
 if connection then connection:Disconnect() connection=nil end
end

return FX
