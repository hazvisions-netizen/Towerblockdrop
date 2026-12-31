-- Client-only choreography. Everything is keyed to its authored position, never the previous round.
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local sin,cos,pi=math.sin,math.cos,math.pi
local function ease(x)
 x=math.clamp(x,0,1)
 return x*x*(3-2*x)
end
local function arc(u)
 return 4*u*(1-u)
end
return function(root)
 local rest,order,windows,dust,sparks={},{},{},{},{}
 local function save(m)
  rest[m]=m:GetPivot()
  table.insert(order,m)
 end
 for _,p in root:GetDescendants() do
  if p.Name=="Window" then windows[p]=p.Color
  elseif p.Name=="Regolith" then table.insert(dust,p) save(p)
  elseif p.Name=="Spark" then table.insert(sparks,p) save(p) end
 end
 local cord,lock,crew=root.Lifeline,root.Airlock,root.Porters
 local wire=cord.Size
 local pro,ball=root.Golf.Golfer,root.Golf.GolfBall
 local satellite,meteor=root.Orbiter,root.Fireball
 for _,m in {root.Dish,root.Tram,root.Lift1,root.Lift2,root.Drill,root.Cart1,root.Cart2,
  root.Jumper,root.Drifter,cord,crew,root.Pioneer,root.ColonyFlag,root.Chaser,root.Runaway,
  lock.East,lock.West,lock.Greeter.Right,pro.Right,ball,satellite,meteor} do save(m) end
 for _,m in {crew.Mint,crew.Berry,root.Chaser} do
  save(m.BootL)
  save(m.BootR)
 end
 save(root.Pioneer.Left)
 save(root.Pioneer.Right)
 local rollers={}
 for _,m in {root.Cart1,root.Cart2} do
  for _,part in m:GetChildren() do
   if part.Name=="Roller" then
    save(part)
    rollers[part]=m
   end
  end
 end
 local paths={}
 for i,m in {root.Buggy,root.Tanker,root.Hauler,root.Surveyor} do
  local wheels={}
  local base=m:GetPivot()
  save(m.Cab)
  for _,wheel in m:GetChildren() do
   if wheel.Name=="Wheel" then
    save(wheel)
    wheels[wheel]=base:ToObjectSpace(rest[wheel])
   end
  end
  local near=i<=2
  local centre=if near then V(-129,-12.79,-10) else V(0,-149.26,-202)
  local x,z=if near then 36 else 139,if near then 36 else 107
  local angle=if i==2 then 1.78 elseif i==4 then .8+pi else .8
  local speed=if near then .37 else .16
  local spin,bearing=0,0
  paths[i]=function(dt,boost)
   local travel=dt*speed*(1+boost)
   angle+=travel
   local p=centre+V(x*sin(angle),0,z*cos(angle))
   local tangent=V(x*cos(angle),0,-z*sin(angle))
   local cf=CFrame.lookAt(p,p-tangent)
   local turn=x*z/tangent.Magnitude^3
   spin+=travel*tangent.Magnitude/2
   bearing+=travel*turn*tangent.Magnitude
   m.Cab:PivotTo(cf*C(0,.08*sin(spin*2),0)*A(.018*cos(spin),0,-turn*(1+boost)))
   for wheel,offset in wheels do
    wheel:PivotTo(cf*offset*A(0,turn*offset.Z,0)*A(spin-offset.X*bearing/2,0,0))
   end
   return cf
  end
 end
 local time,farTime=0,0

 local visible={}
 local function show(m,on)
  if visible[m]==on then return end
  visible[m]=on
  for _,p in m:GetChildren() do p.Transparency=if on then 0 else 1 end
 end
 local function animate(dt,phase,reduced,slow,round,elapsed)
  local frozen=phase=="COUNTDOWN" or phase=="DROP" or phase=="RESOLUTION"
  local event=0
  if phase=="BUILDING" and not reduced and elapsed>=3 and elapsed<8 then
   event=((round-1)%6)+1
  end
  local u=if event==0 then 0 else (elapsed-3)/5
  if frozen then
   show(satellite,false)
   show(meteor,false)
   for _,p in dust do p.Transparency=1 end
   for _,p in sparks do p.Transparency=1 end
   return
  end
  local delta=dt*(if reduced then .2 else 1)
  time+=delta
  local t=time
  local boost=if event==1 then sin(u*pi)^2 else 0
  local buggy=paths[1](delta,boost)
  local tanker=paths[2](delta,boost)
  farTime+=delta
  if not slow or farTime>=.08 or dt==0 then
   paths[3](farTime,boost)
   paths[4](farTime,boost)
   farTime=0
   root.Tram:PivotTo(rest[root.Tram]+V(125*sin(t*.145),0,0))
   for j,m in {root.Lift1,root.Lift2} do m:PivotTo(rest[m]+V(0,(3-j*2)*125*sin(t*.25),0)) end
   for j,m in {root.Cart1,root.Cart2} do m:PivotTo(rest[m]+V((3-j*2)*24*sin(t*.55),0,0)) end
   for p,cart in rollers do
    local dx=cart:GetPivot().X-rest[cart].X
    p.CFrame=(rest[p]+V(dx,0,0))*A(dx/2,0,0)
   end
   root.Drill:PivotTo(rest[root.Drill]*A(0,t*2,0))
   for p,color in windows do
    p.Color=color:Lerp(Color3.fromRGB(34,46,93),.78*ease(3*sin(t*.74+p.Position.X*1.37)-1.82))
   end
  end
  local dish=rest[root.Dish]
  root.Dish:PivotTo(C(dish.Position)*A(0,.85*sin(t*.39),0)*dish.Rotation)
  local j=(t*.31)%1
  root.Jumper:PivotTo(rest[root.Jumper]*C(0,9.5*arc(j),0)*A(.13*sin(j*pi*2),0,0))
  local float=rest[root.Drifter]*C(0,1.42*sin(t),0)*A(0,.26*sin(t*.8),.14*cos(t))
  root.Drifter:PivotTo(float)
  local a,b=V(-81,6,-11),float*V(0,3,-1.6)
  cord.Size=V(.2,.2,(a-b).Magnitude)
  cord.CFrame=CFrame.lookAt((a+b)/2,b)

  local walk=11*sin(.39*t)
  local sway=C(walk,.16*sin(walk*1.83)^2,0)*A(0,0,.016*sin(walk*1.83))
  crew:PivotTo(sway*rest[crew])
  for i,m in {crew.Mint,crew.Berry} do
   local stride=(3-2*i)*.58*sin(walk*1.83)
   m.BootL:PivotTo(sway*rest[m.BootL]*A(stride,0,0))
   m.BootR:PivotTo(sway*rest[m.BootR]*A(-stride,0,0))
  end
  for i,p in sparks do
   local v=(t*2+i*.17)%1
   if reduced or slow or t%3.8>2.3 then p.Transparency=1 else
    p.Transparency=v^2
    p.CFrame=rest[p]*A(0,i*2.4,0)*C(0,arc(v)*(1.6+i%3)-2*v,3*v)*A(math.atan(6*v-2),0,0)
   end
  end
  local swing=t%7
  local drive=math.clamp((swing-1.1)/3.9,0,1)
  pro.Right:PivotTo(rest[pro.Right]*A(0,0,-.65*ease(swing)+2*ease((swing-.96)/.43)-1.35*ease((swing-1.47)/1.2)))
  ball.CFrame=rest[ball]*C(24.25*drive,arc(drive)*14,0)
  ball.Transparency=ease((swing-4.92)/.32)*(1-ease((swing-6.28)/.72))
  if swing>5.3 then ball.CFrame=rest[ball] end

  -- Each 15-second build has one five-second vignette. Joining mid-build seeks straight to it.
  local plant=if event==2 then ease(u/.16)-ease((u-.19)/.1) else 0
  local jump=if event==2 then arc(math.clamp((u-.27)/.63,0,1)) else 0
  local flag,hero=root.ColonyFlag,root.Pioneer
  flag:PivotTo(rest[flag]*C(0,plant*3,0)*A(0,0,-plant*.39))
  local cheer=C(0,10*jump,0)*rest[hero]*A(0,.24*jump,.13*jump)*rest[hero]:Inverse()
  hero:PivotTo(cheer*rest[hero])
  hero.Left:PivotTo(cheer*rest[hero.Left]*A(0,0,-1.87*jump))
  hero.Right:PivotTo(cheer*rest[hero.Right]*A(0,0,plant*1.22+1.64*jump))
  show(satellite,event==3)
  if event==3 then
   -- Skim the open strip of sky above the build controls.
   local camera=workspace.CurrentCamera
   local depth=118/math.tan(math.rad(camera.FieldOfView/2))
   satellite:PivotTo(camera.CFrame*C((u-.5)*422,82+4*sin(u*pi),-depth)*A(.2,-.39,.16+u*.15))
  end
  local open=if event==4 then ease(u/.22)-ease((u-.78)/.22) else 0
  lock.East:PivotTo(rest[lock.East]*C(5*open,0,0))
  lock.West:PivotTo(rest[lock.West]*C(-5*open,0,0))
  lock.Greeter.Right:PivotTo(rest[lock.Greeter.Right]*A(0,0,.76*open*sin(u*31)))
  local hit=V(284,-19,-307)
  local flight=V(-223,-365,0)
  show(meteor,event==5 and u<.4)
  if event==5 and u<.4 then
   local p=hit+flight*(u/.4-1)
   meteor:PivotTo(CFrame.lookAt(p,p-flight))
  end
  local chase=if event==6 then sin(u*pi)^2 else 0
  local runner=root.Chaser
  local run=C(12*chase,7.5*sin(u*3*pi)^2*chase,9*chase)*rest[runner]*A(-.38*chase,chase*1.12,0)*rest[runner]:Inverse()
  runner:PivotTo(run*rest[runner])
  for i,m in {runner.BootL,runner.BootR} do m:PivotTo(run*rest[m]*A((3-i*2)*chase*sin(u*22),0,0)) end
  root.Runaway:PivotTo(C(15*chase,15*chase,6*chase)*rest[root.Runaway]*A(chase*.72,u*2*pi,-chase*.67))
  for i,p in dust do
   if slow and i%2==0 then p.Transparency=1
   elseif event==5 and u>.4 then
    local v=math.clamp((u-.4)*2.2,0,1)
    local s=(5+i%4)*(.6+v)
    p.Size=V(s,s,s)
    p.Position=hit+V(cos(i*2.4)*57*v,arc(v)*(18+i%6*5),sin(i*2.4)*57*v)
    p.Transparency=.11+.89*v^2
   elseif event==1 then
    local v=(u*6+i*.137)%1
    local s=(1+i%4*.58)*(1+v)
    p.Size=V(s,s,s)
    p.Position=(if i<=10 then buggy else tanker)*V(if i%2==0 then 5 else -5,.5+arc(v)*(3+i%4),-6-v*14)
    p.Transparency=1-boost*(1-v^3)
   else p.Transparency=1 end
  end
 end
 local function stop()
  if not cord.Parent then return end
  for _,m in order do m:PivotTo(rest[m]) end
  cord.Size=wire
  ball.Transparency=0
  for _,p in dust do p.Transparency=1 p.Size=V(1,1,1) end
  for _,p in sparks do p.Transparency=1 end
  show(meteor,false)
  show(satellite,false)
  for p,c in windows do p.Color=c end
 end
 return {step=animate,stop=stop}
end
