return function(root,kit)
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local white,ink,blue,hot="F5F8FF","232447","406EEF","FF6519"
 local function model(name,parent)
  local m=Instance.new("Model",parent or root)
  m.Name=name
  m.WorldPivot=C()
  return m
 end
 local function suit(name,color,pose,cf,parent)
  local m=model(name,parent)
  local k=kit(m)
  local function oval(x,y,z,w,h,d,c) return k.box(x,y,z,w,h,d,c,"Suit",Enum.PartType.Ball) end
  k.box(0,3,-1.2,2.7,3,1.6,ink)
  k.box(0,3,-1.9,2.32,2.7,.6,color)
  oval(0,2.95,0,3.44,3.49,2.59,white)
  k.disc(0,2,0,2.76,.49,color)
  k.disc(0,4.21,0,3.2,.69,ink)
  k.box(0,3.17,1.28,1.67,1,.28,ink)
  k.glow(-.31,3.17,1.44,.58,.31,.14,"3CDDEA")
  k.box(.47,3.17,1.44,.29,.29,.14,hot)
  oval(0,6.17,0,5.1,4.82,4.66,white)
  oval(0,6.07,1,4.93,3.9,3.74,"FFAE1E")
  local visor=oval(0,6.11,1.41,4.69,3.57,3.59,"121F44")
  visor.Reflectance=.13
  oval(-1.11,7.12,2.61,1.11,.41,.39,"A2D9FE").CFrame*=A(.3,-.3,.4)
  for _,s in {-1,1} do
   k=kit(m)
   k.glow(.7*s,6.05,3.11,.39,.72,.25,"73F6FF","Eye",Enum.PartType.Ball)
   k.box(2.47*s,6,0,.5,1.58,1.58,color,"Comms",Enum.PartType.Cylinder)
   local limb=model(if s==1 then "Right" else "Left",m)
   k=kit(limb)
   local arm=C(s*1.23,3.71,0)*A(if s==1 then -.34 else 0,0,s*pose[2+s])
   oval(0,0,0,1.1,2.43,1.15,white).CFrame=arm*C(0,-.91,0)
   k.disc(0,0,0,1.12,.53,color).CFrame=arm*C(0,-1.39,0)*A(0,0,math.pi*.5)
   oval(0,0,0,1.04,1.15,1.21,ink).CFrame=arm*C(0,-2,0)
   limb.WorldPivot=C(s*1.23,3.71,0)
   local foot=model(if s==1 then "BootR" else "BootL",m)
   k=kit(foot)
   local leg=C(s*.76,1.76,0)*A(s*pose[2],0,s*.11)
   oval(0,0,0,1.27,2,1.36,white).CFrame=leg*C(0,-.51,0)
   foot.WorldPivot=C(s*.76,1.76,0)
   k.box(0,0,0,1.44,.83,1.85,ink).CFrame=leg*C(0,-1.32,.2)
  end
  m.WorldPivot=C()
  m:PivotTo(cf)
  return m
 end
 suit("Scout",hot,{.43,0,2.3},C(-71,4.16,23)*A(0,.36,0))
 suit("Jumper",blue,{1.96,.41,2.16},C(-73,4.15,-20)*A(0,.66,0))
 local cyan,gold,pink="4CFBFF","FFB91D","F33791"
 local drifter=suit("Drifter",pink,{1.37,.84,2.4},C(-84,14,-10)*A(.24,.8,.58))
 local k=kit(root)
 local anchor=V(-81,6,-11)
 k.disc(anchor.X,5.64,anchor.Z,1.5,1.85,ink)
 k.disc(anchor.X,6.4,anchor.Z,1.7,.53,gold)
 k.line(anchor,drifter:GetPivot()*V(0,3,-1.6),.2,hot).Name="Lifeline"

 -- Airlock sill is proud of the curved dome. Pocket doors slide behind the jambs.
 local lock=model("Airlock")
 local d=kit(lock)
 d.box(0,6,0,14,13,1,ink)
 d.box(0,-.47,4,15,.95,10,white)
 d.box(0,-.45,9,14,.57,.29,hot)
 d.box(0,12,3.45,15,1.52,7.74,white)
 for _,s in {-1,1} do
  d.box(6.12*s,5.92,3,2,12,7,white)
  d.box(6.12*s,6,6.5,1.6,10,.36,ink)
  d.glow(6.12*s,6,6.75,.65,8,.32,cyan)
  local door=model(if s==1 then "East" else "West",lock)
  local f=kit(door)
  f.box(s*2.56,5.59,6,5.12,11.18,.77,hot)
  f.box(s*2.56,5.59,6.51,4.43,9.7,.28,white)
  f.box(s*2.56,7,6.74,4.44,3.33,.24,ink)
  f.glow(s*2.56,7,6.92,3.46,2,.21,cyan)
  f.box(s*.45,5.6,6.68,.47,10.62,.22,ink)
  door.WorldPivot=C(s*2.56,5.59,6)
 end
 d.glow(0,12,7.4,8,.62,.28,gold)
 suit("Greeter",pink,{.51,0,2.27},C(0,.06,2.39),lock)
 lock:PivotTo(C(-117,19.5,-21))

 -- Two porters face each other across a braced sample case.
 local porters=model("Porters")
 d=kit(porters)
 d.box(0,3,0,5.1,4.8,4.6,hot)
 for _,s in {-1,1} do
  d.box(0,3+s*2.22,0,5.45,.43,4.93,ink)
  d.box(s*1.64,3,0,.45,5.06,5,white)
  d.box(s*3.1,3,0,1.16,.56,4,ink)
  local worker=suit(if s==1 then "Mint" else "Berry",if s==1 then "13CDA9" else pink,{.16,0,.16},C(),porters)
  for _,hand in {worker.Left,worker.Right} do hand:PivotTo(hand:GetPivot()*A(-1.33,0,0)) end
  worker:PivotTo(C(s*5,0,0)*A(0,-s*1.57,0))
 end
 d.glow(0,3,2.38,1.74,.78,.24,cyan)
 porters:PivotTo(C(-136,1.51,29))

 local repair=model("Repair")
 d=kit(repair)
 local tech=suit("Welder",blue,{.25,.23,.39},C(),repair)
 tech.Right:PivotTo(tech.Right:GetPivot()*A(-1.19,0,0))
 d.line(V(2,3,1.9),V(3,3.45,3.1),.52,ink)
 d.glow(3,3.45,3.1,.54,.54,.54,cyan)
 for i=1,2 do
  d.box(3,2,4+i*1.55,3.9,3.9,3.9,if i==1 then hot else ink,"Tube",Enum.PartType.Cylinder).CFrame*=A(0,math.pi/2,0)
 end
 for i=1,9 do d.glow(3,3.45,3.1,.19,.19,.95,if i%2==0 then gold else cyan,"Spark").Transparency=1 end
 repair:PivotTo(C(123,.05,11)*A(0,-.83,0))

 local golf=model("Golf")
 d=kit(golf)
 local pro=suit("Golfer","18C582",{.51,.12,.41},C(),golf)
 d.line(V(2,2,.6),V(3.7,.5,3),.26,ink).Parent=pro.Right
 d.box(3.7,.5,3,1.32,.65,1,blue).Parent=pro.Right
 d.glow(4.75,.5,3,1,1,1,gold,"GolfBall",Enum.PartType.Ball)
 d.disc(29,.08,3,2.4,.14,ink)
 d.line(V(30,0,3),V(30,6,3),.2,white)
 d.box(31,5.3,3,2,1.4,.17,pink)
 golf:PivotTo(C(134,.1,24))

 suit("Pioneer",gold,{.45,0,.79},C(-98,1.51,27)*A(0,.44,0))
 local flag=model("ColonyFlag")
 d=kit(flag)
 d.disc(0,6,0,.39,12,ink)
 d.glow(0,12,0,.89,.89,.89,gold,"Finial",Enum.PartType.Ball)
 d.box(4.7,9,0,9.4,5.38,.26,blue)
 d.box(4.7,6.57,0,9.43,.58,.34,hot)
 for _,s in {-1,1} do
  d.box(4.7,9,s*.2,3.42,3.42,.18,white).CFrame*=A(0,0,.7854)
  d.glow(4.7,9,s*.32,2.4,2.4,.28,hot,"Sun",Enum.PartType.Ball)
  d.box(4.7,9,s*.49,6,.48,.14,gold).CFrame*=A(0,0,.36)
 end
 flag:PivotTo(C(-98,1.51,27)*A(0,.44,0)*C(2.75,0,.35))

 suit("Chaser",hot,{1.68,.49,2.36},C(95,.1,3)*A(0,-.2,0))
 local tools=model("Runaway")
 d=kit(tools)
 d.box(0,0,0,5.4,2.93,3.16,hot)
 d.box(0,.55,0,5.54,.43,3.38,ink)
 d.box(0,2.4,0,2.7,.39,.55,ink)
 for _,s in {-1,1} do
  d.box(s*1.17,1.87,0,.39,1,.55,ink)
  d.box(s*1.62,.42,0,.52,1.05,3.5,white)
 end
 d.line(V(-2,1,1),V(-2.72,3.28,1),.39,"BCDCFF")
 d.box(-2.72,3.28,1,1.92,.88,.86,ink).CFrame*=A(0,0,.34)
 tools:PivotTo(C(95,1.53,10))

 local satellite=model("Orbiter")
 d=kit(satellite)
 d.box(0,0,0,17,18,15,gold)
 d.box(0,0,6,19,19,5,ink)
 d.box(0,0,9,13,13,3,white)
 d.glow(0,0,11,8,8,3,cyan,"Lens",Enum.PartType.Ball)
 d.disc(0,11,0,5,6,white)
 d.disc(0,15,0,16,3,hot)
 d.disc(0,18,0,1,7,ink)
 d.glow(0,22,0,3,3,3,white)
 for _,s in {-1,1} do
  d.box(s*13,0,0,11,3,3,white)
  d.box(s*34,0,0,36,23,3,ink)
  d.box(s*34,0,0,34,21,3.4,blue)
  for i=0,4 do d.box(s*(17+8.5*i),0,0,.89,22,3.65,white) end
  d.box(s*34,0,0,35,.94,3.6,cyan)
 end
 local meteor=model("Fireball")
 d=kit(meteor)
 d.box(0,0,0,21,19,18,ink,"Iron",Enum.PartType.Ball)
 for i=1,6 do
  local w=23-i*3
  d.glow(0,0,-i*11,w,w,27,if i<3 then "FFEB80" else hot,"Trail",Enum.PartType.Ball)
 end
 for _,m in {meteor,satellite} do
  for _,p in m:GetChildren() do p.Transparency=1 end
  m:PivotTo(C(0,-210,-401))
 end
 for i=1,20 do
  k.box(0,-210,-401,1,1,1,"E4D7EF","Regolith",Enum.PartType.Ball).Transparency=1
 end
end
