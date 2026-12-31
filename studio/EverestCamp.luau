return function(root,k)
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local group,part,oval,tube,facet=k.group,k.part,k.oval,k.tube,k.facet
local sin,cos,pi=math.sin,math.cos,math.pi
local ink,gold,rope,red,cream,teal,iron="22213B","FFB32B","F3BA63","E64431","FFEBBE","128E9A","536382"
local function arc(m,points,w,color)
 for i=2,#points do tube(m,points[i-1],points[i],w,color) end
end
local function hoop(m,cf,r,w,color)
 local last
 for i=0,14 do
  local t=pi*i/7
  local v=cf*V(r*cos(t),r*sin(t),0)
  if last then tube(m,last,v,w,color) end
  last=v
 end
end
local function hero(name,cf,scale)
 local m=group(root,name,C())
 return m,function() m:ScaleTo(scale) m:PivotTo(cf) end
end
local function yak(cf)
 local m,place=hero("Yak",cf,1.47)
 local hide,fur,tip="532F35","784231","AF6440"
 oval(m,0,3.3,0,4.5,4.3,6.4,hide)
 oval(m,0,4.12,1,4.55,3.15,4.6,fur)
 for _,s in {-1,1} do
  for _,z in {-1.75,1.7} do
   oval(m,s*1.28,1.42,z,1.14,2.65,1.3,fur)
   oval(m,s*1.28,.43,z,1.24,.84,1.39,ink)
  end
  for j=-4,4 do
   local x=s*(2.04-.052*j*j)
   oval(m,x,2.78+.18*cos(j),j*.67,1.1,2.8+.48*sin(j*2),1.28,if j%3==0 then fur else hide)
  end
 end
 arc(m,{V(0,4,-2.8),V(.32,3,-3.6),V(.2,1.6,-3.7)},.46,hide)
 oval(m,.16,1.5,-3.7,.94,1.52,.8,tip)
 for i,w in {5.08,5.1,5.12} do
  oval(m,0,4.45,-.4,w,2.45-i*.11,4.46-i*.36,({gold,red,teal})[i])
 end
 for _,s in {-1,1} do
  part(m,C(s*2.28,4.31,-.5)*A(0,0,-s*.21),V(.52,2,3.43),red)
  for j=-2,2 do oval(m,s*2.54,3.28,j*.65-.5,.33,.57,.33,if j%2==0 then gold else teal) end
  part(m,C(s*2.67,4.3,-.4),V(.95,1.53,2.36),if s==1 then "975332" else "AD5835")
  oval(m,s*2.69,5.08,-.4,1.2,.69,2.74,tip)
  for _,z in {-1.21,.38} do part(m,C(s*2.68,4.48,z),V(1.08,1.86,.18),ink) end
  part(m,C(s*3.18,4.43,-.39),V(.12,.47,.55),gold)
 end
 tube(m,V(-2,5.95,-1),V(2,5.95,-1),1.47,teal)
 for _,x in {-1.38,1.38} do tube(m,V(x,5.95,-1),V(x+.23,5.95,-1),1.54,rope) end
 for i,r in {1.26,1.27,1.24} do tube(m,V(-3,2.42,-1.59),V(-3,3.02+i*.19,-1.59),r,if i==2 then iron else ink) end
 hoop(m,C(-3,3.88,-1.59)*A(0,pi/2,0),.57,.1,cream)
 local head=group(m,"Chew",C())
 oval(head,0,4.1,3.03,4.55,4.02,3.4,hide)
 for _,s in {-1,1} do
  oval(head,s*2.25,4.72,3.03,1.8,.92,.72,fur)
  oval(head,s*2.45,4.76,3.26,1.05,.54,.45,"DF826A")
  oval(head,s*2.76,7.1,3.47,.32,.36,.32,cream)
  local horn={V(s*1.47,5.19,3.04),V(s*2.32,5.73,3.08),V(s*2.78,6.39,3.27),V(s*2.76,7.1,3.47)}
  for i=1,3 do
   tube(head,horn[i],horn[i+1],1.04-i*.24,cream)
   oval(head,horn[i].X,horn[i].Y,horn[i].Z,1.1-.23*i,1.1-.23*i,1.1-.23*i,cream)
  end
  oval(head,s*.95,4.22,4.49,.7,.85,.38,ink,"YakEye")
  oval(head,s*.95+.09,4.37,4.68,.21,.23,.11,"FFFFFF","Glint")
 end
 oval(head,0,3.29,4.42,3.12,1.65,1.57,"D79269","Breath")
 for _,s in {-1,1} do
  oval(head,s*.61,3.52,5.13,.36,.25,.19,hide)
  tube(head,V(0,3.01,5.13),V(s*.42,3.10,5.11),.085,hide)
 end
 for i=-3,3 do
  local p=oval(head,i*.49,5.47+.11*cos(i),4.01-.06*i*i,1.27,1.78+.4*cos(i*1.7),1.34,if i%2==0 then fur else tip)
  p.CFrame*=A(0,0,-.28)
 end
 oval(head,0,2.28,3.55,.8,1,.77,gold)
 place()
 return m
