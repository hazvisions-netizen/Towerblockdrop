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
local function model(name)
 local m=Instance.new("Model",folder)
 m.Name=name
 return m
end
local function update(state)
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
local function step(state)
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
  if row.hit and t>=1.17 then
   local dt=t-1.17
   local broken=n-row.hit.alive
   local step=dt/.34
   local u=step%1
   local travel=math.min(broken,math.floor(step)+u^(if state.object==3 then 1.45 elseif state.object==2 then 1.1 else 1.28))
   height=4*(n-travel)
   local settle=dt-broken*.34
   if settle>0 then
    height+=math.abs(math.sin(settle*7))*math.exp(-settle*3)*obj.bounce*14
    if not a.debris and broken>0 and settle<.4 then a.debris=true Sounds.debris(a.o+V(0,4*(n-broken)+2,0)) end
   end
   tilt=math.sin(dt*8)*(if reduced then .035 else (({.22,.13,.26,.16,.2,.18})[state.object] or .2))*math.exp(-math.max(settle,0)*3)
   for i,m in a.layers do
    local age=dt-(n-i)*.34
    if age<0 or a.done[i]=="rest" then continue end
    local hp=row.hit.states[i]
    local base=a.o+V(0,4*(i-1),0)
    if not a.done[i] then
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
    local progress=math.clamp(age/.34,0,1)
    local pulse=math.sin(math.pi*progress)*(if reduced then .35 else 1)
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
     for _,p in m:GetChildren() do
      if not p:IsA("BasePart") then continue end
      local name=p.Name
      if name~="Support" and name~="Deck" and name~="Trim" then continue end
      local home=a.home[i] and a.home[i][p]
      if not home then a.home[i]=a.home[i] or {} home=CFrame.new(base):ToObjectSpace(p.CFrame) a.home[i][p]=home end
      local side=if home.X>=0 then 1 else -1
      local dx,dy,dz,rx,ry,rz=0,0,0,0,0,0
      if name=="Support" then
       local heavy=if objectId==3 then 1.35 elseif objectId==4 then 1.1 else .72
       dx=side*pulse*heavy*.32
       dz=math.sin(i*11+side)*pulse*.12
       rx=pulse*.16*side
       rz=pulse*.22*direction*side
      elseif name=="Deck" then
       local broad=if objectId==2 then 1.25 elseif objectId==3 then .7 else .9
       dx=pulse*broad*.25*direction
       dz=pulse*.12*(-1)^i
       dy=-pulse*(if objectId==3 then .23 elseif objectId==4 then .18 else .12)
       rx=pulse*.06*(-1)^i
       rz=pulse*.09*direction
      else
       dy=-pulse*.04
       rz=pulse*.12*direction
      end
      p.CFrame=CFrame.new(base+V(dx,dy,dz))*CFrame.Angles(rx,ry,rz)*home
     end
     if age>=.34 then
      a.home[i]=nil a.done[i]="rest"
     end
    end
   end
  end
  if not a.rest then
   a.ball:PivotTo(CFrame.new(a.o+V(0,height,0))*CFrame.Angles(0,0,tilt))
   if t>4.9 then a.rest=true end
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
