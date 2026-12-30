local F=script.Parent
local part=require(F.Parts)
local M=require(F.Materials)
local objects=require(F.Objects)
local plots=require(F.Plots)
local V=Vector3.new
local folder=Instance.new("Folder",workspace)
folder.Name="DropShow"
local active={}
local function model(name)
 local m=Instance.new("Model",folder)
 m.Name=name
 return m
end
local function floor(o,i,key)
 local m=model(key)
 local t=M[key]
 local function b(x,y,z,w,h,d,color)
  return part(m,o+V(x,y,z),V(w,h,d),color or t.color,t.surface)
 end
 for _,x in {-5.5,5.5} do for _,z in {-5.5,5.5} do
  b(x,1.5,z,1.3,3,1.3)
  b(x,.25,z,1.55,.5,1.55,"35475F")
 end end
 local count=if key=="Wood" then 6 elseif key=="Brick" then 4 else 2
 for k=1,count do b(-6.5+(k-.5)*13/count,3.48,0,13/count-.07,1,13) end
 b(0,3.44,6.54,2.2,1.06,.12,"20344B")
 local gui=Instance.new("SurfaceGui",m:GetChildren()[#m:GetChildren()])
 gui.Face=Enum.NormalId.Back
 gui.CanvasSize=Vector2.new(180,90)
 local l=Instance.new("TextLabel",gui)
 l.Size=UDim2.fromScale(1,1)
 l.BackgroundTransparency=1
 l.Text=tostring(i)
 l.TextScaled=true
 l.Font=Enum.Font.FredokaOne
 l.TextColor3=Color3.new(1,1,1)
 m.WorldPivot=CFrame.new(o)
 return m
end
local function payload(id)
 local m=model("Payload")
 local function b(x,y,z,w,h,d,c)
  return part(m,V(x,y,z),V(w,h,d),c)
 end
 if id==1 then
  b(0,2,0,4,4,4,"38344B").Shape=Enum.PartType.Ball
  for _,v in {V(-.42,2.7,1.76),V(.42,2.7,1.76),V(0,1.88,1.94)} do
   part(m,v,V(.43,.43,.43),"100E1E").Shape=Enum.PartType.Ball
  end
 elseif id==2 then
  b(0,.78,0,10,1.2,5,"AF282C")
  for _,s in {-1,1} do
   b(4.5*s,1.55,0,1.3,2.55,5,"FC5946")
   b(1.92*s,1.56,.55,3.76,.95,3.85,"FF7860")
   b(1.92*s,2.64,-1.81,3.76,2.72,1.45,"F44538")
   for _,z in {-2,2} do b(s*4,.27,z,.7,.54,.7,"452F27") end
  end
 elseif id==3 then
  b(0,.45,0,5,.9,3.6,"344156")
  b(0,2,0,2.7,2.5,2.65,"506178")
  b(0,3.22,0,6,1.56,3.5,"344156")
  b(0,3.8,0,6.16,.4,3.6,"98AABC")
  for i=1,5 do b(-3-i*.45,3.55,0,.5,1.1-i*.14,3-i*.48,"52617A") end
 else
  b(0,.3,0,3.6,.6,3.6,"2E3238")
  b(0,2,0,3.2,3.6,3.2,"4A4F57")
  b(0,2,1.62,2.9,3.1,.12,"6B727C")
  b(0,2.6,1.72,.9,.9,.1,"C9CED6").Shape=Enum.PartType.Ball
 end
 m.WorldPivot=CFrame.identity
 return m
end
local function burst(o,key,i)
 local color=M[key].color
 for k=1,4 do
  local a=k*math.pi/2+i*.81
  local v=V(math.cos(a),0,math.sin(a))
  local p=part(folder,o+v*3,V(2.5,.9,1.65),color,M[key].surface,"Chip")
  p.Anchored=false
  p.AssemblyLinearVelocity=v*22+V(0,24+k*3,0)
  p.AssemblyAngularVelocity=v*11
  game.Debris:AddItem(p,.72)
 end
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
   a={key=key,root=model("Stack"),layers={},done={},o=o}
   active[id]=a
   for i,kind in row.stack do
    local m=floor(o+V(0,(i-1)*4,0),i,kind)
    m.Parent=a.root
    a.layers[i]=m
   end
   if state.object then
    a.ball=payload(state.object)
    a.ball.Parent=a.root
   end
  end
  a.row=row
 end
 for id,a in active do if not seen[id] then a.root:Destroy() active[id]=nil end end
end
local function step(state)
 local obj=objects[state.object]
 if not obj then return end
 local t=if state.drop then workspace:GetServerTimeNow()-state.drop else 0
 for _,a in active do
  local row=a.row
  local n=#row.stack
  local height=n*4+obj.height*(1-math.clamp(t/1.17,0,1)^2)
  local tilt=0
  if row.hit and t>=1.17 then
   local dt=t-1.17
   local broken=n-row.hit.alive
   local travel=math.min(broken,dt/.34)
   height=4*(n-travel)
   local settle=dt-broken*.34
   if settle>0 then
    height+=math.abs(math.sin(settle*7))*math.exp(-settle*3)*obj.bounce*14
   end
   tilt=math.sin(dt*8)*.19*math.exp(-math.max(settle,0)*3)
   for i,m in a.layers do
    local age=dt-(n-i)*.34
    if age<0 then continue end
    local hp=row.hit.states[i]
    local base=a.o+V(0,4*(i-1),0)
    if not a.done[i] then
     a.done[i]=true
     if hp==0 and age<.45 then burst(base+V(0,3,0),row.stack[i],i) end
     if hp<95 then
      for _,p in m:GetChildren() do p.Color=p.Color:Lerp(Color3.fromHex("512F2A"),(100-hp)*.004) end
      for k=-1,1 do
       part(m,CFrame.new(base+V(k*.34+3,3.5,6.53))*CFrame.Angles(0,0,if k==0 then -.52 else .5),V(.15,1,.1),"342B31")
      end
     end
    end
    if hp==0 and age>.24 then m:Destroy() a.layers[i]=nil
    elseif hp==0 then
     m:PivotTo(CFrame.new(base-V(0,age*11,0))*CFrame.Angles(0,0,age*1.24*(-1)^i))
    elseif age<.5 then
     m:PivotTo(CFrame.new(base)*CFrame.Angles(0,0,.045*math.sin(12.566*age)*(1-age*2)))
    elseif not a["rest"..i] then m:PivotTo(CFrame.new(base)) a["rest"..i]=true end
   end
  end
  if not a.rest then
   a.ball:PivotTo(CFrame.new(a.o+V(0,height,0))*CFrame.Angles(0,0,tilt))
   if t>4.9 then a.rest=true end
  end
 end
end
return {update=update,step=step}