end
yak(C(-94,3,-9)*A(0,.98,0))

local function climber(cf,color,pose,scale)
 local m,place=hero("Climber",cf,scale)
 oval(m,0,2.69,0,2.85,2.67,2.01,ink)
 for i=0,3 do oval(m,0,2.04+i*.54,0,3.07-i*.075,.98,2.32,if i==0 then ink else color) end
 part(m,C(0,3,1.14),V(.12,1.81,.1),ink)
 part(m,C(.64,3.25,1.02),V(.63,.38,.15),cream)
 oval(m,0,4.7,0,3.49,3.3,3.24,color)
 oval(m,0,4.68,.54,3.24,2.85,2.88,cream)
 oval(m,0,4.63,.88,2.96,2.62,2.72,"C37654")
 oval(m,0,4.96,1.79,3.11,1.43,1.25,ink)
 oval(m,0,5,1.93,2.81,1.06,1.21,"087593")
 oval(m,0,4.44,2.19,.49,.39,.34,"FB9C70")
 for _,s in {-1,1} do
  tube(m,V(.62*s,4.78,2.41),V(.91*s,5.26,2.31),.12,"8CEDFC")
  tube(m,V(0,4.13,2.14),V(.31*s,4.22,2.13),.085,ink)
  local y=if s==pose then .62 else 0
  oval(m,.8*s,1.42+y,0,1.33,1.68,1.42,iron)
  oval(m,.8*s,.64+y,.32,1.48,1.1,2,ink)
  part(m,C(.81*s,.22+y,.28),V(1.42,.28,1.69),gold)
  for i=-1,1 do part(m,C(.8*s+i*.46,.15+y,1.07),V(.18,.28,.37),iron) end
  local grip=V(s*2.1,if pose==s then 5.09 else 2.62,1.18)
  local shoulder=V(1.14*s,3.37,0)
  for j=0,3 do
   local at=shoulder:Lerp(grip,j/4)
   oval(m,at.X,at.Y,at.Z,1.18,1.19,1.19,color)
  end
  oval(m,grip.X,grip.Y,grip.Z,1,1.16,1,ink)
  if s~=pose and s~=0 and (pose~=0 or s==1) then
   tube(m,grip-V(.26,1.58,0),grip+V(.26,1.59,0),.22,gold)
   tube(m,grip+V(-.63,1.72,0),grip+V(1.02,1.44,0),.26,iron)
   tube(m,grip+V(1.02,1.44,0),grip+V(1.18,1.09,0),.19,iron)
  end
 end
 part(m,C(0,3.15,-1.32),V(2.84,3,1.34),teal)
 oval(m,0,4.56,-1.35,3.1,1.23,1.81,teal)
 for z=1,3 do hoop(m,C(0,3,-1.99-z*.15),1.05,.18,gold) end
 tube(m,V(-1.62,2.82,-2.56),V(1.62,2.82,-2.56),.27,red)
 if pose==1 and cf.X==101 then
  local cam=Instance.new("Attachment")
  cam.Name="ClimberCam" cam.Parent=m:FindFirstChildWhichIsA("BasePart")
  cam.WorldCFrame=CFrame.lookAt(V(0,6.94,1.63),V(0,6.61,2.63))
 end
 place()
 return m
end
climber(C(-97,3,5)*A(0,.9,0),gold,0,1.55)
climber(C(-87,3,-23)*A(0,.95,0),red,-1,1.44)
climber(C(101,42,-54)*A(0,-1,0),red,1,1.67)
climber(C(114,19,-39)*A(0,-1.27,0),gold,-1,1.53)
climber(C(96,4,-25)*A(0,-1.14,0),"00AA97",0,1.44)
for _,v in root:GetChildren() do
 if v.Name=="Climber" and v:GetPivot().X>100 then
  local p=v:GetPivot().Position
  tube(root,p+V(0,-27,-1),p+V(0,21,-1),.32,"ED6A36")
  tube(root,p+V(0,21,-1),p+V(44,24,0),.34,rope)
 end
end

