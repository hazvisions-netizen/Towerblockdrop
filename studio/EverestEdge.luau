return function(root,k)
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local group,part,oval,tube,facet=k.group,k.part,k.oval,k.tube,k.facet
local sin,cos,pi=math.sin,math.cos,math.pi
local rng=Random.new(130)
local function rnd(a,b) return rng:NextNumber(a,b) end
local ink,gold,red,cream,blue,iron="22293E","FFAB19","EC422A","FFEFCC","1489CC","526481"
local track=group(root,"SnowTrail")
part(track,C(0,4.055,46),V(164,.13,10),"DFEAF2")
for i=1,62 do
 oval(track,-80+i*2.55,4.12,46+2.6*sin(i*.55),6,.18,4,if i%4==1 then "98CDDE" else "F6F2E7")
end
for i=1,110 do
 part(track,C(-81+i*1.46,4.23,46+2*sin(i*.24)+(-1)^i*.55)*A(0,.31+(-1)^i*.18,0),V(1.18,.04,.64),"92ADC2")
end
local colors={red,blue,gold,"159D79",cream}
local function line(m,a,b,slack,w,color,n)
 local last=a
 for i=1,n do
  local p=a:Lerp(b,i/n)-V(0,slack*sin(pi*i/n),0)
  tube(m,last,p,w,color)
  last=p
 end
end
local function flags(a,b,n,sag,scale)
 local m=group(root,"Bunting")
 local last=a
 for j=1,n do
  local v=a:Lerp(b,j/n)-V(0,sag*sin(pi*j/n),0)
  tube(m,last,v,.23*scale,ink)
  local cf=CFrame.lookAt((v+last)/2,v)*A(0,pi/2,0)
  local pennant=group(m,"Flag",cf)
  for i=1,3 do
   part(pennant,C(0,-(i-.5)*1.34*scale,0),V((last-v).Magnitude*.79,1.39*scale,.095*scale),colors[j%5+1],"Fold"..i)
  end
  last=v
 end
end
for _,s in {-1,1} do
 local top=V(s*89,80,-18)
 tube(root,V(s*89,2,-18),top,.65,ink)
 tube(root,top,top+V(0,1,0),1.06,gold)
 if s==1 then flags(top,V(42,84,-50),10,5,1.26) end
 flags(top,V(s*145,29,0),10,8,1.5)
 tube(root,V(s*145,3,0),V(s*145,29,0),.65,iron)
 if s==1 then tube(root,V(42,3,-50),V(42,84,-50),.46,iron) end
 flags(V(s*80,12,17),V(s*45,10,33),10,2.2,.64)
 tube(root,V(s*80,3,17),V(s*80,12,17),.46,iron)
 tube(root,V(s*45,3,33),V(s*45,10,33),.47,iron)
end
local ledge=group(root,"Ledge")
-- Let the corners fall away into layered outcrops instead of a straight cut.
for _,s in {-1,1} do
 for i=0,10 do
  local x=(87+i*9)*s
  local cf=C(x,-21+1.25*math.sin(i*2),32)*A(0,.12*math.cos(i),.06*math.sin(i))
  part(ledge,cf,V(15,45,10),if i%3==0 then "414868" else "535775")
  oval(ledge,x,2.88,32,15,1.86,11.5,"C2D9F0")
  for j=1,3 do
   local z=34-j*3+rnd(-2,1)
   local r=2.4+1.81*math.sin(i*3+j)
   local p=C(x+j*s,2.91,z)*A(.04,j*.42,.035)
   part(ledge,p,V(7,r+2,6),"4F5270",nil,"oval")
   part(ledge,p*C(0,r/2,0),V(6.96,2.63,5.91),"D5E5F5",nil,"oval")
  end
 end
 for i=1,6 do
  local x=s*(116+i*8)
  oval(ledge,x,2.9,8+math.sin(i)*6,16,3+i%3,14,"C6DBF0")
 end
 tube(ledge,V(42*s,3,-50),V(42*s,-29,-50),.48,iron)
end
for _,s in {-1,1} do
 for j=1,8 do
  local x=s*(33+6*j)
  local z=33.7+math.sin(j)*1.1
  local cf=C(x,5.13,z)*A(.07,rnd(-.52,.52),rnd(-.14,.14))
  part(ledge,cf,V(11,4.6,6),"46435D",nil,"oval")
  part(ledge,cf*C(0,1.48,0),V(10.4,2.24,5.98),"BDD8F5",nil,"oval")
 end
end
-- Under the slab, cap the cliff below the crowd sightline.
for i=-22,22 do
 local x=i*8
 local z=rnd(42,45)
 local w=rnd(10,17)
 local cf=C(x,-32,z)*A(.065,rnd(-.42,.42),rnd(-.08,.08))
 part(ledge,cf,V(w,60,11),if i%2==0 then "434062" else "565579")
 part(ledge,cf*C(0,27,1),V(w+.4,7,13),"639FC6")
 oval(ledge,x,1.46,z,w*1.54,4.98,19,"AECFEA")
 oval(ledge,x+1,2.8,z+4,w*1.32,2.21,11,"CEE5F5")
 if math.abs(x)<84 then part(ledge,C(x,2.08,41.55),V(9,3.8,1.04),"8FBDD9") end
 if i%3~=0 then
  oval(ledge,x,1.13,z+6,w,4,8,"484867")
  oval(ledge,x,2.47,z+6,w*.96,2.85,7.86,"BDD8F6")
 end
 for j=-2,2 do
  local a=V(x+j*1.76,1.37,z+4)
  local b=a-V(.2,rnd(4,17),.1)
  tube(ledge,a,b,rnd(.64,1.7),"84D8ED")
  tube(ledge,b,b-V(.08,2.53,0),.45,"D0F1FA")
 end
