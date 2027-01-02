local F=script.Parent
local part=require(F.Parts)
local models=require(F.Models)
local objects=require(F.Objects)
local plots=require(F.Plots)
local Impact=require(F.Impact)
local Sounds=require(F.DropSounds) -- DA-093 layered destruction sounds
local uid=game.Players.LocalPlayer.UserId
local wonRound
local V=Vector3.new
-- DA-080: bottom of the crane hook plate above the plot base (studio/BuildYard). Payloads hang below it.
local HOOK=55.3
local folder=Instance.new("Folder",workspace)
folder.Name="DropShow"
local active={}
local U=require(F.UIKit)
local clearing
local function clearTowers(state)
 local span=state.deadline-state.start
 if span<=0 then return end
 local sounded=false
 for _,a in active do
  if a.ball then a.ball:Destroy() end
  for _,c in a.cables or {} do c:Destroy() end
  local n=a.row.hit and a.row.hit.alive or 0
  if Impact.reduced then
   for _,p in a.root:GetDescendants() do
    if p:IsA("BasePart") then U.tween(p,.18,{Transparency=1}) end
   end
   continue
  end
  local pad=part(a.root,a.o-V(0,.14,0),V(20,.28,20),"FFCA36","SmoothPlastic","Rebound")
  local dust=Instance.new("ParticleEmitter",pad)
  dust.Enabled=false
  dust.Texture="rbxasset://textures/particles/smoke_main.dds"
  dust.Lifetime=NumberRange.new(.14,.22)
  dust.Speed=NumberRange.new(8,16)
  dust.SpreadAngle=Vector2.new(90,90)
  dust.Size=NumberSequence.new(3,7)
  dust.Transparency=NumberSequence.new(.24,1)
  dust.LockedToPart=false
  pad.Transparency=1
  a.pad,a.dust=pad,dust
  if n>0 and not sounded then U.cue("arrive") sounded=true end
 end
end
local function clearStep(state)
 local t=(workspace:GetServerTimeNow()-state.start)/math.max(.001,state.deadline-state.start)
 local tick=false
 for _,a in active do
  if not a.pad then continue end
  local n=a.row.hit and a.row.hit.alive or 0
  for i=n,1,-1 do
   local u=(t-.56*(n-i)/n)/.18
   if u<0 then break end
   local m=a.layers[i]
   if not m then continue end
   if u<1 then
    m:ScaleTo(1+.19*math.sin(math.pi*u)-.94*u^3)
    m:PivotTo(CFrame.new(a.o+V(0,i*4-2+2*u,0))*CFrame.Angles(0,u*.22,0))
    continue
   end
   m:Destroy()
   a.layers[i]=nil
   a.pad.Position=a.o+V(0,i*4-2,0)
   a.dust:Emit(7)
   if i==n or i==1 then tick=true end
  end
  if t>=.73 and t<1 then
   local lift=math.sin((t-.73)/.27*math.pi)
   a.pad.Transparency=1-lift
   a.pad.Position=a.o+V(0,lift*.83-.14,0)
  elseif t>=1 then a.root:Destroy() a.pad=nil end
 end
 if tick then U.cue("press") end
end
local function model(name)
 local m=Instance.new("Model",folder)
 m.Name=name
 return m
