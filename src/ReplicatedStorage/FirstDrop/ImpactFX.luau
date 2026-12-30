local Light=require(script.Parent.DropLight)
local textures={
 sparkline="rbxassetid://94289927069119",rush="rbxassetid://94289927069119",
 core="rbxassetid://80301608569961",flare="rbxassetid://115009026882141",
 fire="rbxassetid://94216350777907",smoke="rbxassetid://138960279916455",
 ember="rbxassetid://114421421912204",ash="rbxassetid://114421421912204",
 wave="rbxassetid://89583946893864",fracture="rbxassetid://120866884010079",
 dustIn="rbxassetid://102986700748038",
 dust="rbxasset://textures/particles/smoke_main.dds",
 fleck="rbxasset://textures/particles/SquareParticle.png",
 spark="rbxasset://textures/particles/SquareParticle.png",
 feather="rbxasset://textures/particles/SquareParticle.png",
}
task.spawn(function()
 local ids={}
 for _,id in textures do table.insert(ids,id) end
 game.ContentProvider:PreloadAsync(ids)
end)
local Words=require(script.Parent.ImpactWords)
-- Local only. One pool slot per plot, independent of floor count and camera.
local RunService=game:GetService("RunService")
local materials=require(script.Parent.Materials)
local V=Vector3.new
local FX={}
local folder=Instance.new("Folder")
folder.Name="DropImpactFX"
folder.Parent=workspace

