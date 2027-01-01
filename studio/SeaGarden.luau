-- The western reef, looking out along the giant clam's axis.
return function(root,group,part,box,oval,rod,fan,wet)
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local sin,cos,pi=math.sin,math.cos,math.pi
 local reef=group(root,"CoralGarden")
 local sand,rose,plum,gold,ink="FFD698","FD496D","903D9A","FFAE23","452963"
 local function shelf(x,y,z,r)
  local m=group(reef,"Ledge",C(x,y,z)*A(0,.78,0))
  for j=1,4 do
   local w=({1,.74,.88,.65})[j]*r
   part(m,C(0,5-j*10,0)*A(.034,j*.62,.05),V(w*1.75,11,w*1.51),({"A55378","593882","765CA0","413872"})[j])
  end
  for j=1,10 do
   local a=j*pi/5
   local cf=C(.82*r*cos(a),-2+sin(3*a),.82*r*sin(a))*A(.16,-a,.17)
   part(m,cf,V(r*.5,5,r*.62),if j%2==0 then "CF856E" else "A76486")
   wet(part(m,cf*C(0,2.44,0),V(.53*r,1.16,.64*r),sand),14,.32)
  end
  wet(box(m,0,.12,0,r*1.51,1.4,r*1.53,sand),17,.26)
  return m
 end
 local pearl=shelf(-101,2.1,-13,18)
 local handRock=shelf(-142,6,-31,22)
 local high=shelf(-117,10,-58,17)
 local near=shelf(-94,-3,15,11)
 local shelfEdge=shelf(-91,-5,-43,10)
 -- Staghorn thickets with forked, cream-tipped prongs.
 local function antlers(m,cf,r,col)
  local coral=group(m,"Staghorn",cf)
  for i=-2,2 do
   local a=V(i*.68,2.6-.52*math.abs(i),sin(i)*.55)*r
   local b=a+V(i*.39,1.65+.39*cos(i*2),.31)*r
   rod(coral,V(),a,.64*r,col)
   rod(coral,a,b,.5*r,col)
   for _,s in {-1,1} do
    local tip=b+V(s*.62,1.2+.35*sin(i+s),.29*s)*r
    rod(coral,b,tip,.4*r,col)
    oval(coral,tip.X,tip.Y,tip.Z,.5*r,.57*r,.5*r,"FFCA77")
    local fork=a+V(.64*s,.82,.6*s)*r
    rod(coral,a,fork,.36*r,col)
    rod(coral,fork,fork+V(0,.66*r,0),.32*r,"FF8B59")
   end
  end
 end
 antlers(high,C(-5,0,-4),5,rose)
 antlers(near,C(-5,0,-2)*A(0,-.35,0),2.35,"FB6533")
 antlers(handRock,C(-14,0,5),2.9,"ED387B")
 -- Flared sponge rims, each dark centre set back from the lip.
 local function pipes(m,cf,r,col)
  local g=group(m,"OrganPipe",cf)
  for i=-3,3 do
   local foot=V(i*.72,0,cos(4*i))*r
   local axis=V(i*.19,1,.15*sin(i)).Unit*r
   local tip=foot+axis*(3.6+1.41*cos(i*2))
   rod(g,foot,tip,1.14*r,col)
   rod(g,tip-axis*.42,tip+axis*.13,1.5*r,"FFCC53")
   rod(g,tip,tip+axis*.16,.99*r,ink)
  end
 end
 pipes(pearl,C(-14,0,3),1.17,plum)
 pipes(high,C(9,0,6),2.85,"FE7340")
 pipes(near,C(3,0,-2),1.42,"AC4FCC")
 pipes(shelfEdge,C(2,0,-2),1.86,rose)
 -- Layered table coral with scalloped orange rims.
 local function tables(m,x,z,r)
  local g=group(m,"TableCoral",C(x,0,z))
  rod(g,V(),V(0,3*r,0),r,"B72A52")
  for i=1,4 do
   local cf=C(0,i*.73*r,0)*A(0,2.26*i,.14)*C(r*.8,0,0)
   part(g,cf,V(3*r,.5*r,2.6*r),"FFAF3F","o")
   part(g,cf*C(0,.15*r,0),V(2.75*r,.39*r,2.37*r),"EA385A","o")
   for j=-3,3 do
    local a=j*.38
    part(g,cf*C(1.32*r*cos(a),0,1.15*r*sin(a)),V(.63*r,.37*r,.71*r),"FF9031","o")
   end
  end
 end
 tables(pearl,14,-4,1.22)
 tables(handRock,13,10,2.9)
 tables(shelfEdge,-6,1,1.9)
 local function flower(m,x,z,r)
  local g=group(m,"Anemone",C(x,.7,z))
  oval(g,0,0,0,4*r,1.34*r,4*r,plum)
  for i=1,12 do
   local a=i*pi/6
   local tip=V(1.84*cos(a),1.8+.54*cos(3*a),1.84*sin(a))*r
   rod(g,V(tip.X*.63,0,tip.Z*.63),tip,.53*r,"A75AE0")
   oval(g,tip.X,tip.Y,tip.Z,.77*r,.77*r,.77*r,"FF80AD")
  end
  oval(g,0,.79*r,0,2.4*r,.87*r,2.4*r,gold)
 end
 flower(pearl,-7,12,1.12)
 flower(pearl,7,13,.8)
 flower(near,1,6,1.36)
 fan(high,C(-11,0,9),3.26,"FFA125")
 fan(handRock,C(11,0,-13),4.9,"B551F6")
 -- A broken stone hand lies palm up. A starfish has settled on its signet.
 local hand=group(handRock,"FallenHand",C(0,4,1)*A(.18,-.36,-.18))
 local stone="F3B978"
 box(hand,0,0,0,17,7,14,stone)
 box(hand,0,0,9,14,7,6,"BE7652")
 for j=0,2 do box(hand,0,0,8+j*1.6,17,9,1.5,if j==1 then "307B9A" else gold) end
 for i=1,4 do
  local x=(i-2.5)*4.1
  local finger=group(hand,"Finger",C(x,1,-6)*A(0,-x*.027,0))
  local length=({6,8,9,7})[i]
  part(finger,C(0,1,-length/2)*A(.31,0,0),V(3.8,4.3,length),stone)
  if i~=1 then
   part(finger,C(0,4.6,-length-.9)*A(1.08,0,0),V(3.66,4,5.8),sand)
   part(finger,C(0,7.45,-length+.2)*A(-.77,0,0),V(3.36,3.7,4.1),stone)
  end
  if i==2 then box(finger,0,2,-3,4.46,5.2,2,gold) end
 end
 part(hand,C(10,1.8,1)*A(0,.63,.52),V(8,5,5),stone)
 part(hand,C(12.9,5,-3)*A(.88,0,0),V(4.7,5,7),sand)
 for i=1,5 do
  part(hand,C(-2,5,-3)*A(0,1.257*i,.06)*C(1.25,0,0),V(3.7,.92,1.26),"FD5539","o")
 end
 rod(hand,V(-7,3.54,4),V(-4,3.54,1),.39,"9F654B")
 rod(hand,V(-4,3.54,1),V(-1,3.54,2),.39,"9F654B")
end
