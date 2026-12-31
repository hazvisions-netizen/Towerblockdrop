return function(root,kit)
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local k=kit(root)
 local box,glow,disc,line=k.box,k.glow,k.disc,k.line
 local pale,ink,aqua,hot,ice="EEF5FF","203566","35EDFF","FF7023","93A6DA"
 local rng=Random.new(129)
 local function rock(x,y,z,w,h,d,c)
  return box(x,y,z,w,h,d,c,"Basalt",Enum.PartType.Ball)
 end
 -- Stepped bowl under the apron. Staggered blocks overlap at the corners.
 box(0,-162,0,2020,24,2020,"7579AF","Mare")
 box(0,-78,511,2020,144,950,"9097C6")
 box(0,-80,-16,164,160,110,"9999BF")
 for i=1,2 do
  local s=i*2-3
  box(242*s,-73,-21,134,146,127,"C9C9EA")
  box(242*s,-5,-24,134,10,121,"DEE4FA")
 end
 for j=1,3 do
  local r=165+j*52
  for i=-8,8 do
   local cf=C(0,0,-198)*A(0,i*.213,0)
   local h=j*45+rng:NextNumber(-6,6)
   local b=box(0,0,0,r*.24,175,80,({"9090BA","AEAED4","C3C5E6"})[j],"Terrace")
   b.CFrame=cf*C(0,h-237.5,-r)
   local v=cf*V(0,h-153,-r+28)
   if i%2==0 or j==3 then rock(v.X,v.Y,v.Z,61,rng:NextNumber(14,43),46,"B7BBE0") end
  end
 end
 for i=1,28 do
  local a=i*math.pi/14
  local x,z=math.sin(a)*740,math.cos(a)*740
  local h=rng:NextNumber(182,345)
  rock(x,-85,z,405,if z>0 then 168 else h,399,({"424976","57618F","737FAD"})[i%3+1])
 end
 -- Switchback roads with inset guidelights.
 local function road(a,b)
  local p=line(a,b,15,"454A78")
  p.Size=V(15,.32,p.Size.Z+3)
  for _,side in {-1,1} do
   local strip=glow(0,0,0,.64,.25,p.Size.Z,"60BEFF")
   strip.CFrame=p.CFrame*C(side*6,.21,0)
  end
 end
 for i=1,24 do
  local function point(j)
   local a=j*math.pi/12
   return V(139*math.sin(a),-149.6,-202+107*math.cos(a))
  end
  road(point(i),point(i+1))
 end
 road(V(-139,-149.5,-202),V(139,-149.5,-202))
 -- Elevated ore route has a clear sightline past the left rail.
 for i=1,16 do
  local a=i*math.pi/8
  local cf=C(-129,-15,-10)*A(0,a,0)*C(0,0,-36)
  box(0,0,0,18,4,16,ink,"Track").CFrame=cf
  for _,s in {-1,1} do glow(0,0,0,17,.5,.8,if s==1 then aqua else hot).CFrame=cf*C(0,2.1,s*7) end
  if i%2==0 then disc(cf.X,-82,cf.Z,7,132,ice) end
 end
 for i=1,5 do rock(-145+i*4,-44,5*i,16,24+i*4,19,"817EB2") end
 for i=1,7 do
  local a=V(-230+i*35,-38+5*i,-145-i*16)
  road(a,a+V(35,5,-16))
  disc(a.X,(a.Y-150)/2,a.Z,6,a.Y+150,ice)
 end
 for _,x in {-60,64} do
  for j=1,6 do
   local p=glow(x+rng:NextInteger(-15,15),-145,-150+rng:NextInteger(-10,12),6,14+j*3,6,if x>0 then "48E8FF" else "FF60C3")
   p.CFrame*=A(.2,j,j*.13-.5)
  end
  for i=1,4 do box(x+10*i,-146,-177,9,8,9,if i==2 then pale else hot) end
 end
 for _,pos in {{-117,-43,45},{-225,-64,51},{-189,-37,39},{-78,-310,26},{-32,-313,22},{-299,-433,33},{-350,-420,26}} do
  local x,z,r=table.unpack(pos)
  local y=if z< -400 then 2 elseif z< -90 then -150 else 0
  local pink=x==-225
  if y==0 then disc(x,-6,z,r+7,13,"8786A9") disc(x,-80,z-17,11,140,ink) end
  disc(x,y+2,z,r*1.1,6,ink)
  disc(x,y+6,z,r,7,pale)
  local band=disc(x,y+9,z,r+.4,3,if pink then "FF559C" else aqua)
  band.Material=Enum.Material.Neon
  rock(x,y+10,z,r,r*.89,r,if pink then "FA62C1" else pale)
  disc(x,y+10,z,r+.36,.94,ink)
  disc(x,y+10+r*.42,z,r*.36,1.6,ice)
  if x<0 and z> -90 then
   for i=-3,3 do
    local a=i*.42
    local q=box(0,0,0,r*.21,5,1.6,ink)
    q.CFrame=C(x,y+10,z)*A(0,a,0)*C(0,0,r*.5)
    glow(0,0,0,r*.17,3,2,if pink then "ABFF4D" else aqua).CFrame=q.CFrame
   end
  end
  if pink then
   for i=-2,2 do rock(x+i*5,y+14,z+24,5,11,5,"83FF64") end
  end
 end
 for _,x in {-211,-151} do box(x,6,-48,12,9,if x==-211 then 47 else 72,pale,"Tube").CFrame*=A(0,if x==-211 then .92 else 1.62,0) end
 box(127,-73,-57,90,146,66,ice)
 for _,x in {92,112,132} do
  local p=box(x,11,-70,18,1,38,"153DCD","Array")
  p.CFrame*=A(.43,0,-.12)
  for j=-2,2 do box(0,0,0,.42,.2,38,"659FFF").CFrame=p.CFrame*C(j*4,.6,0) end
  for j=-2,2 do box(0,0,0,18,.2,.4,"71A7FF").CFrame=p.CFrame*C(0,.62,j*7) end
  disc(x,4,-70,4,14,ink)
 end
 disc(101,8,-31,29,18,pale)
 disc(101,16,-31,30,4,ink)
 disc(101,18,-31,29,1.4,aqua)
 disc(101,23,-31,5,12,hot)
 local dish=Instance.new("Model",root)
 dish.Name="Dish"
 local d=kit(dish)
 for i=1,4 do d.disc(0,i*1.1,0,i*6+4,1.3,if i==4 then pale else ice) end
 for j=1,3 do
  local a=j*math.pi*2/3
  d.line(V(12*math.cos(a),5,12*math.sin(a)),V(0,14,0),.72,ink)
 end
 d.glow(0,14,0,3,3,3,hot)
 dish.WorldPivot=C()
 dish:PivotTo(C(101,28,-31)*A(.61,0,.48))
 disc(157,1,-32,47,3,ink)
 disc(157,2.6,-32,42,.44,hot)
 disc(157,5,-32,15,8,pale)
 rock(157,11,-32,15,11,15,"59C8FF")
 for _,s in {-1,1} do
  line(V(157+s*5,8,-32),V(157+s*13,3,-32),1.4,ink)
  box(157+s*13,3,-32,6,1,3,hot)
 end
 for _,x in {-350,-299} do disc(x,-69,-427,80,142,"747DA5") end
 -- Launch shelf and scalloped pad lights.
 disc(-161,-91,-98,59,118,"797C9E")
 for i,c in {ink,hot,ink,ice} do disc(-161,-33+i,-98,62-i*6,1,c) end
 for j=1,12 do glow(-161+24*math.sin(j*.524),-28,-98+24*math.cos(j*.524),2,3,2,aqua,"Beacon") end
 -- Deck perimeter, seams and low guide strips.
 for i=-6,6 do
  local x=i*12
  box(x,4.04,-22,11.86,.078,12,"939DC3")
  box(x,4.06,16,11.86,.11,6,if i%2==0 then "BCC9E2" else "ADB9D6")
  glow(x,4.14,18,7,.05,.23,aqua)
  box(x,4.8,-40,11,2,1.3,ink)
  glow(x,6,-40,7,.5,1.4,aqua,"Beacon")
  box(x,4.7,38,6,1.4,.7,hot)
 end
 for _,s in {-1,1} do
  box(81*s,4.7,0,1.5,2,77,ink)
  for i=-3,3 do glow(81*s,5.9,i*10,1.4,.5,5,aqua) end
 end
end