-- Spread, lift and tumble.
local payload={
 {7,5,8},     -- ball: skipping fan
 {11,3,4},    -- sofa: broad sideways spray
 {8,8,6},     -- anvil: high fracture crown
 {9,2,3},     -- safe: low pressure wave
 {10,1.6,2},  -- mattress: drifting puff
 {6,7,10},    -- kettlebell: narrow spinning jet
}
local shape=Enum.PartType
local pieces={
 Wood={shape.Block,V(3.7,.88,1.3)},
 Bamboo={shape.Cylinder,V(4,1,1)},
 Brick={shape.Block,V(2.6,1.3,1.5)},
 Rubber={shape.Ball,V(1.9,1.9,1.9)},
 Concrete={shape.Wedge,V(2.45,1.85,1.75)},
 Steel={shape.Block,V(2.9,.88,1.95)},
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
 e.Texture=texture
 e.Lifetime=NumberRange.new(life)
 e.SpreadAngle=Vector2.new(80,80)
 e.LightInfluence=.15
 e.Parent=host
 return e
end

local neon=Enum.Material.Neon
local gold=Color3.fromRGB(255,184,15)
local white=Color3.fromRGB(255,251,221)
local mint=Color3.fromRGB(34,255,214)
local purple=Color3.fromRGB(157,71,255)
local up=V(0,1,0)
local turn=CFrame.Angles
local at=CFrame.new
local tau=2*math.pi
local pool,active,history={},{},{}
local target,connection

-- Two alternating waves per plot. Each owns its own parts and emitter hosts.
local function stop(w)
 for _,p in w.parts do p.Transparency=1 end
 for _,e in w.spray do e:Clear() end
 for k,a in w do if type(k)=="string" and typeof(a)=="Instance" and a:FindFirstChild("BillboardGui") then a.BillboardGui.Enabled=false end end
 if w.wave then w.wave.SurfaceGui.Enabled=false end
 if w.fracture then w.fracture.SurfaceGui.Enabled=false end
 active[w]=nil
end
local function animate(dt)
 for w in active do
  w.age+=dt
  if w.age>=w.life then stop(w)
  else for _,draw in w.draw do draw(w.age) end end
 end
 if not next(active) then connection:Disconnect() connection=nil end
end
local function start(slot,index,life)
 local w=slot[index]
 if not w then
  w={parts={},spray={},draw={}}
  slot[index]=w
 else
  stop(w)
  table.clear(w.draw)
 end
 w.age=0
 w.life=life
 active[w]=true
 if not connection then connection=RunService.Heartbeat:Connect(animate) end
 return w
end

-- Draw the first pose synchronously inside Impact.step on the contact frame.
local function prop(w,kind,color,surface,duration,pose)
 local i=#w.draw+1
 local p=w.parts[i]
 if not p then p=part("ImpactAccent") w.parts[i]=p end
 p.Shape=kind
 p.Material=surface
 p.Color=color
 local function draw(age)
  if age>=duration then p.Transparency=1 return end
  local t=age/duration
  local cf,size,alpha=pose(t)
  p.CFrame=cf
  p.Size=size
  p.Transparency=alpha or math.clamp((t-.68)/.32,0,1)
 end
 w.draw[i]=draw
 draw(0)
end
local function arc(w,o,kind,color,surface,size,delta,lift,spin,life,offset,bounce)
 prop(w,kind,color,surface,life,function(t)
  local y=if bounce then math.abs(math.sin(t*6))*(1-t)*1.45 else 4*t*(1-t)
  local pos=o+delta*(t*(2-t))+up*(lift*y-5*t*t)
  return at(pos)*turn(t*spin,.3+t*spin*.6,t*spin*.8)*(offset or CFrame.identity),size
 end)
end
local function ring(w,o,color,radius,thick,life,rise,count)
 for i=1,count do
  local axis=turn(0,tau*i/count,0)
  prop(w,shape.Block,color,neon,life,function(t)
   local r=radius*(.25+.75*t*(2-t))
   return at(o+up*rise*t)*axis*at(0,0,r),V(2.05*r*math.tan(math.pi/count),thick*(1-.75*t),thick),t*t
  end)
 end
end
local function line(w,a,b,width,color,life)
 local cf=CFrame.lookAt((a+b)/2,b)
 prop(w,shape.Block,color,neon,life,function(t)
  return cf,V(width*(1-t*.8),width,(a-b).Magnitude+.12)
 end)
end
local function cracks(w,base,color)
 for i=1,7 do
  local axis=at(base)*turn(0,i*tau/7,0)
  local a=axis*V(0,.19,2)
  local b=axis*V(1,.2,5)
  local c=axis*V(-.7,.2,7)
  line(w,a,b,.55,color,.65)
  line(w,b,c,.42,color,.65)
  line(w,c,axis*V(1,.21,9+i%3),.23,color,.65)
 end
end

local function spray(w,o,color,id,scale,full)
 -- Maximum per wave 7 + 7 + 10 + 8 = 32, including signature particles.
 for i=1,4 do
  local dust=i<=2
  local feather=i==3 and (id==2 or id==5)
  local e=w.spray[i]
  if not e then
   local host=part("Contact")
   e=emitter(host,"Spray",textures.fleck,if dust then .59 else .49)
   w.spray[i]=e
  end
  local side=if i==1 then -1 else 1
  e.Parent.Position=o+V(if dust then side*4.9 else 0,.5,if dust then 2 else 4)
  e.Texture=if dust then textures.dust elseif feather then textures.feather elseif i==4 then textures.spark else textures.fleck
  local tint=if dust then color:Lerp(white,.58) elseif feather then white elseif i==4 then gold else color
  e.Color=ColorSequence.new(tint)
  e.LightEmission=if i==4 then .9 else .16
  e.Size=if dust then NumberSequence.new(4*scale,10*scale) else NumberSequence.new(if feather then 1.8 else 1.2,.25)
  e.RotSpeed=NumberRange.new(-240,240)
  e.Squash=NumberSequence.new(if dust then 0 elseif i==4 then -.83 else -.5)
  e.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,.03),NumberSequenceKeypoint.new(.53,.18),NumberSequenceKeypoint.new(1,1)})
  e.Acceleration=if dust then V(side*45,5,0) else -up*48
  e.Speed=if dust then NumberRange.new(3,9) else NumberRange.new(14,32*scale)
  e:Emit(if full then ({7,7,10,8})[i] else ({2,2,3,1})[i])
 end