end
for s=-1,1,2 do
 for i=1,12 do
  local x=s*(40+i*3.41)
  oval(ledge,x,4.73,36.7,7,1.9+sin(i),2.43,"B5CFED")
  if i%3==0 then oval(ledge,x,5.61,36.8,3,1.3,2.22,"D7EAFF") end
 end
end
for _,x in {-40,49} do
 local stand=group(root,"TrailPost",C(x,4.2,15))
 tube(stand,V(0,0,0),V(0,6.5,0),.36,ink)
 for j=1,3 do
  local cf=C(0,6.6-j*.92,0)*A(0,j*.33,0)
  part(stand,cf,V(4.36,.77,.39),colors[j],"Marker")
  part(stand,cf*C(1.69,0,0)*A(0,0,.76),V(.55,.55,.43),cream)
 end
end
for j=0,28 do
 local x=j*5.3-74
 oval(ledge,x,4.11,-28+math.cos(j),8,rnd(1,3.4),7,"ADC6E3")
end
for j=-8,8 do
 local x=j*9.6
 local cf=C(x,1,-41)*A(.03,rnd(-.21,.21),rnd(-.08,.08))
 part(ledge,cf,V(13,5,5),"474965")
 oval(ledge,x,3.46,-41,14,rnd(1.7,3.8),7.8,"B5CDEC")
 for i=-2,2 do
  local tip=V(x+i*1.52,1,-43)
  tube(ledge,tip,tip-V(.1,rnd(2,7),0),rnd(.38,1.29),"88CDF0")
 end
end
for _,s in {-1,1} do
 for i=1,16 do
  local x=s*rnd(79,85)
  local z=i*4.8-43
  oval(ledge,x,3.22,z,rnd(8,15),rnd(2,5),rnd(7,15),"C9DEF4")
 end
 for i=1,8 do
  local x=s*(40+i*5)
  local z=28+sin(i)*2
  oval(ledge,x,4.05,z,8,rnd(.5,1.4),6,"D0DFF1")
 end
end
-- Wind-carved snow on both sides of the crowd rail.
for i=1,48 do
 local x=rnd(-76,76)
 local z=if i%2==0 then rnd(14,21) else rnd(-34,-27)
 oval(ledge,x,4.12,z,rnd(3,13),.14,rnd(1,3),"C1D5E9")
end
for i=0,82 do
 local x=i*1.8-73
 local z=18+sin(x*.12)*1.6+(-1)^i*.62
 local cf=C(x,4.24,z)*A(0,.22*cos(x*.12)+(-1)^i*.1,0)
 for _,v in {-.34,.22} do part(ledge,cf*C(v,0,0),V(.38,.04,.62),"7D9DC5") end
end
local m=group(root,"Tea",C(-54,4.2,18))
for i=-3,3 do part(m,C(i*1.84,.16,0)*A(0,.018*i,0),V(1.76,.35,rnd(7,8)),"956044") end
for _,s in {-1,1} do
 tube(m,V(s*7,0,-4),V(s*7,5,-4),.44,iron)
 tube(m,V(s*7,4.6,-4),V(s*7,5.12,-4),.51,red)
 for i=1,3 do tube(m,V(s*7,3+i*.29,-4),V(s*7,3.2+i*.29,-4),.74,gold) end
end
line(m,V(-7,3.5,-4),V(7,3.5,-4),1.4,.19,gold,12)
for _,x in {-4.6,-3.1,-1.6} do
 tube(m,V(x,.37,-1.5),V(x,3.8,-1.5),1.21,if x< -4 then gold else blue)
 oval(m,x,3.79,-1.5,1.2,1.14,1.2,cream)
 tube(m,V(x,4,-1.5),V(x,4.7,-1.5),.46,iron)
 tube(m,V(x-.38,4.65,-1.5),V(x+.38,4.65,-1.5),.22,red)
 for _,y in {1,3.22} do tube(m,V(x,y,-1.5),V(x,y+.25,-1.5),1.26,ink) end
end
for _,x in {2.86,6.51} do
 part(m,C(x,1.55,-1),V(3.5,2.4,3.25),if x<4 then red else "33748E")
 part(m,C(x,2.82,-1),V(3.71,.36,3.49),gold)
 for _,s in {-1,1} do part(m,C(x+s*1.21,1.67,-1),V(.27,2.84,3.61),ink) end
 part(m,C(x,2.32,.69),V(1.07,.39,.26),cream)
end
for i=1,3 do
 local a=V(-3, .5+i*.21,1.61)
 for j=1,16 do
  local function at(t) return a+V(cos(t*pi/8)*1.42,0,sin(t*pi/8)*1.36) end
  tube(m,at(j-1),at(j),.26,gold)
 end
end
tube(m,V(1,.33,1.88),V(1,1,1.88),2.13,ink)
tube(m,V(1,1,1.88),V(1,1.27,1.88),1.73,"FF8934","Burner").Material=Enum.Material.Neon
oval(m,1,1.88,1.88,2.52,1.81,2.39,"64788A")
tube(m,V(1,2.46,1.88),V(1,2.74,1.88),1.89,ink)
oval(m,1,2.82,1.88,.54,.47,.54,red)
tube(m,V(1.8,1.74,1.88),V(2.86,2.83,1.88),.49,iron,"Steam")
for i=1,9 do
 local function v(j) return V(1+1.11*cos(j*pi/9),2.19+1.6*sin(j*pi/9),1.88) end
 tube(m,v(i-1),v(i),.2,ink)
end
end
