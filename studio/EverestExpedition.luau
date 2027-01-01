return function(root,k)
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local group,part,oval,tube=k.group,k.part,k.oval,k.tube
local sin,cos,pi=math.sin,math.cos,math.pi
local ink,gold,red,white,blue,teal,iron="232642","FFB327","EF4921","FFF1D5","2480BD","039E97","62768A"
local function crate(m,cf,color)
 part(m,cf,V(4,3,3.6),color)
 part(m,cf*C(0,1.46,0),V(4.24,.46,3.86),gold)
 for s=-1,1,2 do part(m,cf*C(s*1.27,0,0),V(.31,3.52,3.94),ink) end
 part(m,cf*C(0,.42,1.86),V(.86,.64,.22),white)
end
local function lamp(m,v)
 tube(m,v,v+V(0,5,0),.38,ink)
 tube(m,v+V(0,5,0),v+V(0,6.68,0),1.37,"FFBD4A").Material=Enum.Material.Neon
 for _,y in {5,6.71} do tube(m,v+V(0,y-.21,0),v+V(0,y+.17,0),1.77,red) end
 oval(m,v.X,v.Y+7,v.Z,1.61,.84,1.61,ink)
end
local function sledge(parent,cf)
 local m=group(parent,"Sled",cf)
 for s=-1,1,2 do
  local x=s*2.36
  tube(m,V(x,0,-6),V(x,0,5),.53,red)
  tube(m,V(x,0,5),V(x,1.3,6.6),.53,red)
  tube(m,V(x,1.3,6.6),V(x,2.12,6.6),.57,gold)
  for z=-4,4,4 do tube(m,V(x,0,z),V(x,1.3,z),.38,ink) end
 end
 for j=-2,2 do part(m,C(j,1.37,0),V(.94,.47,10.7),if parent.Name=="Stories" then "00DBD3" elseif j%2==0 then "B96536" else "EB9950") end
 tube(m,V(-2.36,2.12,6.6),V(2.36,2.12,6.6),.4,ink)
 return m
end
-- Mess tent and a little drying yard.
local mess=k.tent(C(-175,3,7)*A(0,1.28,0),1.78,"EC4134")
mess.Name="Kitchen"
tube(mess,V(-2,11,-4),V(-2,23,-4),1.77,iron)
tube(mess,V(-2,22,-4),V(-2,23,-4),2.11,ink,"Steam")
local camp=group(root,"Mess",C(-153,3,20)*A(0,1.1,0))
for s=-1,1,2 do
 tube(camp,V(s*9,0,0),V(s*9,11,0),.42,iron)
 lamp(camp,V(s*11,0,2))
end
local last=V(-9,10,0)
for i=1,9 do
 local v=V(i*2-9,10-1.61*sin(pi*i/9),0)
 tube(camp,last,v,.17,ink)
 local cf=C((v+last)/2)*A(0,.1,cos(i)*.19)
 local color=({red,teal,gold,blue})[i%4+1]
 part(camp,cf*C(0,-1.29,0),V(1.05,2.71,.33),color)
 part(camp,cf*C(0,-.49,0),V(1.1,.41,.42),white)
 part(camp,cf*C(0,0,0),V(.31,.78,.54),gold)
 oval(camp,cf.X+.39,cf.Y-2.51,0,1.91,1,.53,color)
 last=v
end
part(camp,C(0,3,2),V(11,.52,3.5),"A6603B")
for s=-1,1,2 do
 part(camp,C(s*4,1.45,2),V(.65,3,3),ink)
 tube(camp,V(s*3,3.27,2),V(s*3,4.5,2),1.36,red)
end
tube(camp,V(0,3.26,2),V(0,5.51,2),3.24,iron)
oval(camp,0,5.51,2,3.6,.58,3.6,ink,"Steam")
local man=group(root,"Snowman",C(-87,3,-7)*A(0,1,0))
for i,r in {6.8,5.5,4.64} do oval(man,0,3.95*i-1.33,0,r,r,r,"DFF5FF") end
tube(man,V(0,8,0),V(0,9,0),5.31,red)
part(man,C(-1.41,6.9,2.45)*A(0,0,-.18),V(1,3,.56),red)
tube(man,V(0,12,0),V(0,12.47,0),5.16,ink)
tube(man,V(0,12.4,0),V(0,14.22,0),3.48,teal)
oval(man,0,14.41,0,1.47,1.47,1.47,gold)
tube(man,V(0,10.21,2),V(0,10.09,4.11),.66,"FF8629")
for s=-1,1,2 do
 oval(man,s*.85,10.86,2,.43,.55,.45,ink)
 tube(man,V(s*2,6,0),V(s*5,9,0),.36,"764633")
 oval(man,s*5,9,0,1.57,2,1.48,red)