end
local plastic=Enum.Material.SmoothPlastic
local function signature(w,o,id)
 if id==1 then
  for i=-1,1,2 do
   local a=o+V(i*2,0,4)
   local b=o+V(i*6,5,4)
   local c=o+V(i*9,1,4)
   line(w,a,b,.3,gold,.39)
   line(w,b,c,.3,white,.39)
   line(w,c,c+V(i*4,6,0),.25,gold,.39)
   for j=1,2 do
    local function pin(y,size,color)
     arc(w,a,shape.Ball,color,plastic,size,V(i*(6+j*2),0,2-j*3),5+j*2,i*(2+j),.66,at(0,y,0))
    end
    pin(0,V(1.5,2.7,1.5),white)
    pin(1.28,V(.82,1.15,.82),Color3.fromRGB(251,38,55))
    pin(2,V(1,1.35,1),white)
   end
  end
 elseif id==2 or id==5 then
  for i=-1,1,2 do
   if id==2 then
    for j=1,2 do
     arc(w,o,shape.Block,Color3.fromRGB(232,42,68),plastic,V(4,1.45,3.5),V(i*(6+j*2),0,2-j),4+j*3,i*4,.66)
    end
   else
    -- Two coils uncompress out of the mattress.
    for j=1,24 do
     local angle=j*tau/8
     prop(w,shape.Block,mint,neon,.66,function(t)
      local pitch=.1+.46*math.sin(t*math.pi)
      return at(o+V(i*(5+3*t),pitch*j,1))*turn(0,angle,0)*at(0,0,1.42)*turn(0,0,.27),
       V(1.38,.38,.38)
     end)
    end
   end
   for j=1,if id==5 then 8 else 4 do
    arc(w,o,shape.Ball,white,plastic,V(.74,2.1,.32),V(i*(3+j),0,j%4),4+j%5,i*j,.66)
   end
  end
 elseif id==4 then
  -- The door and coins are disposable props. No currency or reward UI.
  local function door(offset,kind,size,color)
   prop(w,kind,color,Enum.Material.Metal,.63,function(t)
    return at(o+V(-2-5*t,2+7*t*(1-t),2))*turn(0,-2.8*math.min(1,t*3),t)*offset,size
   end)
  end
  door(at(2,0,0),shape.Block,V(4.5,5,.7),Color3.fromRGB(71,91,112))
  door(at(2,0,.5)*turn(0,math.pi/2,0),shape.Cylinder,V(.5,2,2),gold)
  for i=1,18 do
   arc(w,o,shape.Cylinder,gold,Enum.Material.Metal,V(.4,1.7,1.7),
    V((if i%2==0 then 1 else -1)*(4+i%8),0,i%5),5+i%7,i,.66,turn(0,math.pi/2,0))
  end
 else
  for i=1,9 do
   local a=tau*i/9
   local x,z=math.cos(a)*2.5,math.sin(a)*2.5
   prop(w,shape.Block,if i%2==0 then purple else mint,neon,.47,function(t)
    local h=(14+i%3*4)*math.sin(t*math.pi)
    return at(o+V(x,h*.5,z)),V(.56,.1+h,.56),.15+.85*t*t
   end)
  end
  ring(w,o,purple,3.5,.6,.52,17,12)
 end
end

local flashes={}
local function flashAllowed()
 local now=os.clock()
 if #flashes==3 then
  if now-flashes[1]<=1 then return false end
  table.remove(flashes,1)
 end
 table.insert(flashes,now)
 return true
end

-- Sprite layers share the two existing wave slots. Never reuse a legacy spray
-- emitter for a flipbook, or its orientation and drag would leak to other objects.
local range,seq,colors=NumberRange.new,NumberSequence.new,ColorSequence.new
local rgb=Color3.fromRGB
local orange=rgb(255,93,12)
local function fade(alpha,hold)
 local key=NumberSequenceKeypoint.new
 return seq({key(0,1),key(.075,alpha),key(hold,alpha),key(1,1)})