local function tent(cf,scale,color)
 local m,place=hero("Tent",cf,scale)
 local function point(i,j)
  local a,b=(i-2)*pi/8,j*pi/8
  local r=10*cos(b)
  return V(sin(a)*r,.5+8.2*sin(b),cos(a)*r)
 end
 for i=0,15 do
  for j=0,3 do
   local a,b,c,d=point(i,j),point(i+1,j),point(i,j+1),point(i+1,j+1)
   if i>=1 and i<=2 and j<2 then
    if i==1 then tube(m,a,c,.2,ink) end
    if j==1 then tube(m,c,d,.3,cream) end
    if i==2 then tube(m,b,d,.2,ink) end
    continue
   end
   local cloth=if i%4==0 then "FFB02A" elseif i%4==3 then "F67524" else color
   facet(m,a,b,c,cloth,"Fabric")
   if j<3 then facet(m,c,d,b,cloth,"Fabric") end
   if i%2==0 or i==1 or i==3 then tube(m,a,c,.22,ink) end
   if j==0 then tube(m,a,b,.66,ink) end
   if j==1 then tube(m,c,d,.12,"FFCE6B") end
  end
  if i%3==0 then
   local stake=point(i,0)*1.36
   tube(m,point(i,2),stake,.106,cream)
   tube(m,stake-V(0,.7,0),stake+V(0,.28,0),.31,red)
  end
 end
 for _,s in {-1,1} do
  oval(m,2*s,1.11,3,2.85,1.21,8.5,if s==1 then teal else red)
  oval(m,2*s,1.58,.42,2.65,1.33,2.61,cream)
  tube(m,V(s*3.66,.62,9.15),V(s*2.64,6.09,6.72),.6,red)
 end
 tube(m,V(0,.05,0),V(0,.45,0),19.85,ink)
 tube(m,V(0,7,5),V(0,5.35,5),.13,ink)
 local bulb=part(m,C(0,4.77,5),V(1,1.35,1),"FFD377","Lamp","lamp")
 local l=Instance.new("PointLight",bulb)
 l.Color=Color3.fromHex("FFB345") l.Range=13 l.Brightness=1.6
 place()
 return m
end
tent(C(-130,3,-2)*A(0,1.11,0),1.66,"FF8626")
tent(C(-119,3,-30)*A(0,.86,0),1.4,"FF4F22")
tent(C(-158,3,-27)*A(0,1,0),1.61,gold)
tent(C(103,3,-7)*A(0,-1,0),1.35,red)
k.climber,k.yak,k.tent=climber,yak,tent
local m,place=hero("Yeti",C(0,-305,0),2.78)
local white,blue,pink="DAF4FF","7CC8EC","E78087"
oval(m,0,5.1,0,9.1,10,7,white)
oval(m,0,4.7,2,7.4,8.4,4.7,"F8F4DE")
local body=m
local m=group(body,"Head",C())
oval(m,0,10,0,10.7,9.8,9.2,white)
for i=0,16 do
 local t=i*2*pi/17
 oval(m,4.4*cos(t),10+4.1*sin(t),.16,2.47,2.74,5.3,if i%4==2 then "AFDFF4" else white)
end
oval(m,0,9.97,2.26,8.89,7.49,5.72,blue)
oval(m,0,9.98,2.89,8.39,6.91,5.44,"6BAECC")
oval(m,0,8.87,5.06,4.27,2.65,1.87,"ABE7F3")
oval(m,0,9.48,5.89,1.67,1.01,.62,ink)
for _,s in {-1,1} do
 oval(m,1.93*s,10.57,5.17,1.19,1.62,.77,ink,"Eye")
 oval(m,1.93*s-.12,10.86,5.55,.41,.48,.16,"FFFFFF","Gleam")
 oval(m,2.83*s,9.29,4.91,1.18,.61,.64,pink)
 oval(m,5.12*s,10.98,1.77,2.1,2.62,1.55,white)
 oval(m,5.26*s,10.98,2.56,1.28,1.83,.65,blue)
 tube(m,V(0,8.37,5.94),V(.97*s,8.62,5.88),.16,ink)
 tube(m,V(s*1.35,11.86,5.07),V(s*2.46,11.63,4.8),.32,white)
 oval(body,2.52*s,1.2,1,3.81,3.2,5,blue)
 local arm=group(body,if s==1 then "Wave" else "Paw",C())
 for j=0,4 do
  oval(arm,s*(4.04+j*.37),6.87-j*.77,j*.73,3.55,3.97,3.62,if j%2==0 then white else "B9E6F7")
 end
 oval(arm,s*5,4,4.41,3.37,3.48,2.7,blue)
 for j=0,2 do oval(arm,s*(4.12+j),4.89-.24*j,5.49,1.01,1.65,1.16,"98DDF4") end
end
local tuft=group(m,"Tuft",C())
for j=-1,1 do oval(tuft,j*1.15,14.8-.34*j*j,1,2.26,3.42,2.73,white).CFrame*=A(0,0,-.45) end
place()
m.WorldPivot=body:GetPivot()*C(0,22.24,0)
tuft.WorldPivot=body:GetPivot()*C(0,40.7,2.78)
for s=-1,1,2 do
 body[if s==1 then "Wave" else "Paw"].WorldPivot=body:GetPivot()*C(s*11.23,19.1,0)
end
end