end
for j=0,2 do oval(man,0,5.97-j*1.21,2.71,.64,.64,.69,ink) end
for i=1,2 do
 local beast=k.yak(C(-89-i*11,1.92,-35)*A(0,1.34,.04))
 beast.Name="Napping"
 local h=beast.Chew
 h:PivotTo(h:GetPivot()*C(0,-.98,0)*A(.12,0,.14))
 for _,v in h:GetChildren() do
  if v.Name=="YakEye" then v.Size*=V(1,.18,1)
  elseif v.Name=="Glint" then v.Transparency=1 end
 end
 oval(root,-89-i*11,3,-35,17,1.38,14,"C1D8F8")
 local sled=sledge(root,C(97+i*11,3.34,18)*A(0,-.65,0))
 crate(sled,C(0,3.3,-2),if i==1 then teal else red)
 crate(sled,C(0,3.3,2),blue)
end
k.climber(C(-105,3,3)*A(0,.41,0),"8547AD",-1,1.59)
k.climber(C(89,3,17)*A(0,-.64,0),blue,-1,1.55)
k.climber(C(131,3,14)*A(0,-1.5,0),red,0,1.58).Name="Guide"
-- Weather station and the upper cable landing.
local mast=group(root,"Weather",C(91,3,-12))
for i=0,2 do
 local a=2*pi*i/3
 tube(mast,V(6*cos(a),0,6*sin(a)),V(0,17,0),.65,iron)
end
tube(mast,V(0,0,0),V(0,39,0),1,ink)
for j=1,8 do tube(mast,V(0,j*4,0),V(0,j*4+2,0),1.15,red) end
for j=-2,2 do part(mast,C(0,15+j,1),V(4.8,.7,3.11),white) end
local spin=group(root,"Anemometer",C(91,42,-12))
for i=1,3 do
 local v=V(5*cos(i*2*pi/3),0,5*sin(i*2*pi/3))
 tube(spin,V(0,0,0),v,.53,gold)
 oval(spin,v.X,0,v.Z,2.81,2.81,2.81,red)
end
local lo,hi=V(90,23,7),V(143,74,-66)
for _,pt in {lo,hi} do
 tube(root,V(pt.X,1,pt.Z),pt,.84,iron)
 tube(root,pt-V(2,0,0),pt+V(2,0,0),2.91,red)
end
tube(root,lo,hi,.53,ink)
local carrier=group(root,"Lift",C(lo))
carrier:SetAttribute("Travel",hi-lo)
for s=-1,1,2 do
 tube(carrier,V(0,0,0),V(s*4,-9,0),.31,gold)
 crate(carrier,C(2.1*s,-7.3,0),if s==-1 then red else teal)
end
part(carrier,C(0,-9,0),V(9.44,.52,5),ink)
for j=0,2 do
 local m=group(root,"Ladder",C(121+j*7,52-j*4,-69+j*23)*A(-.14,-1.1,.13))
 part(m,C(0,-34,-29)*A(.18,.13,.02),V(26,75,22),"4686B3")
 part(m,C(0,3,-35)*A(.18,.13,.02),V(27,4,24),"BAD7F3")
 for s=-1,1,2 do
  tube(m,V(s*2,1,-35),V(s*2,7,-35),.98,red)
  tube(m,V(s*2,6,-35),V(s*2,7,-35),1.19,white)
 end
 for s=-1,1,2 do
  tube(m,V(s*2,0,0),V(s*2,-51,0),.36,gold)
  tube(m,V(s*2,0,0),V(s*2,6,-35),.39,red)
  for i=0,4 do
   local v=V(s*3,-i*10,0)
   tube(m,v,v-V(0,0,28),.72,iron)
   tube(m,v,v+V(0,0,.59),1.21,red)
   tube(m,v,V(s*2,-i*10,0),.26,ink)
  end
 end
 for i=0,22 do part(m,C(0,-i*2.21,0),V(4.31,.42,.54),white) end
end
-- Supply winch and the trail of clues.
local winch=group(root,"Winch",C(66,4.2,17))
for s=-1,1,2 do
 part(winch,C(s*3,2,0),V(.84,4.4,5),red)
 tube(winch,V(s*2.6,3,0),V(s*3.94,3,0),1.4,ink)
 crate(winch,C(s*7,1.69,0),blue)
 lamp(winch,V(s*10,0,-2))