end
local function jet(w,key,o,life,size,speed,color,glow)
 local e=w.spray[key]
 if not e then
  e=emitter(part("Blast"),key,textures[key],life)
  e.LightInfluence=0
  if key=="sparkline" or key=="rush" then
   e.Orientation=Enum.ParticleOrientation.VelocityParallel
   e.Rotation=range(90)
  end
  w.spray[key]=e
 end
 e.Parent.Position=o
 e.Lifetime=range(life)
 e.Size=size
 e.Speed=speed
 e.Color=color
 e.LightEmission=glow
 e.Brightness=if glow>.8 then 1.65 else 1.25
 e.Transparency=fade(0,.42)
 return e
end

local function ground(w,key,base,size,life)
 local p=w[key]
 if not p then
  p=part(key)
  w[key]=p
  local gui=Instance.new("SurfaceGui",p)
  gui.Face=Enum.NormalId.Top
  gui.LightInfluence=0
  gui.SizingMode=Enum.SurfaceGuiSizingMode.FixedSize
  gui.CanvasSize=Vector2.new(512,512)
  local label=Instance.new("ImageLabel",gui)
  label.Size=UDim2.fromScale(1,1)
  label.BackgroundTransparency=1
  label.Image=textures[key]
 end
 local gui=p.SurfaceGui
 local label=gui.ImageLabel
 gui.Enabled=true
 local ring=key=="wave"
 p.Position=base+up*(if ring then .32 else .25)
 local function draw(age)
  local t=math.min(age/life,1)
  local d=size*(if ring then .13+.87*t*(2-t) else .65+.35*math.min(1,t*12))
  p.Size=V(d,.02,d)
  gui.Brightness=if ring then 1.4 else 8-7*t*t
  label.ImageColor3=if ring then gold:Lerp(orange,t) else rgb(255,106,11):Lerp(rgb(35,26,32),t*t)
  label.ImageTransparency=if ring then .22+.78*t*t else math.max(1-t*12,t^4)
 end
 table.insert(w.draw,draw)
 draw(0)
end

local function low()
 local q=UserSettings().GameSettings.SavedQualityLevel.Value
 return q>0 and q<=4
end
local falling={}
function FX.fall(t)
 local base=Light.base
 if not base or t<0 or t>=1.05 then
  if falling[1] and active[falling[1]] then stop(falling[1]) end
  return
 end
 local w=falling[1]
 if w and active[w] then return end
 w=start(falling,1,1.1)
 local e=jet(w,"rush",base+up*math.max(3,Light.top-15),1.05,seq(6,16),range(31,55),colors(orange,gold),1)
 e.Parent.Size=V(20,6,12)
 e.Brightness=1.55
 e.Squash=seq(-.55)
 e.SpreadAngle=Vector2.zero
 e:Emit(if low() then 15 else 48)
 for _,key in {"ash","dustIn"} do
  e=jet(w,key,base+up,1.05,if key=="ash" then seq(.55,.2) else seq(3,1),range(8,12),colors(gold,orange),if key=="ash" then 1 else .2)
  e.Parent.Size=V(25,1,25)
  e.Shape=Enum.ParticleEmitterShape.Disc
  e.ShapeInOut=Enum.ParticleEmitterShapeInOut.Inward
  e.ShapeStyle=Enum.ParticleEmitterShapeStyle.Surface
  e.SpreadAngle=Vector2.zero
  e:Emit(if low() then 6 else 16)
 end
end

