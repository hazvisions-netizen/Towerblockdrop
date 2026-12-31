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
-- The west ridge folds forward into blue gullies. The east ridge catches the sun.
local function massif(x,y,z,w,profile,hero)
 local ridge={}
 for i,h in profile do
  local u=(i-1)/(#profile-1)
  local edge=Vector3.new(x+w*(u-.5),y*h,z+10*math.sin(i*2.1))
  local spur=(if i%2==0 then 1 else -1)*rnd(10,26)
  local seam=math.abs(u-.5)
  local run=(u-.49)*w*.33
  local fold=if i%3==0 then .69 else 1
  local row={edge}
  for j,d in {.058,.18,.31,.53,.82,1.55} do
   row[j+1]=edge+V(run*d+spur*d*2,-(y+110)*d*rnd(.92,1.07),d*155*fold+spur*math.min(d*8,1))
  end
  if i>1 then
   local sun=u>.455 or (i%5==2 and seam>.23)
   for j=1,6 do
    local light=sun and (j<3 or i%3==0) and (hero or i%3==0)
    local a,b,c,d=ridge[j],row[j],row[j+1],ridge[j+1]
    local tint=if light then "FF9C3D" else "76A2DA"
    local bright=if light then "FFDC78" else "BEDFFB"
    local dark=if sun then "766677" else "3F517F"
    local cap=j==1 or j==2 and i%4~=1 or j==3 and i%4==0
    facet(range,a,b,c,if cap then bright else dark,"Arête")
    facet(range,a,d,c,if cap or j<5 and i%3==2 then tint else shale[(i+j)%6+1],"Gully")
    if hero and j>=2 and j<=4 then
     local lip=a:Lerp(d,.31)+V(0,0,1)
     local point=b:Lerp(c,.37)+V(0,0,1)
     local toe=lip:Lerp(point,.61)+V(4,-rnd(12,39),8)
     facet(range,lip,point,toe,bright)
     facet(range,lip,toe,toe-V(6,22,0),tint)
     if i%3==1 then
      for k=1,4 do
       local p=lip:Lerp(point,k/5)
       part(range,C(p-V(0,7,0))*A(.06,.2,-.14),V(9,rnd(15,39),9),"88CFEA","HangingIce")
      end
     end
    end
   end
  end
  ridge=row
  if hero and h>.92 then
   part(range,C(edge),V(3,2,3),"FFF0CD","Spindrift").Transparency=1
  end
 end
end
massif(331,411,-415,1004,{.23,.31,.42,.41,.55,.64,.63,.68,.76,.84,.922,.985,1,.968,.91,.86,.76,.68,.66,.59,.51,.46,.47,.34,.31},true)
massif(-429,239,-431,661,{.47,.58,.51,.68,.78,.97,1,.89,.91,.79,.78,.54,.27},false)
massif(-158,214,-486,500,{.24,.45,.73,.79,.84,.86,.84,1,.89,.74,.6,.43,.49},false)
peak(645,-348,185,276,-102,.64,9)
massif(-714,201,-303,456,{.28,.53,.58,.82,.93,.99,.89,.83,.87,.73,.57,.54,.38},false)
massif(-262,123,-302,303,{.28,.44,.68,.74,.7,.93,.96,.88,.84,.57,.44},false)
peak(188,-278,131,210,62,.45,10)
-- Broad rock buttresses in shade behind the cranes.
for j=-7,7 do
 local x=j*62
 local top=rnd(38,59)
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
for i=1,22 do
 local x=-305+i*28
 local bank=group(root,"Cloud",C(x,-31+math.sin(i*.62)*9,-179+math.cos(i)*26))
 for j=1,5 do
  oval(bank,9*j,rnd(-9,1),j*3,49,rnd(13,27),30,if j<3 then "94ACD8" else "CBDDF8").Transparency=.25
 end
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
-- Stepped seracs flank dark clefts, with narrow pools of light at the bottom.
for i=-5,5 do
 local x=i*37
 local y=13+math.sin(i*4)*4
 local cf=C(x,y,-94+math.cos(i)*8)*A(-.14,.17*math.cos(i),.15*math.sin(i))
 local w=rnd(15,24)
 part(glacier,cf*C(0,-52,0),V(w,103,22),"134772","Crevasse")
 part(glacier,cf*C(0,-13,0),V(w+.5,26,23),"1885AA")
 part(glacier,cf*C(0,-3,0),V(w+1,6,23.5),"44C8DC")
 part(glacier,cf,V(w+2,2,24),"B7E2F6")
 for s=-1,1,2 do
  for j=1,4 do
   local h=rnd(8,31)
   local p=cf*C(s*(w*.5-1),-h/2,12-j*.75)*A(.14,.3,.06*s)
   part(glacier,p,V(1.8,h,4),"67DFF2","BlueVein")
  end
 end
 part(glacier,C(x+18,-9,-91),V(15,1.8,28),"139BBB","BlueIce")
 if i==5 then break end
 local rise=4*(math.sin((i+1)*4)-math.sin(i*4))
 local bridge=C(x+18,y+1+rise/2,-90)*A(.03,.15,math.atan(rise/37))
 for s=-1,1,2 do
  part(glacier,bridge*C(0,0,s*2.4),V(29,.6,.54),"F7842B")
  for _,a in {-14,14} do tube(glacier,bridge*V(a,-2,s*2.4),bridge*V(a,4,s*2.4),.38,"F26431") end
  tube(glacier,bridge*V(-14,4,s*2.4),bridge*V(14,4,s*2.4),.27,"FFBB42")
 end
 for j=-7,7 do part(glacier,bridge*C(j*1.88,0,0),V(.63,.41,5.2),"FFF3B5") end
end
for j=-6,6 do
 local x=j*25
 local cf=C(x,-23,-54)*A(.1,math.cos(j)*.23,.09*math.sin(j))
 part(glacier,cf,V(19,43,11),"1F6E9D")
 part(glacier,cf*C(0,20,0),V(20,5,12),"91D7EF")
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
-- Forced perspective, tiny far camp on a descending spur.
for j=1,26 do
 local x=-128+j*6.32
 local y=23+math.cos(j*.45)*3
 local z=-119+math.sin(2*j)*6
 part(glacier,C(x,y-53,z)*A(.065,.22*math.sin(j),0),V(15,105,17),"385B8C","Rampart")
 oval(glacier,x,y-2,z,20,5,20,"A9D9EF")
 oval(glacier,x,y,z,8,7.8,7,({"F24526","FFB238","DC5340","09BFC7"})[j%4+1])
 oval(glacier,x,y+.53,z+2.89,3,3,1.09,"493851")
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
local fall=group(root,"Avalanche",C(-115,107,-109))
local face=group(fall,"Face",fall:GetPivot())
for j=-5,6 do
 local cf=C(j*15+42,-70-j*3,-41)*A(-.12,.022*j,.49)
 part(face,cf,V(28,176,31),if j%2==0 then "353453" else "434265","Headwall")
 part(face,cf*C(0,88,0),V(29,4,33),"8AACD6")
 for i=1,4 do
  local height=102-i*34
  local lip=cf*C(0,height,16)*A(0,.02,-.62+math.sin(j+i)*.14)
  local point=lip*V(-4,15,0)
  facet(face,point,lip*V(-11,-17,0),lip*V(3,-10,6),"454965")
  facet(face,point,lip*V(12,-16,0),lip*V(3,-10,6),"353658")
  if (i+j)%4==1 or i==2 then
   part(face,lip,V(24,5,23),"272642")
   part(face,lip*C(0,2,0),V(24,2,24),"89AEDA")
  end
 end
end
for j=-4,4 do
 local cf=C(j*13,-j*3+math.cos(j*2)*1.3,0)*A(0,j*.027,-.2+.058*math.sin(j))
 local block=group(fall,"Block",fall:GetPivot()*cf)
 part(block,C(),V(14,23,20),"409ED0")
 part(block,C(0,10,0),V(14.7,5,21),"FFE4A9")
 part(block,C(0,6,0),V(14.3,4,20.3),"BFF2FF")
 facet(block,V(-7,6,10.2),V(6,4,10.2),V(-3,-11,11),"76DBF4")
 facet(block,V(5,-8,10.2),V(-6,-10,10.2),V(1,1,11),"327CBC")
 for i=1,3 do
  local h=rnd(6,16)
  part(block,C(i*4-8,6-h/2,10.35)*A(0,0,.1),V(1,h,1),"9BE3F9")
 end
end
end