end
for i=-6,6 do tube(winch,V(i*.38,3,0),V(i*.38+.32,3,0),3.8,gold) end
tube(winch,V(4,3,0),V(4,6,0),.67,ink)
tube(winch,V(4,6,0),V(6,6,0),.82,red)
for _,x in {-73,43,76} do
 for i=1,3 do
  local pt=V(x+i*1.38,4.21,if x==43 then 16 else -25)
  tube(root,pt,pt+V(0,3,0),1.11,if i==1 then teal else gold)
  oval(root,pt.X,7.16,pt.Z,1.09,1.23,1.09,iron)
  tube(root,pt+V(0,3,0),pt+V(0,4,0),.4,ink)
 end
 for i=1,2 do
  local at=V(x-3,4.2,if x==43 then 16 else -25)
  local top=at+V(i*2-3,5,0)
  tube(root,at,top,.38,red)
  tube(root,top-V(0,0,1.56),top+V(0,0,1.56),.51,iron)
  tube(root,top+V(0,0,1.56),top+V(0,-.62,1.79),.35,ink)
 end
 for i=1,33 do
  local function v(j) return V(x+2+2*cos(j*.57),4.31+j*.02, (if x==43 then 21 else -21)+1.67*sin(j*.57)) end
  tube(root,v(i),v(i+1),.22,gold)
 end
end
for j=1,6 do
 local x,z=-39+j*5.8, 18+(-1)^j*1.35
 oval(root,x,4.24,z,4.3,.14,3.41,"6D90BC")
 for i=-2,2 do oval(root,x+2.4-.14*i*i,4.29,z+i*.77,1,.14,.71,"6887AB") end
end
for i=-4,4 do
 oval(root,-1+i*.38,4.92,19,1.26,2.71+sin(i),1.12,if i%2==0 then "82D8F6" else "E3F9FF").CFrame*=A(.21,0,-.18*i)
end
-- The hollow between the two banks is an outdoor stage beside bay one.
local bank=group(root,"Snowbank")
for j=-4,4 do
 oval(bank,-101+7*j,5,13,15,10+2*math.cos(j*1.6),9,"DAEAF6")
end
local stage=group(root,"Pass",C(-100,4,22))
for s=-1,1,2 do
 oval(stage,s*28,-2,0,25,10,19,"B9D7F1")
 oval(stage,s*27,0,1,23,6.51,16,"D8ECFA")
 part(stage,C(0,1.49,s*3),V(52,.68,.71),"FF822C")
 for x=-24,24,12 do tube(stage,V(x,1,s*3),V(x,5.72,s*3),.42,ink) end
 tube(stage,V(-24,5.39,s*3),V(24,5.39,s*3),.32,"FFB43A")
end
for j=-12,12 do part(stage,C(j*2,1.4,0),V(1.11,.42,6.41),white) end
local cast=group(root,"Stories")
local function actor(name,m)
 m.Name=name m.Parent=cast
 return m
end
local function player(name,color,pose)
 return actor(name,k.climber(C(0,-305,0),color,pose,2.1))
end
player("Leader","8225FF",1)
player("Tail",teal,-1)
actor("Canopy",k.tent(C(0,-305,0),1.24,"00DCCF"))
player("Dangling","C22BE4",1)
actor("Toboggan",sledge(cast,C(0,-305,0))):ScaleTo(1.73)
player("Rider","FF2485",-1)
player("Thrower",teal,1)
player("Catcher",red,-1)
actor("Shaggy",k.yak(C(0,-305,0))):ScaleTo(2.21)
player("Keeper",gold,0)
local eagle=group(cast,"Eagle",C(0,-305,0))
oval(eagle,0,0,0,5,4,15,"613A33")
oval(eagle,0,1,6,5.5,5.68,6,white)
oval(eagle,0,.3,9,2.72,1.81,3.75,gold)
for s=-1,1,2 do
 oval(eagle,s*1.66,1.76,8,.85,.96,.84,ink)
 local wing=group(eagle,if s==1 then "Starboard" else "Port",eagle:GetPivot()*C(s*1.61,0,1))
 oval(wing,s*8,0,0,19,3,8,"945137")
 for j=1,9 do
  local feather=oval(wing,s*j*2,-.28,-4+j*.28,3,1.96,10+j*.5,if j>5 then ink else "673F3A")
  feather.CFrame*=A(0,-s*j*.098,0)
 end
 oval(eagle,s*1.26,0,-8,3.56,1.75,9,white).CFrame*=A(0,-s*.24,0)
end
end
