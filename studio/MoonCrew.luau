return function(root,kit)
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local white,ink,blue,hot="F5F8FF","232447","406EEF","FF6519"
 local function suit(name,color,pose,cf)
  local m=Instance.new("Model",root)
  m.Name=name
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
   k.glow(.7*s,6.05,3.11,.39,.72,.25,"73F6FF","Eye",Enum.PartType.Ball)
   k.box(2.47*s,6,0,.5,1.58,1.58,color,"Comms",Enum.PartType.Cylinder)
   local arm=C(s*1.23,3.71,0)*A(if s==1 then -.34 else 0,0,s*pose[2+s])
   oval(0,0,0,1.1,2.43,1.15,white).CFrame=arm*C(0,-.91,0)
   k.disc(0,0,0,1.12,.53,color).CFrame=arm*C(0,-1.39,0)*A(0,0,math.pi*.5)
   oval(0,0,0,1.04,1.15,1.21,ink).CFrame=arm*C(0,-2,0)
   local leg=C(s*.76,1.76,0)*A(s*pose[2],0,s*.11)
   oval(0,0,0,1.27,2,1.36,white).CFrame=leg*C(0,-.51,0)
   k.box(0,0,0,1.44,.83,1.85,ink).CFrame=leg*C(0,-1.32,.2)
  end
  m.WorldPivot=C()
  m:PivotTo(cf)
 end
 suit("Scout",hot,{.43,0,2.3},C(-71,4.16,23)*A(0,.36,0))
 suit("Jumper",blue,{1.96,.41,2.16},C(-73,4.15,-20)*A(0,.66,0))
 suit("Drifter","E63095",{1.37,.84,2.4},C(87,9,0)*A(.26,-.9,-.59))
 local k=kit(root)
 local cord=k.line(V(81,5,1),V(87,12,0),.19,hot)
 cord.Name="Lifeline"
end
