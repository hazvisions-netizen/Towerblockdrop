return function(root,k)
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local group,part,oval,tube,facet=k.group,k.part,k.oval,k.tube,k.facet
local random=Random.new(130)
local function rnd(a,b) return random:NextNumber(a,b) end
local ice,shade,rock="81DCEF","384579","433F59"
local snow={"FFEDCC","F9F2E3","BCD5F1","94B9E5","D3E6F4"}
local shale={"41446A","343354","444462","59546B","605364","303859"}
local range=group(root,"Range")
-- Irregular concentric contours. The snow line follows the ridges.
local function peak(x,z,h,r,skew,depth,n)
 local summit=V(x,h,z)
 local last
 local ridges={}
 for j=1,n do ridges[j]=rnd(.72,1.19) end
 for step,f in {0,.19,.39,.64,1} do
  local ring={}
  for j=1,n do
   local a=j*math.pi*2/n
   local radius=r*f*ridges[j]*rnd(.91,1.11)
   local drop=f*(h+196)*rnd(.86,1.15)
   ring[j]=summit+V(math.cos(a)*radius+skew*f,-drop,math.sin(a)*radius*depth)
  end
  if last then
   for j,b in ring do
    local next=j%n+1
    local cap=step==2 or (step==3 and (j%3==1 or ridges[j]<.88))
    local lit=if cap then snow else shale
    local c=lit[random:NextInteger(1,#lit)]
    facet(range,last[j],b,ring[next],c,"Ridge")
    if step>2 then
     facet(range,last[j],last[next],ring[next],if step==3 or (step==4 and j%4==0) then snow[3+j%3] else shale[1+j%6],"Ridge")
    end
   end
  end
  last=ring
 end
 if h>245 then
  local p=part(range,C(summit),V(3,2,3),"CDEBFF","Spindrift")
  p.Transparency=1
 end
end
peak(157,-460,426,338,-119,.57,15)
peak(-113,-562,319,330,34,.64,11)
peak(-372,-414,369,256,-11,.56,12)
peak(421,-447,330,317,111,.7,12)
peak(600,-293,251,262,-102,.64,9)
peak(-681,-319,279,358,60,.6,11)
peak(-241,-238,147,159,42,.48,9)
peak(205,-281,164,215,62,.45,10)
-- Broad rock buttresses in shade behind the cranes.
for j=-7,7 do
 local x=j*62
 local top=rnd(39,73)
 local z=-285+math.abs(j)*9
 local a=A(.06,rnd(-.52,.52),rnd(-.35,.35))
 local cf=C(x,top-150,z)*a
 part(range,cf,V(95,300,63),shale[j%6+1],"Cliff")
 part(range,cf*C(0,151,0),V(96,6,65),"7595C9","Cornice")
 for t=1,3 do
  part(range,cf*C(rnd(-25,25),rnd(0,105),36),V(rnd(14,37),rnd(34,80),19),shale[(j+t)%6+1],"Spur")
 end
end
-- Cloud banks, with a lighter scalloped edge and cool underbelly.
for i=0,14 do
 local a=math.pi*i/14
 local p=V(643*math.cos(a),-45+35*math.cos(a*5),692*math.sin(a))
 local l=p+V(-125,-176,-63)
 local r=p+V(155,-201,27)
 local mid=p+V(21,-114,-92)
 facet(range,p,l,mid,"ADC4E9")
 facet(range,p,mid,r,"DFEBFD")
end
part(root,C(0,-207,0),V(2048,5,2048),"A5BDEC","Inversion")
for i=1,34 do
 local a=i*math.pi/17
 local r=rnd(300,565)
 local c=group(root,"Cloud",C(math.cos(a)*r,rnd(-153,-76),math.sin(a)*r))
 oval(c,0,-19,0,364,50,226,"91ADDF")
 for l=-2,2 do oval(c,l*49,rnd(-7,9),rnd(-40,40),rnd(116,197),rnd(40,92),150,"DCE6FE") end
end
for i=-6,6 do
 local c=group(root,"Cloud",C(i*108,rnd(-28,-18),-181))
 oval(c,0,0,0,155,13,58,"A1B9DB")
 oval(c,32,2,4,106,14,43,"BBD6EC")
end
-- Glacier descending from the ledge. Dark gaps are open down to the blue seam.
local glacier=group(root,"Icefall")
for i=-5,5 do
 local x=i*25
 local a=V(x,8+math.sin(i)*3,-88)
 local b=V(x+18,1,-52)
 tube(glacier,a,b,.34,"FF8836")
 tube(glacier,b,b-V(0,18,0),.39,"FFA632")
 tube(glacier,a,a-V(0,48,0),.53,"FFD35C")
 part(glacier,C(a+V(1.93,-1,0)),V(4,2.2,.21),"F6542D")
end
part(glacier,C(0,-143,-110),V(412,24,143),"138DCC","BlueIce","lamp")
for row=1,5 do
 for col=-7,7 do
  local x,z=col*24+rnd(-3,3),-34-row*25+rnd(-4,4)
  local top= -row*12+rnd(-6,6)
  local cf=C(x,top-44,z)*A(rnd(-.14,.14),rnd(-.34,.34),rnd(-.19,.19))
  local w,d=rnd(16,23),rnd(17,28)
  part(glacier,cf,V(w,88,d),"2275AB","Serac")
  part(glacier,cf*C(0,34,0),V(w+.4,18,d+.4),if col%2==0 then "32BBD2" else "4999CB")
  part(glacier,cf*C(0,44,0),V(w+1,3,d+1),snow[(col+row)%3+3])
  if col%2==0 then part(glacier,cf*C(3,35,d*.5+.5),V(1.1,15,.6),ice,"Vein","lamp") end
 end
end
-- High cross-valley catwalk on two outcrops, through the gaps between bays.
for _,x in {-80,-40,0,40,80} do
 local cf=C(x,14,-135)*A(.12,.1,.14)
 for _,s in {-1,1} do
  part(glacier,cf*C(18*s,-81,0),V(9,161,14),"236696")
  part(glacier,cf*C(18*s,-2,0),V(9.5,3,14.5),"75CBDF")
  part(glacier,cf*C(0,0,s*1.9),V(34,.56,.44),"ED8436")
  for _,x0 in {-17,17} do tube(glacier,cf*V(x0,0,s*2),cf*V(x0,3,s*2),.24,"FF9A34") end
  tube(glacier,cf*V(-17,3,s*2),cf*V(17,3,s*2),.22,"FFE859")
 end
 for j=-7,7 do part(glacier,cf*C(j*2,0,0),V(.52,.38,4.3),"FFE7B7") end
end
for _,x in {-107,-63,-12,46,96} do
 local cf=C(x,-1,-65)*A(-.29,.35,.12)
 for _,s in {-1,1} do part(glacier,cf*C(s*1.45,0,0),V(.35,.48,45),"FFD25D") end
 for j=-13,13 do part(glacier,cf*C(0,0,j*1.6),V(3,.34,.27),"FFE7B7") end
end
oval(glacier,-35,-81,-161,147,22,70,"C9E6FF")
for j=1,24 do
 local a=j*2.4
 local r=math.sqrt(j)*6
 oval(glacier,-35+math.cos(a)*r*1.9,-70-r*.07,-161+math.sin(a)*r,8,6,7,({"FF6331","FFBD25","DA344C","10A7A5"})[j%4+1])
end
local wall=group(root,"IceWall")
for i=0,8 do
 local cf=C(141+i*5,9+14*math.sin(i*.77),-89+i*10)*A(.09,-.48,-.19)
 part(wall,cf,V(29,85,29),"5FA6CC")
 part(wall,cf*C(0,43,0),V(31,4,31),"DFEFFA")
 for b=1,3 do part(wall,cf*C(-15,rnd(-13,19),b*7-14),V(2,rnd(16,39),3),if b==1 then ice else "8AD0EC") end
end
-- A ridge tent cluster at the horizon of the building camera.
for j=1,9 do
 local x=-121+j*9.5
 local y=14+math.cos(j*.45)*4
 local z=-171+math.sin(2*j)*9
 oval(glacier,x,y-75,z,34,150,32,"456395")
 oval(glacier,x,y-2,z,21,5,20,"9BC7E5")
 oval(glacier,x,y,z,8,6.7,7,if j%2==0 then "F28234" else "FFB844")
 oval(glacier,x,y+.53,z+2.89,3,3,1.09,"634454")
end
for _,x in {-132,132} do
 part(root,C(x,-61,-5),V(104,122,85),rock)
 part(root,C(x,.5,-5),V(104,5,85),"B1CAEA")
end
part(root,C(0,-71,0),V(162,140,81),shade)
part(root,C(0,4.12,-1.7),V(163.9,.07,79.2),"ABC5E3","Snow")
-- Lower snowfields and rope route, visible just beyond the rear rail.
for i=-9,9 do
 local x=i*17
 local cf=C(x,rnd(-19,-10),-111+math.sin(i)*13)*A(.12,rnd(-.46,.46),rnd(-.24,.24))
 part(glacier,cf,V(17,33,26),"367FAE","Shelf")
 part(glacier,cf*C(0,15,0),V(17.3,5,27),"67CEE0")
 part(glacier,cf*C(0,18,0),V(18,2,28),"B4D3EF")
end
local fall=group(root,"Avalanche",C(-137,144,-150))
local face=group(fall,"Face",fall:GetPivot())
for j=-2,2 do
 local cf=C(j*21,-104+math.cos(j)*10,-35)*A(-.085,.15*j,-.19*j)
 part(face,cf,V(31,238,28),"353350","Headwall")
 part(face,cf*C(0,118,0),V(32,5,29),"82A4CC")
 local crest=cf*V(5,119,14)
 facet(face,crest,cf*V(-12,48,14),cf*V(6,75,21),"464561")
 facet(face,crest,cf*V(14,58,14),cf*V(6,75,21),"272640")
 for i=1,3 do
  local shelf=cf*C(-4+i,107-i*21,15)*A(0,.03,.16*i)
  part(face,shelf,V(12,4,6),"514E69")
  part(face,shelf*C(0,2,0),V(12.3,1,6.3),"90B7D9")
 end
end
for j=-3,3 do
 local cf=C(j*9,math.cos(j)*1.7,0)*A(0,j*.05,-.04*j)
 local block=group(fall,"Block",fall:GetPivot()*cf)
 part(block,C(),V(9.4,18,17),"62BDE6")
 part(block,C(0,9.2,0),V(9.6,3,18),"FFF1CE")
 part(block,C(-2,-1,8.55),V(1.4,10,.3),"A0E8F8")
end
end