-- Billboard atlases also work where the particle flipbook representation is unavailable.
local function cloud(w,key,i,o,delta,d,life)
 local id=key..i
 local a=w[id]
 if not a then
  a=part(id)
  w[id]=a
  local gui=Instance.new("BillboardGui",a)
  gui.LightInfluence=0
  gui.Brightness=if key=="fire" then 1.08 else 1
  local img=Instance.new("ImageLabel",gui)
  img.BackgroundTransparency=1
  img.Size=UDim2.fromScale(1,1)
  img.Image=textures[key]
  img.ImageRectSize=Vector2.new(256,256)
 end
 local gui=a.BillboardGui
 local img=gui.ImageLabel
 local function draw(age)
  local t=math.min(1,age/life)
  local frame=math.min(15,math.floor(t*16))
  img.ImageRectOffset=Vector2.new(frame%4*256,frame//4*256)
  img.ImageTransparency=math.max(1-t*12,t^3)
  if key=="smoke" then img.ImageColor3=rgb(255,106,26):Lerp(rgb(98,135,183),math.min(1,t*(1.1+i%3*.52))) end
  img.Rotation=i*37+42*t
  local size=d*(.49+.51*math.sin(t*1.6))
  gui.Size=UDim2.fromScale(size,size)
  a.Position=o+delta*(t*(2-t))
  gui.Enabled=t<1
 end
 table.insert(w.draw,draw)
 draw(0)
end

local function blast(w,o,base,spec,color,n,final,full)
 local rich=full and not low()
 local k=if final then 2.1 else .66+.067*math.min(8,n)
 local hot=white:Lerp(orange,math.min(.8,n*.09))
 local bright=full and flashAllowed()
 if bright and Light.base then Light.hit(o,if final then 2.2 else .48+n*.09) end
 if not full then k*=.65 end
 local e
 for i=1,if rich then (if final then 9 else 3) else 1 do
  local a=i*2.4
  local dir=V(math.cos(a),.35+(i%3)*.35,math.sin(a)*.6)
  cloud(w,"fire",i,o+V(0,0,2),dir*8*k,17*k,if final then .9 else .55)
  if final then cloud(w,"smoke",i,o+V(0,0,-4),dir*24,24,2.5) end
 end
 if full then
  ground(w,"wave",base,if final then 104 else 26*k,if final then .61 else .32)
  if final then ground(w,"fracture",base,32,2.5) end
  if bright then
   for _,key in {"core","flare"} do
    local flare=key=="flare"
    e=jet(w,key,o+V(0,1,4),if final then .48 else .21,seq(5*k,(if flare then 33 else 14)*k),range(0),colors(white,hot),1)
    e.ZOffset=3
    e.Squash=seq(if flare then -.78 else 0)
    e.Transparency=seq(.18,1)
    e:Emit(1)
   end
  end
  e=jet(w,"sparkline",o,if final then .82 else .5,seq(7*k,1),range(48*k,98*k),colors(gold,orange),1)
  e.Squash=seq(-.45)
  e.Drag=3.1
  e.Acceleration=-up*54
  e.SpreadAngle=Vector2.new(125,125)
  e:Emit(if rich then (if final then 85 else 24) else 9)
  if final then
   e=jet(w,"ember",o,2.45,seq(1.85,.75),range(10,47),colors(gold,orange),1)
   e.Drag=1.3
   e.Acceleration=-up*22
   e:Emit(if rich then 82 else 14)
  end
 end
 for i=1,if rich then (if final then 15 else 7) else 2 do
  local a=i*2.4
  local delta=V(math.cos(a),0,math.sin(a))*(8+i%5)*k
  if final and rich and i<=3 then delta=V((i%2*2-1)*(6+i),0,44+i*3) end
  arc(w,o,spec[1],color:Lerp(rgb(39,24,25),if final then .85 else .42),plastic,
   spec[2]*(1+i%3*.23),delta,(4+i%6)*k,i,if final then 1.04 else .64)
 end
end

function FX.watch(id,reduced)
 if reduced and not FX.quiet then
  for w in active do stop(w) end
 end
 FX.quiet=reduced
 target=id
 Words.show(history[id],reduced)
end
function FX.burst(o,material,id,broken,reduced,index,alive,owner,remaining,contact)
 local full=target==owner
 local key=V(o.X,0,o.Z)
 local slot=pool[key]
 if not slot then slot={} pool[key]=slot end
 local finale=broken and remaining==0
 local n=if broken then index else index-1
 local word
 if not broken then word=if alive==1 and n>0 then "CLUTCH!" else "HELD!"
 elseif finale and alive==0 then word="PANCAKED!" end
 local hit={anvil=id==3,n=n,word=word,reduced=reduced,anchor=o,showAt=if broken then nil else contact+.94}
 history[owner]=hit
 if id==3 and full and not reduced and word=="PANCAKED!" then
  hit.word=nil
  task.delay(.46,function()
   if history[owner]~=hit then return end
   history[owner]={anvil=true,n=n,word=word,anchor=o}
  end)
 end
 if full then Words.show(hit,reduced) end
 local color=Color3.fromHex(materials[material].color)
 if reduced then
  for i=1,2 do if slot[i] then stop(slot[i]) end end
  if full then
   local cue=start(slot,1,.6)
   prop(cue,shape.Block,if broken then gold else mint,neon,.6,function()
    return at(o+V(0,.2,5.8)),V(11,.48,.48),0
   end)
  end
  return
 end

 local base=o-up*(alive+remaining+(if broken then 1 else 0))*4
 local last=id==3 and full and word=="PANCAKED!"
 local w=start(slot,1+index%2,if last then 2.53 else .67)
 if id==3 then
  blast(w,o,base,pieces[material],color,n,last,full)
  return
 end
 local scale=(.91+.076*n)*(if finale then 1.48 else 1)*(if full then 1 else .74)
 local hot=gold:Lerp(Color3.fromRGB(255,47,23),math.min(1,n*.112))
 local accent=if broken then color:Lerp(hot,.34+.05*n) else mint
 local spec=pieces[material]
 local power=payload[id]
 if broken or n==0 then
  spray(w,o,color,id,scale,full)
  local bright=full and flashAllowed()
  prop(w,shape.Ball,if bright then white else accent,neon,.16,function(t)
   return at(o),V(13,7,13)*scale*(.25+t),.22+.78*t
  end)
  ring(w,o,accent,12*scale,1.14*scale,.32,1,if full then 20 else 10)
  for i=1,if full then (if finale then 10 else 6) else 2 do
   local side=if i%2==1 then 1 else -1
   local delta=V(side*(6+power[1]*.52+i%3),0,(i%5-2)*2)*scale
   arc(w,o+V(side*2,0,0),spec[1],color,Enum.Material[materials[material].surface],
    spec[2]*(1.18+.09*(i%3))*scale,delta,(3+power[2]*.55+i%3)*scale,
    side*power[3],.65,nil,material=="Rubber")
  end
  if full and (not slot.signed or finale) then signature(w,o,id) slot.signed=true end
 end
 if finale and full then
  cracks(w,base,hot)
  ring(w,o,white,17*scale,.8,.49,3,24)
  for i=1,14 do
   local angle=i*tau/14
   local dir=V(math.cos(angle),.35+i%3*.18,math.sin(angle)).Unit
   prop(w,shape.Block,if i%2==0 then gold else hot,neon,.36,function(t)
    local pos=o+dir*(3+12*t)*scale
    return CFrame.lookAt(pos,pos+dir),V(.68,.68,6)*scale*(1-.85*t)
   end)
  end
 elseif not broken then
  ring(w,base,mint,8,.95,.45,alive*4,if full then 18 else 10)
  prop(w,shape.Ball,mint,neon,.44,function(t)
   return at(base+up*(alive*2)),V(16,alive*4+4,16)*(.8+.2*t),.61+.39*t
  end)
 end
end

function FX.clear()
 Light.stop()
 FX.fall(-1)
 for _,slot in pool do
  for i=1,2 do if slot[i] then stop(slot[i]) end end
  slot.signed=nil
 end
 table.clear(history)
 Words.show(nil)
end
return FX
