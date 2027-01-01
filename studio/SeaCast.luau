-- Original sea cast. Local +X points toward the nose.
return function(root,group,part,box,oval,rod,fan)
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local sin,cos,pi=math.sin,math.cos,math.pi
 local ink,cream,white,sea,gold,orange="101332","FFF0CA","FFFFFF","48DADF","FFBA29","FD6030"
 local function bead(m,p,r,col) return oval(m,p.X,p.Y,p.Z,r,r,r,col) end
 local function arc(m,a,b,c,w,col)
  local last=a
  for i=1,10 do
   local u=i*.1
   local v=a:Lerp(b,u):Lerp(b:Lerp(c,u),u)
   rod(m,last,v,w,col) last=v
  end
 end
 local function eye(m,cf,r)
  local e=group(m,"Eye",cf)
  oval(e,0,0,0,2.2*r,2.34*r,.74*r,ink)
  oval(e,0,.04*r,.12*r,2.05*r,2.16*r,.73*r,cream)
  local pupil=group(e,"Look",C(0,0,.34*r))
  oval(pupil,0,0,0,1.76*r,1.94*r,.62*r,"187896")
  oval(pupil,0,.09*r,.12*r,1.52*r,1.62*r,.58*r,ink)
  oval(pupil,.26*r,.4*r,.4*r,.54*r,.54*r,.13*r,white)
  oval(pupil,-.34*r,-.35*r,.37*r,.23*r,.23*r,.1*r,white)
 end
 local function leaf(m,cf,w,h,d,col)
  return part(m,cf,V(w,h,d),col,"o")
 end
 local whale=group(root,"Whale",C(0,-580,-220))
 local navy,azure,spot="39ACE4","4CBAE5","59FFF8"
 local function rim(m,cf,w,h)
  local prev
  for j=0,22 do
   local a=.31+2.5*j/22
   local v=cf*V(w*cos(a),h*sin(a),0)
   if prev then rod(m,prev,v,1.65,spot).Material=Enum.Material.Neon end
   prev=v
  end
 end
 local head=group(whale,"Head")
 -- Concentric sections share the long axis so the two colour seams stay continuous.
 oval(head,0,0,0,136,84,88,navy)
 oval(head,0,-8,0,135.6,72,89,azure)
 oval(head,0,-22,0,131,48,83,"FFFFDF")
 rim(head,C(0,0,19),61.4,38.5)
 rim(head,C(0,0,-19),61.4,38.5)
 for _,s in {-1,1} do
  local side=group(head,"Cheek",A(0,if s==1 then 0 else pi,0))
  side:SetAttribute("Side",s)
  eye(side,C(20*s,1,41.8)*A(0,s*.21,0),8.3)
  local e=side.Eye
  leaf(e,C(0,0,8),19,19,3,azure).Name="Lid"
  leaf(e,C(0,0,9.5),17,1.45,1.8,ink).Name="Lash"
  leaf(side,C(20*s,13,39.8)*A(0,.22*s,.19*s),14,2.6,3,azure)
  leaf(side,C(7*s,-6,44.7)*A(0,.04*s,0),10,4,1.7,"ED8792")
  for j=1,14 do
   local x=-43+j*5.3
   local y=23+5*sin(j*3.8)
   local z=44*math.sqrt(1-(x/68)^2-(y/42)^2)
   oval(head,x,y,s*z,4+j%3,2+j%2,2,spot,"Glint")
  end
  local last
  for i=0,32 do
   local a=1.27*i/32
   local y=-16+7*(i/32)^6
   local k=math.sqrt(1-((y+8)/36)^2)
   local pos=V(67.95*k*cos(a),y,44.65*k*s*sin(a))
   if last then rod(head,last,pos+(pos-last).Unit*.19,1.67-.02*i,ink) end last=pos
  end
 end
 for i=-7,7 do
  local prev
  for j=0,12 do
   local a,b=i*.186,j*.105
   local v=V(65.7*cos(a)*cos(b),-22-24.25*sin(b),41.7*sin(a)*cos(b))
   if prev then rod(head,prev,v,.73,"DCAB7A") end prev=v
  end
 end
 for i=1,6 do
  local m=group(whale,"Spine"..i,C(-31-i*22,0,0))
  local h=({74,62,49,36,25,17})[i]
  oval(m,0,0,0,if i==1 then 111 else 80,h,h,navy)
  leaf(m,C(0,h*.45,h*.24),if i==1 then 55 else 40,2.3,7,spot).Material=Enum.Material.Neon
  oval(m,0,-h*.21,0,72,h*.64,h*.93,azure)
  oval(m,0,-h*.34,0,69,h*.43,h*.78,cream)
  for _,s in {-1,1} do
   for j=-1,1 do oval(m,j*7,h*.165+sin(i+j)*2,h*.46*s,5,3,2,spot,"Glint") end
   if i==1 then
    local fin=group(m,"Flipper",C(21,-12,s*28))
    fin:SetAttribute("Side",s)
    rim(fin,A(0,s*.58,.51)*C(-34,0,0),41,6.6)
    leaf(fin,A(0,s*.58,.51)*C(-34,0,0),82,13,26,azure)
    leaf(fin,A(0,s*.58,.51)*C(-35,-3,0),77,9,27,cream)
   elseif i==6 then
    local fluke=group(m,"Fluke",C(-10,0,0))
    fluke:SetAttribute("Side",s)
    rim(fluke,A(0,s*.88,0)*C(-28,0,0),38,5.7)
    leaf(fluke,A(0,s*.88,0)*C(-28,0,0),76,11,30,"16BAD1")
    leaf(fluke,A(0,s*.88,0)*C(-31,-2,0),72,8,29,spot)
   end
  end
  if i==2 then leaf(m,C(-5,27,0)*A(0,0,-.78),48,16,10,navy) end
 end
 for _,v in whale:GetChildren() do v:SetAttribute("Rest",whale:GetPivot():ToObjectSpace(v:GetPivot()).Position) end
 local function turtle(parent,name,cf)
  local m=group(parent,name,cf)
  local skin="82D877"
  oval(m,0,-1,0,15,4,12,"F4D977")
  oval(m,0,0,0,15.5,3,12.5,"FFD26B")
  oval(m,0,.8,0,15,8,12,"14585F")
  for i=1,10 do
   local a=i*pi/5
   leaf(m,C(5.36*cos(a),2.93,4.23*sin(a))*A(0,-a,-.48),4.35,1.22,2.92,if i%2==0 then "38AB80" else "78BF65")
  end
  for i=-1,1 do oval(m,i*2.7,4.42-i*i*.3,0,2.6,1.1,4.4,"9BCE46") end
  oval(m,8,1.65,0,7.5,6.9,7.4,skin)
  oval(m,8.93,.38,0,6.13,3.84,6.62,"E0EF9D")
  for _,s in {-1,1} do
   eye(m,C(9.22,2.38,3.22*s)*A(0,if s==1 then .42 else pi-.42,0),1.17)
   oval(m,8.62,.92,3.41*s,1.42,.6,.41,"FC9186")
   bead(m,V(11.62,1.49,.53*s),.29,"287155")
   for _,k in {-1,1} do
    local f=group(m,"Paddle",C(k*4,-.65,s*4))
    leaf(f,C(-1,0,s*3)*A(0,-.47*s,0),3.25,1.39,if k==1 then 10 else 7,skin)
    for j=1,3 do bead(f,V(-.83*j,.48,s*(j+2)),.86,"388D72") end
   end
  end
  arc(m,V(11.55,.68,-2),V(12.91,-.17,0),V(11.55,.68,2),.16,ink)
  return m
 end
 local mom=turtle(root,"Turtle",C(-92,-485,-30)*A(.08,-.36,.08))
 turtle(mom,"Baby",C(0,5.46,0)*A(0,-.18,0)):ScaleTo(.41)
 local oct=group(root,"Octopus",C(-165,-510,-157))
 local red="EF4363"
 oval(oct,0,16,0,50,55,46,red)
 oval(oct,0,3,4,48,32,45,"FF765B")
 for _,s in {-1,1} do
  eye(oct,C(s*10,13,23)*A(0,s*.32,0),7)
  leaf(oct,C(s*10,22,21)*A(0,.32*s,-.24*s),13,2,3,ink)
  oval(oct,s*16,4,21,8,4,2,"EF406A")
  for i=1,5 do oval(oct,s*(3+i*3),34-i,12+i%2,4,2,3,"FFAC62") end
 end
 arc(oct,V(-6,5,26.5),V(0,-3,29),V(7,7,26),1.1,ink)
 for i=1,8 do
  local arm=group(oct,"Arm",A(0,(i+.5)*pi/4,0)*C(0,0,11))
  for j=1,13 do
   local d=12.5-j*.75
   local joint=group(arm,tostring(j),C(0,0,j*5))
   rod(joint,V(0,0,-2.7),V(0,0,2.7),d,red)
   oval(joint,0,0,-2.6,d+.24,d+.24,d+.24,red)
   for _,s in {-1,1} do
    local cf=C(s*d*.22,-d*.44,0)*A(0,0,.29*s)
    leaf(joint,cf,d*.44,d*.22,d*.44,"FFBE98")
    leaf(joint,cf*C(0,-d*.09,0),d*.27,.38,d*.27,"C83A68")
   end
  end
 end
 oct:ScaleTo(.43)
 local diver=group(root,"Diver",C(86,-496,-18)*A(0,-.44,.22))
 oval(diver,0,0,0,4,5.6,3.5,orange)
 oval(diver,0,4,0,7.25,7.1,7.1,gold)
 oval(diver,0,4,1.1,6.85,6.62,5.84,ink)
 oval(diver,0,4,1.6,6.31,6.1,5.42,"279BAD")
 oval(diver,0,3.72,2.02,5.76,5.52,5,"623F45")
 oval(diver,0,3.42,2.4,5.5,4.62,4.64,"FFC88D")
 for _,s in {-1,1} do
  eye(diver,C(s*1.06,3.67,4.51)*A(0,s*.37,0),.57)
  oval(diver,s*1.65,2.97,4.15,.86,.42,.4,"FD887F")
  rod(diver,V(s*3,4,0),V(s*3.82,4,0),2.6,orange)
  rod(diver,V(s*3.82,4,0),V(s*4,4,0),1.7,cream)
  rod(diver,V(s*1.48,.64,0),V(s*2,-.1,2.38),1.38,gold)
  bead(diver,V(s*1.9,-.1,2.6),1.57,ink)
  rod(diver,V(s,-1,0),V(s*1.55,-3.8,-1.75),1.44,ink)
  leaf(diver,C(s*1.55,-4.35,-2.7)*A(-.54,0,0),2.26,.81,4.45,gold)
 end
 arc(diver,V(-.52,3,4.65),V(0,2.57,4.9),V(.52,3,4.65),.12,ink)
 rod(diver,V(0,-2,-2),V(0,2.1,-2),2.63,sea)
 arc(diver,V(0,1.9,-2),V(-5,2,-3),V(-3.5,4,0),.48,ink)
 box(diver,0,0,2.74,3.42,2.18,1.44,ink)
 box(diver,-.96,1.17,2.8,.94,.4,.68,white)
 rod(diver,V(0,0,3.45),V(0,0,4.28),1.79,gold)
 rod(diver,V(0,0,4.28),V(0,0,4.4),1.33,ink)
 bead(diver,V(.23,.21,4.41),.46,sea)
 -- Pearl divers' broken amphora by the western border
 local beach=group(root,"Treasure",C(-72,4.2,21))
 for x=-2,2 do for z=-2,2 do
  part(beach,C(x*1.86,.04,z*1.86)*A(0,pi/4,0),V(1.27,.12,1.27),if (x+z)%2==0 then "249AA8" else "FFB539")
 end end
 for k=1,9 do
  oval(beach,3.5*cos(k),.08,4.2*sin(k),3+k%3,.47+k%3*.1,3,"FFE2A7")
 end
 for i,c in {"FF6868","FA972D","883ACC"} do fan(beach,C(-4.2,.17,i*2-6),.67+i*.23,c) end
 for i=1,7 do
  local v=V(3+.5*cos(i),.76,-3+.56*sin(i))
  rod(beach,v-V(0,.81,0),v+V(0,i*.17,0),.62,"F05289")
  rod(beach,v+V(0,i*.17,0),v+V(0,i*.17+.13,0),.47,"941D72")
 end
 for j=1,3 do
  local m=group(beach,"Shell",C(3*cos(j),.55,3*sin(j))*A(0,j,0))
  for i=-3,3 do leaf(m,A(0,.27*i,.2)*C(.45,0,0),1.2,.36,.26,if i%2==1 then "FEA1A9" else cream) end
  local star=group(beach,"Star",C(3.4,.48,j*2-3))
  for i=1,5 do leaf(star,A(0,i*1.257,.05)*C(.4,0,0),1.19,.26,.41,orange) end
  bead(star,V(0,.12,0),.28,gold)
 end
 local jar=group(beach,"Amphora",C(-1.4,1.38,-1)*A(.06,.42,-1.33))
 oval(jar,0,0,0,2.47,3.23,2.47,"BE5033")
 for i=-1,1 do rod(jar,V(0,i*.48,0),V(0,i*.48+.12,0),if i==0 then 2.54 else 2.41,gold) end
 for i=0,14 do
  local a=i*.314
  part(jar,C(.8*cos(a),1.22,.8*sin(a))*A(0,-a,0),V(.22,1,.27),"C45E36")
  part(jar,C(.8*cos(a),1.72,.8*sin(a))*A(0,-a,0),V(.33,.21,.34),gold)
 end
 for i=1,28 do
  local cf=C(.63+i*.07+cos(i)*.81,.26+(i%4)*.064,-1.72+sin(i)*1.26)*A(0,i,pi/2+.13*cos(i))
  part(beach,cf,V(.09,.61,.61),gold,"c")
  part(beach,cf*C(.057,0,0),V(.04,.43,.43),cream,"c")
 end
 local crab=group(beach,"Crab",C(-.9,.59,2.3)*A(0,.43,0))
 oval(crab,0,0,0,1.78,.97,1.15,orange)
 for _,s in {-1,1} do
  for i=1,3 do
   rod(crab,V(s*.68,0,i*.29-.7),V(1.37*s,-.28,i*.43-.94),.17,orange)
  end
  eye(crab,C(s*.37,.47,.35),.28)
  rod(crab,V(s*.7,0,0),V(s*1.4,.5,.35),.2,orange)
  oval(crab,s*1.44,.61,.39,.76,.6,.54,"FB362A")
  for k=-1,1,2 do leaf(crab,C(s*1.44+k*.19,.89,.4)*A(0,0,-k*.4),.25,.54,.3,orange) end
 end
 for j=1,9 do
  local pod=group(root,"Shoal",if j<=5 then C((if j%2==0 then 1 else -1)*(87+15*j),29+16*j,-94-j*14) else C(46*(j-7.5),-6-j,-79))
  for i=1,13 do
   local m=group(pod,"Fish",C((i%5)*7,7*sin(i*2),6*cos(i)+i))
   local col=if j%2==0 then "FFB621" else "FF7552"
   oval(m,0,0,0,5.4,3.2,1.8,col)
   oval(m,0,0,0,1.24,3.28,1.91,cream)
   for _,s in {-1,1} do
    bead(m,V(1.35,.43,.65*s),.67,ink)
    leaf(m,C(-3,.62*s,0)*A(0,0,-s*.65),2.56,1.16,.49,col).Name="Tail"
   end
  end
 end
 for i=1,10 do
  local m=group(root,"Jelly",C(327*sin(i*6.9),66+53*cos(i*2),-248))
  oval(m,0,0,0,15,10,15,"FD9AFF").Transparency=.23
  oval(m,0,-2,0,13,4,13,"FAA3FC").Material=Enum.Material.Neon
  for j=-2,2 do
   leaf(m,C(2*j,-9,cos(j)*3)*A(0,0,.13*j),1.2,14+3*cos(j),1.2,"BD7BFF")
  end
 end
 for i=1,4 do
  local m=group(root,"Vent",C((i-2.5)*46,4,-36))
  local p=oval(m,0,0,0,1,1,1,sea)
  p.Transparency=1
 end
 -- Stage props are parked below the seabed until their cue.
 local prop=group(root,"Stories",C(0,-440,0))
 local chest=group(prop,"Chest")
 for j=-1,1 do box(chest,0,1.6*j,0,13,1.49,8,if j==0 then "A04131" else "B85931") end
 local lid=group(chest,"Lid",C(0,2,-4))
 for j=1,7 do
  local a=j*pi/8
  part(lid,C(0,3.5*sin(a),4-4*cos(a))*A(-a,0,0),V(13.5,1.85,1),"A0402A")
  for _,s in {-1,1} do part(lid,C(s*5,3.6*sin(a),4-4.2*cos(a))*A(-a,0,0),V(1.3,2,1.2),gold) end
 end
 for _,s in {-1,1} do box(chest,s*5,0,0,1.2,5.1,8.4,gold) end
 box(chest,0,0,4.24,3,3,.6,gold)
 box(chest,0,0,4.63,.7,1.5,.3,ink)
 for j=1,23 do
  local cf=C(4.9*cos(j),2.4+.82*sin(j*7),2.6*sin(j))*A(.1,j,1.42)
  part(chest,cf,V(.48,2.15,2.15),if j%3==0 then "FFF27F" else gold,"c").Material=Enum.Material.Neon
 end
 local hermit=group(prop,"Hermit")
 local friend=crab:Clone() friend.Parent=hermit friend:PivotTo(hermit:GetPivot()) friend:ScaleTo(5.8)
 for _,s in {-1,1} do
  eye(hermit,C(2.3*s,1.8,5),1.8)
  oval(hermit,8.5*s,3.4,2.6,5,4,3,"FF4121")
 end
 oval(hermit,0,6,-1.8,13,13,13,"FFB000")
 rod(hermit,V(0,7,2),V(0,7,4.3),10,"C66A2A")
 rod(hermit,V(0,7,4.3),V(0,7,4.7),8.5,"206387")
 for k=-1,1 do
  rod(hermit,V(k*2,4,4.9),V(k*2,10,4.9),.49,gold)
  rod(hermit,V(-3,7+k,4.9),V(3,7+k,4.9),.49,gold)
  rod(hermit,V(k*4,4,-1),V(k*5.7,4,-1),4.9,"C86A36")
 end
 local puff=group(prop,"Puffer")
 oval(puff,0,0,0,6.7,6.8,6.7,"FFB427")
 oval(puff,0,-1,0,6.7,5.16,6.7,"FFEDBD")
 for j=1,14 do
  local cf=A(0,0,j*pi/7)*C(0,3.44,0)
  part(puff,cf,V(.74,1.81,.73),orange,"o")
 end
 for _,s in {-1,1} do
  eye(puff,C(s*1.25,.56,3)*A(0,.32*s,0),.88)
  leaf(puff,C(s*3.31,-.31,0)*A(0,0,s*.52),2.41,1.5,1.8,orange)
 end
 bead(puff,V(0,-.65,3.41),1.18,"FA6656")
 bead(puff,V(0,-.65,3.88),.61,ink)
 local ray=group(prop,"Manta")
 oval(ray,0,0,0,13,6,10,"26539C")
 oval(ray,0,-1,0,13,4.45,10,cream)
 arc(ray,V(-4,0,0),V(-14,-5,0),V(-21,2,0),.58,ink)
 for _,s in {-1,1} do
  eye(ray,C(4,.34,s*3.51)*A(0,if s==1 then .51 else pi-.51,0),1.22)
  local wing=group(ray,"Wing",C(0,0,s*3))
  wing:SetAttribute("Side",s)
  for k=1,6 do
   leaf(wing,C(-k*.8,0,s*k*1.62)*A(0,-s*.5,0),14-1.9*k,3-.32*k,4.7,"2169B3")
   bead(wing,V(2-k*.96,1.53-k*.16,s*k*1.62),.99,sea)
  end
 end
 for j=1,5 do
  local lamp=group(prop,"Lamp"..j)
  oval(lamp,0,0,0,6,5,6,"C06DED","Shade")
  for k=-2,2 do leaf(lamp,C(k,-3,cos(k))*A(0,0,.14*k),.66,5+cos(k),.65,"FF9BAC") end
  for _,k in {-1,1} do bead(lamp,V(k,0,2.91),.87,ink) end
  local f=root.Shoal.Fish:Clone() f.Name="Follower"..j f.Parent=prop f:PivotTo(prop:GetPivot())
 end
end