end
local function update(state)
 if state.phase=="RESET" then
  if clearing~=state.round then clearing=state.round clearTowers(state) end
  return
 elseif clearing then
  for _,a in active do a.root:Destroy() end
  table.clear(active)
  clearing=nil
 end
 local seen={}
 for _,row in state.rows do
  local id=row.id
  seen[id]=true
  local o=plots[row.plot]
  local key=table.concat(row.stack,",")..":"..tostring(state.object)
  local a=active[id]
  if not a or a.key~=key then
   if a then a.root:Destroy() end
   a={key=key,root=model("Stack"),layers={},done={},home={},o=o}
   active[id]=a
   for i,kind in row.stack do
    local m=models.floor(o+V(0,(i-1)*4,0),i,kind)
    m.Parent=a.root
    a.layers[i]=m
   end
   if state.object then
    a.ball=models.payload(state.object)
    a.ball.Parent=a.root
    -- Payloads are built upright from y=0 with an identity pivot, so heights and rig offsets read straight off
    a.size=a.ball:GetExtentsSize().Y
    a.rigs,a.cables={},{}
    for _,p in a.ball:GetChildren() do
     if p.Name=="Rig" then
      a.rigs[#a.rigs+1]=p.Position
      a.cables[#a.cables+1]=part(a.root,CFrame.new(),V(.14,.14,1),"2A2F36","Metal","Cable")
     end
    end
   end
  end
  a.row=row
 end
 for id,a in active do if not seen[id] then a.root:Destroy() active[id]=nil end end
 -- DA-093: win sting once per round for the local winner, only after results are final
 if state.phase=="RESULTS" and state.confirmed and state.round~=wonRound then
  for _,row in state.rows do
   if row.id==uid and row.rank==1 and row.hit and row.hit.alive>0 then wonRound=state.round Sounds.win() end
  end
 end
end
-- Compliance, recovery frequency and damping, blended over the load-bearing stack.
local response={
 Wood={1,7.4,3.1}, Bamboo={1.12,9,3.2}, Rubber={1.15,10,2.5},
 Brick={.76,6.8,3.8}, Concrete={.65,6.4,4.2}, Steel={.48,8,6},
}
local function bend(row,mass,round,dt,landing,reduced)
 local n=row.hit.alive
 if landing>=2 then return 0,0 end
 if reduced then return 0,.22*math.sin(math.pi*math.clamp(landing/.42,0,1))^2 end
 local flex,w,d,hp=0,0,0,100
 for i=1,n do
  local r=response[row.stack[i]]
  flex+=r[1]/n w+=r[2]/n d+=r[3]/n
  hp=math.min(hp,row.hit.states[i])
 end
 local risk=math.clamp((100-hp)/72,0,1)
 local power=(.38+.155*mass)*(.32+.68*risk)*(.36+.64*flex)
 local side=if (round+row.plot)%2==0 then 1 else -1
 local reach=math.min(4.48,1.08*n)*math.min(1,power*1.18)
 local depth=math.min(3.6,.48*n)*power
 local broken=#row.stack-n
 local preload,squash=0,0
 for j=0,broken-1 do
  local age=dt-j*.34
  if age<0 then break end
  preload+=.55/(broken+1)*(1-(1+age*12)*math.exp(-age*12))
  squash+=.34*age*10*math.exp(1-age*10)
 end
 local t=math.max(0,landing)
 squash+=t*9*math.exp(1-t*9)
 local rise=.39+.15*risk
 local release=rise+.06+.23*risk
 local lean=preload+(.98-preload)*(.5-.5*math.cos(math.pi*math.min(1,t/rise)))
 if t>release then
  local u=t-release
  lean=.98*math.exp(-d*u)*(math.cos(w*u)+d/w*math.sin(w*u))
 elseif t>rise then
  lean-=.025*math.sin(math.pi*(t-rise)/(release-rise))^2*(1-math.cos(38*(t-rise)))
 end
 if d>4.2 then lean+=(d-4.2)*.045*math.sin(t*32)*math.exp(-t*9) end
 local fade=math.clamp((2-t)*4,0,1)^2
 return side*reach*lean*fade,depth*math.min(1,squash)*fade
end

-- Join each post to the two deck planes. Deck pieces and the payload share one rigid frame.
local function carry(a,i,m,foot,roof)
 local home=a.home[i] or {}
 a.home[i]=home
 local base=CFrame.new(a.o+V(0,4*(i-1),0))
 local under=roof*CFrame.new(0,-1,0)
 for _,p in m:GetChildren() do
  local h=home[p]
  if not h then
   h={base:ToObjectSpace(p.CFrame),p.Size}
   home[p]=h
  end
  local cf,size=h[1],h[2]
  if p.Name=="Support" and size.Y>=3 then
   local lo=foot*V(cf.X,0,cf.Z)
   local hi=under*V(cf.X,0,cf.Z)
   local v=hi-lo
   p.Size=V(size.X,v.Magnitude+size.Y-3,size.Z)
   p.CFrame=CFrame.new((lo+hi)/2+v.Unit*((size.Y-3)*.5))*CFrame.Angles(0,0,math.atan2(-v.X,v.Y))
  elseif cf.Y>=2.95 then
   p.CFrame=roof*CFrame.new(0,-4,0)*cf
  else
   local u=if cf.Y<.51 then 0 else cf.Y/3
   p.CFrame=foot:Lerp(under,u)*(cf-V(0,3*u,0))
  end
 end
end

local function step(state)
 if state.phase=="RESET" then clearStep(state) return end
 local reduced=Impact.reduced
 local obj=objects[state.object]
 if not obj then return end
 local t=if state.drop then workspace:GetServerTimeNow()-state.drop else 0
 for _,a in active do
  local row=a.row
  local n=#row.stack
  -- DA-080: hang up to obj.height above the tower, but never into the crane hook; impact time is unchanged
  local hang=math.clamp(HOOK-.8-n*4-(a.size or 4),0,obj.height)
  local height=n*4+hang*(1-math.clamp(t/1.17,0,1)^2)
  local tilt=0
  local restPose
  if row.hit and t>=1.17 then
   local dt=t-1.17
   local broken=n-row.hit.alive
   local step=dt/.34
   local u=step%1
   local travel=math.min(broken,math.floor(step)+u^(if state.object==3 then 1.45 elseif state.object==2 then 1.1 else 1.28))
   height=4*(n-travel)
   local settle=dt-broken*.34
   if broken==n and settle>0 then
    height+=math.abs(math.sin(settle*7))*math.exp(-settle*3)*obj.bounce*14
    if not a.debris and broken>0 and settle<.4 then a.debris=true Sounds.debris(a.o+V(0,4*(n-broken)+2,0)) end
   end
   tilt=math.sin(dt*8)*(if reduced then .035 else (({.22,.13,.26,.16,.2,.18})[state.object] or .2))*math.exp(-math.max(settle,0)*3)
   local alive=row.hit.alive
   local foot=CFrame.new(a.o)
   local dx,dy=0,0
   if alive>0 and not a.rest then
    dx,dy=bend(row,obj.mass,state.round,dt,settle,reduced)
   end
   for i=1,n do
    local m=a.layers[i]
    if not m or a.done[i]=="rest" then continue end
    local age=dt-(n-i)*.34
    if age<0 and i>alive then continue end
    local hp=row.hit.states[i]
    local base=a.o+V(0,4*(i-1),0)
    if age>=0 and not a.done[i] then
     a.done[i]=true
     if age<.3 and hp<95 then Sounds.floor(row.stack[i],base+V(0,3,0),hp==0) end -- DA-093 material break
     if hp==0 then
      local number=m:FindFirstChildWhichIsA("SurfaceGui",true)
      if number then number.Enabled=false end
     elseif hp<95 then
      for _,p in m:GetChildren() do p.Color=p.Color:Lerp(Color3.fromHex("512F2A"),(100-hp)*.004) end
      for k=-1,1 do
       part(m,CFrame.new(base+V(k*.34+3,3.5,6.53))*CFrame.Angles(0,0,if k==0 then -.52 else .5),V(.15,1,.1),"342B31")
      end
     end
    end
    local objectId=state.object or 1
    local direction=(if i%2==0 then 1 else -1)*(if objectId==3 then 1.35 elseif objectId==4 then .8 else 1)
    if hp==0 then
     -- Contact compresses the joint before the uprights kick out.
     -- Independent deck sections are still falling when the next floor fails.
     local life=if reduced then .38 else .79
     if age>=life then
      m:Destroy() a.layers[i]=nil a.home[i]=nil
      continue
     end
     local crush=math.min(1,age/.105)
     local fall=math.max(0,age-.075)
     local force=(({.76,1.08,1.38,1.04,.9,1.2})[objectId] or 1)*(if reduced then .25 else 1)
     local spread=if objectId==2 then 1.55 else 1
     a.home[i]=a.home[i] or {}
     for k,p in m:GetChildren() do
      local home=a.home[i][p] or CFrame.new(base):ToObjectSpace(p.CFrame)
      a.home[i][p]=home
      local side=if home.X>0 then 1 elseif home.X<0 then -1 else direction
      local front=if home.Z>=0 then 1 else -1
      local deck=p.Name=="Deck"
      local speed=force*(if deck then 4+k%4 else 7+k%5)
      local shift=fall*speed
      local y=home.Y*(1-crush*.19*force)+fall*(if deck then 2 else 5)-34*fall*fall
      local pos=V(home.X+side*shift*spread,math.max(.12-base.Y+a.o.Y,y),home.Z+front*shift*.55)
      local roll=side*(if deck then -.29*crush*force+fall*(k%3-1)*2 else -.44*crush*force-shift*.32)
      p.CFrame=CFrame.new(base+pos)*CFrame.Angles(shift*.17*front,fall*direction*.7,roll)*home.Rotation
      p.Transparency=math.clamp((age/life-.53)/.47,0,1)
     end
    else
     local f=i/alive
     local roll=-math.clamp(dx*.61/alive,-.29,.29)*f
     local roof=CFrame.new(a.o+V(dx*f*(.4+.6*f),4*i-dy*f,0))*CFrame.Angles(0,0,roll)
     if not a.rest then carry(a,i,m,foot,roof) end
     foot=roof
     if settle>=2 and age>=0 then a.done[i]="rest" a.home[i]=nil end
    end
   end
   if alive>0 and settle>-.15 and not a.rest then
    local falling=CFrame.new(a.o+V(0,height,0))*CFrame.Angles(0,0,tilt)
    restPose=falling:Lerp(foot*CFrame.new(0,height-4*alive-.02,0),math.min(1,1+settle/.15))
   end
  end
  if not a.rest then
   a.ball:PivotTo(restPose or CFrame.new(a.o+V(0,height,0))*CFrame.Angles(0,0,tilt))
   if row.hit then
    a.rest=t>=(if row.hit.alive>0 then 3.17+(n-row.hit.alive)*.34 else 4.9)
   end
  end
  -- Cables run from the hook to each rig point; on release they stay put, then reel up into the hook
  if a.cables and #a.cables>0 then
   local hook=a.o+V(0,HOOK,0)
   local pivot=CFrame.new(a.o+V(0,n*4+hang,0))
   local reel=math.clamp(t/.35,0,1)
   -- DA-093: release, whoosh and impact body, each once per drop and skipped when joining late
   if state.drop then
    a.snd=a.snd or {}
    if t>=0 and t<.4 and not a.snd.release then a.snd.release=true Sounds.release(hook) end
    if t>=.25 and t<.7 and not a.snd.whoosh then a.snd.whoosh=true Sounds.whoosh(a.o+V(0,n*4+hang*.5,0),state.object) end
    if t>=1.17 and t<1.5 and not a.snd.hit then a.snd.hit=true Sounds.hit(a.o+V(0,n*4,0),state.object) end
   end
   for k,c in a.cables do
    local low=if t>0 then (pivot*CFrame.new(a.rigs[k])).Position:Lerp(hook,reel) else (a.ball:GetPivot()*CFrame.new(a.rigs[k])).Position
    local len=(hook-low).Magnitude
    if len<.2 then c.Transparency=1 else
     c.Transparency=0
     c.Size=V(.14,.14,len)
     c.CFrame=CFrame.lookAt((hook+low)/2,low)
    end
   end
  end
 end
end
return {update=update,step=step}
