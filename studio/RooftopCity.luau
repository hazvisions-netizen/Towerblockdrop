return function(root,kit)
local V,A=Vector3.new,CFrame.Angles
local ink,iron,cream,hot,gold,aqua="282445","526093","FFE1BA","FF5864","FFB347","40ECF1"
local glass,melon,mint="30335F","E57666","50C8A2"
local box,glow,disc,line=kit.box,kit.glow,kit.disc,kit.line
local block,sign=kit.block,kit.sign
local function tree(x,y,z,h,c)
 disc(x,y+h*.3,z,h*.12,h*.6,"81435B")
 box(x,y+h*.75,z,h*.68,h*.85,h*.68,c,"Plant",Enum.PartType.Ball)
end
local function parasol(x,y,z,c)
 disc(x,y+3.8,z,.38,7.6,cream)
 disc(x,y+7.8,z,11,.8,c)
 disc(x,y+8.5,z,8.3,.6,cream)
 disc(x,y+9.2,z,5.2,.8,c)
end
-- Projecting corner piers, recessed glazing, stepped setbacks and balconies on the inward face.
local function roof(x,y,z,w,d,c,trim,style)
 local s=if x<0 then 1 else -1
 local side=x+s*w/2
 block(x,z,y-2,w,d,c,if s==1 then "FFBC95" else "FEDAB5")
 box(x,y-1.8,z,w+3,1,d+3,ink)
 box(x,y-.6,z,w+2,1.2,d+2,trim)
 for _,k in {-1,1} do
  box(x+k*w/2,y+.72,z,1,1.44,d,trim)
  box(x,y+.72,z+k*d/2,w+1,1.44,1,trim)
 end
 for k=-1,1 do
  box(x+k*(w/2-1),y-96,z+d/2,2,187,2,trim)
  box(side,y-96,z+k*(d/2-1),2,187,2,trim)
 end
 for n=1,3 do
  local floor=y-14*n
  if style=="terrace" then
   box(side+s*2,floor,z,5,1,d*.7,trim)
   box(side+s*4,floor+2,z,.55,3.4,d*.7,glass)
   box(side+s*4,floor+3.8,z,.75,.36,d*.7,melon)
   box(side+s*.15,floor+4,z,1,8,6,ink)
   box(side+s*.66,floor+4.5,z,.15,5,4,"DFA492")
  elseif style=="ribs" then
   box(x,floor,z,w+2,1.8,d+2,trim)
   box(x,floor-1,z,w+1,.55,d+3,ink)
  else
   box(side+s*.6,y-25,z+(n-2)*7,2,46,2,trim)
  end
 end
 box(x,y-53,z,w+5,3,d+5,trim)
 box(x,y-55,z,w+6,1,d+6,ink)
 box(x,y-116,z,w+4,120,d+4,c)
 for n=1,3 do box(x,y-56-n*26,z,w+6,2,d+6,trim) end
end
local function hut(x,y,z,c)
 box(x,y+5,z,14,10,9,c)
 box(x,y+10,z,15.6,1,10.6,ink)
 box(x,y+4,z+4.6,5,8,.4,ink)
 box(x,y+4,z+4.9,4,7,.35,iron)
 glow(x,y+6,z+5.1,3,.9,.2,"FFC487")
 disc(x+3,y+11,z,4,1.2,iron)
end

-- Sunset swim club. A floating ring, diving board and pairs of loungers.
do
 local x,y,z=-143,-13,-44
 roof(x,y,z,57,54,"385574","588BA0","terrace")
 box(x+5,y+.5,z,32,1,42,cream)
 box(x+5,y+1,z,29,.25,39,"209ABC")
 glow(x+5,y+1.15,z,27,.16,37,"239EBF")
 for n=-1,1 do
  local a=z+16*n
  parasol(x-19,y,a,if n==0 then gold else hot)
  for _,k in {-4,4} do
   box(x-18,y+1,a+k,10,1,3,cream)
   box(x-22,y+2.1,a+k,4,.8,3,melon).CFrame*=A(0,0,-.62)
  end
  box(x+6,y+1.3,a,9,.05,.42,"8BF7E8")
 end
 disc(x+9,y+1.6,z-7,7,1,hot)
 disc(x+9,y+2.12,z-7,4,.06,"309EBB")
 box(x+23,y+2,z+10,3,4,3,ink)
 box(x+18,y+4,z+10,13,.8,3,cream)
 for _,a in {-21,21} do
  disc(x+24,y+2,z+a,5,4,"D7704F")
  tree(x+24,y+4,z+a,11,mint)
 end
end

-- Greenhouse and trellised orchard on the hill.
do
 local x,y,z=-195,10,-141
 roof(x,y,z,58,62,"493B69","895D76","ribs")
 hut(x-15,y,z-20,melon)
 box(x,y+.25,z+6,49,.5,42,"347273")
 for _,k in {-1,1} do
  box(x+14*k,y+1,z+6,15,2,41,"96515A")
  for n=-1,1 do tree(x+14*k,y+2,z+6+n*13,13+2*n,if n==0 then mint else "288582") end
 end
 for n=1,6 do box(x,y+.66,z-15+n*6,8,.35,4,cream) end
 for _,k in {-1,1} do
  for _,a in {-6,6} do box(x+a,y+5,z+16+5*k,.8,10,.8,ink) end
  box(x,y+10,z+16+5*k,16,.75,1,ink)
 end
 for n=-2,2 do box(x+n*3,y+10.7,z+16,1,.7,14,gold) end
 box(x,y+2,z+16,9,3,2,"96515A")
end

-- Coffee bar on the open side of the avenue, facing the arena.
do
 local x,y,z=-117,-23,-150
 roof(x,y,z,55,51,"593C64","AE6E73","terrace")
 box(x,y+6,z-14,41,12,14,glass)
 box(x,y+2.6,z-5,36,5.2,4,"B35945")
 box(x,y+5.4,z-5,37,.6,5,cream)
 glow(x,y+8.4,z-6.8,32,4,.4,"FFB469")
 for n=-4,4 do
  box(x+4.8*n,y+12,z-10,4.8,1,24,if n%2==0 then hot else cream)
 end
 sign(box(x,y+15,z-4,26,6,1,ink),"BEAN • 19",cream)
 for _,k in {-1,1} do
  box(x+20*k,y+6,z+1,.8,12,.8,ink)
  for _,a in {5,17} do
   disc(x+12*k,y+2,z+a,1,4,iron)
   disc(x+12*k,y+4,z+a,7,.6,cream)
   for _,b in {-5,5} do disc(x+12*k+b,y+1.2,z+a,3,2.4,"E76158") end
  end
 end
 parasol(x+12,y,z+17,gold)
end

-- Full painted basketball court, floodlights and a loose ball.
do
 local x,y,z=98,-25,-138
 roof(x,y,z,62,49,"3D4A75","7586AD","ribs")
 box(x,y+.2,z,56,.4,37,"38808B")
 box(x,y+.44,z,53,.12,34,cream)
 box(x,y+.55,z,52,.12,33,"B75050")
 disc(x,y+.68,z,13,.16,cream)
 disc(x,y+.8,z,12,.14,"D78455")
 box(x,y+.94,z,.55,.1,34,cream)
 for _,s in {-1,1} do
  disc(x+16*s,y+.68,z,12,.14,cream)
  disc(x+16*s,y+.8,z,11,.14,"D78455")
  box(x+21*s,y+.9,z,10,.1,12,cream)
  box(x+21*s,y+1,z,9.3,.12,11,"34828B")
  box(x+28*s,y+6,z,.8,12,.8,ink)
  box(x+26*s,y+11,z,4,.7,.7,ink)
  box(x+24*s,y+12,z,.6,6,10,cream)
  box(x+23.6*s,y+11.5,z,.3,3,5,"B75050")
  disc(x+22*s,y+10,z,3.8,.4,hot)
  disc(x+22*s,y+9,z,2.6,1.8,cream)
  box(x+26*s,y+10,z-21,1,20,1,ink)
  glow(x+26*s,y+20,z-21,6,2,1,"FFCC9D")
 end
 box(x-15,y+2.15,z+7,2.7,2.7,2.7,"FF7C37","Ball",Enum.PartType.Ball)
end

-- LUNA open-air cinema. Screening room, marquee bulbs and tiered seats.
do
 local x,y,z=182,12,-94
 roof(x,y,z,64,54,"433855","815583","terrace")
 hut(x+21,y,z+18,iron)
 box(x,y+10,z-18,53,20,3,ink)
 sign(box(x,y+10,z-16.3,50,17,.5,"241638"),"★  LUNA",aqua)
 for _,k in {-1,1} do
  glow(x,y+10+k*9,z-16,51,.65,.6,"F65386")
  for n=-2,2 do glow(x+25*k,y+10+n*3.6,z-16,.85,1,.5,gold) end
 end
 for n=1,3 do
  local a=z-8+n*8
  box(x-4,y+.5*n,a,39,n,7,iron)
  for _,k in {-1,1} do
   box(x-4+k*10,y+n+1,a,16,2,4,"B33658")
   box(x-4+k*10,y+n+3,a+2,16,4,1,hot)
  end
 end
end

-- Open structural frame and working jib with counterweight, hook and steel load.
do
 local x,y,z=-230,-10,-36
 roof(x,y,z,66,64,"4C4B71","7C7190","fins")
 box(x+9,y+3,z-11,14,6,10,ink)
 for j=-2,2 do box(x+9+j*2.6,y+6,z-11,1.4,.65,9,cream) end
 for j=0,3 do
  box(x-14+j*5,y+.1,z+14,2,.18,14,gold).CFrame*=A(0,-.38,0)
  glow(x+7+j*6,y-7,z+32.1,4,4,.25,"FFBB65")
 end
 for _,a in {-25,25} do
  for _,b in {-25,0,25} do box(x+a,y+12,z+b,2,24,2,"A85F49") end
  box(x+a,y+17,z,2,2,52,"A85F49")
 end
 box(x,y+16,z-12,52,1,25,iron)
 for n=1,4 do box(x+10,y+n*1.5,z+14,22,1.4,5,"A85F49") end
 for _,a in {-2,2} do box(x-13+a,y+30,z,1,60,3,gold) end
 for n=1,7 do
  line(V(x-13+2*(-1)^n,y+(n-1)*8,z),V(x-13-2*(-1)^n,y+n*8,z),1,gold)
 end
 box(x,y+48,z,67,3,4,gold)
 line(V(x-33,y+49,z),V(x-13,y+60,z),.55,ink)
 line(V(x-13,y+60,z),V(x+32,y+49,z),.55,ink)
 box(x-28,y+44,z,8,6,6,iron)
 box(x-8,y+44,z,6,6,7,glass)
 glow(x-13,y+61,z,1.2,2,1.2,hot,"Beacon")
 box(x+15,y+36,z,.5,21,.5,ink)
 box(x+15,y+25,z,3,3,3,gold)
 for _,s in {-1,1} do line(V(x+15,y+25,z),V(x+15+7*s,y+20,z),.4,ink) end
 box(x+15,y+19,z,22,2,4,"A85F49")
end

-- The upper deck crosses the valley just above the build camera's parapet sightline.
-- Car parts share speed and wrap under the tunnel roofs at both ends.
local function moving(p,speed)
 p:SetAttribute("Speed",speed)
 p:SetAttribute("Range",295)
end
do
 local x,y,z=-51,-25,-236
 box(0,y-4,z-12,627,8,70,ink)
 box(0,y-.4,z,625,1,46,"414366")
 -- The southbound ramp sinks into a station, clear of the view down to the bridge.
 local slope=math.atan(.25)
 box(x,y-13,z+65,38,5,87,"414366").CFrame*=A(slope,0,0)
 box(x,y-120,z+110,55,194,35,"43456B")
 box(x,y-7,z+110,56,4,36,iron)
 box(x,y-15,z+117,47,18,20,"191631")
 for n=1,4 do
  box(x,y+.36-4*n,z+23+n*16,1,.24,8,"FFB357").CFrame*=A(slope,0,0)
 end
 for _,k in {-1,1} do
  glow(x,y-7,z+110+k*18,43,.8,.5,"EA895F")
 end
 for _,s in {-1,1} do
  box(x+19*s,y-10,z+65,1.6,1.6,87,cream).CFrame*=A(slope,0,0)
  box(x+23*s,y-15,z+110,7,18,35,iron)
  for _,k in {-1,1} do
   local span=293-x*s
   local a=x+(19+span*.5)*s
   if k==1 then box(a,y-4,z+35,span,8,24,ink) end
   box(a,y+.3,z+35*k,span,1,23,"8F7D93")
   box(a,y+1,z+24*k,span,.6,1.6,cream)
   glow(a,y+1,z+45*k,span,1,1.4,if k==1 then "F59760" else "4EA1B8")
  end
  for n=-3,3 do
   box(x+29*s,y+.32,z+n*5,9,.3,2.1,cream)
   box(x+n*4,y+.34,z+19*s,1.8,.32,6,cream)
  end
  for n=1,4 do
   local a=x+n*51*s
   box(a,y+7,z-25,.7,13,.7,ink)
   box(a,y+13,z-22,.75,.8,7,ink)
   glow(a,y+12.6,z-19,3,1,3,gold)
   box(a,y-101,z,10,186,17,"474160")
  end
 end
 for n=-9,9 do
  if math.abs(n*27-x)>24 then box(n*27,y+.24,z,14,.2,.9,"FFB357") end
 end
 for _,s in {-1,1} do
  for n=0,6 do
   local a=(n-3)*83+12*s
   local b=z+9*s
   local speed=if s==1 then 29 else -26
   moving(box(a,y+2,b,11,3.6,5.2,if n%3==0 then "EA555E" elseif n%3==1 then gold else "55A2C3","Car"),speed)
   moving(box(a-s,y+4,b,6,2,4.9,glass,"Car"),speed)
   moving(glow(a+s*5.6,y+2,b,.6,1.5,5,cream,"Car"),speed)
   moving(glow(a-s*5.6,y+2,b,.6,1.5,5,"FB3540","Car"),speed)
  end
 end
 -- Coffee kiosk, shopfront canopies and a parked patrol car.
 for i,a in {-180,-122,63,119,175} do
  local c=if i%2==0 then "F25E5B" else "2BABB0"
  box(a,y+8,z-38,50,15,16,"463960")
  glow(a,y+6,z-29,45,7,2,"C78160")
  box(a,y+6,z-28,6,11,1,glass)
  box(a,y+11,z-30,52,2,8,c)
  glow(a,y+14,z-29,18,3,1,c)
  box(a,y+16,z-38,53,1,17,ink)
 end
 box(4,y+2,z+34,13,3,6,cream)
 box(4,y+4,z+34,8,2,6,glass)
 for _,k in {-1,1} do glow(4,y+5.5,z+34+1.3*k,2,1.3,2,if k==1 then hot else aqua,"Police") end
 for _,a in {-169,41} do
  box(a,y+1,z+36,48,1,15,"359480")
  for n=-1,1 do tree(a+15*n,y+1,z+36,12+n,"35B787") end
 end
end
-- Canal, stone quay and suspension bridge beyond the crossing.
do
 local x,y,z=-51,-34,-314
 box(0,y-4,z,730,8,62,"286F95")
 box(0,y+2,z-66,710,13,70,"4E476D")
 for n=-1,1 do
  local speed=if n%2==0 then 12 else -10
  local a,b=n*111,z+(if speed>0 then -12 else 12)
  moving(box(a,y+1,b,17,3,7,if speed>0 then melon else iron,"Boat"),speed)
  moving(box(a,y+4,b,10,3,6,cream,"Boat"),speed)
  moving(box(a,y+5,b+3,8,1.4,.6,glass,"Boat"),speed)
  moving(box(a-speed*1.5,y+.25,b,16,.4,5,"7CC8CE","Boat"),speed)
 end
 box(x,y+8.1,z+5,37,2.1,100,iron)
 for n=-2,2 do box(x,y+9.4,z+5+17*n,1,.24,8,cream) end
 box(x,y+17,z-44,44,16,9,"191631")
 box(x,y+26,z-44,51,4,12,iron)
 glow(x,y+25,z-38,37,1,1,"FD995B")
 for _,s in {-1,1} do
  box(x+22*s,y+17,z-44,5,16,12,iron)
  local a=x+17*s
  glow(a,y+9,z,1.6,1,75,gold)
  for _,k in {-1,1} do
   box(a,y+15,z+18*k,2.5,32,3,melon)
   line(V(a,y+30,z+18*k),V(a,y+10,z+37*k),.85,melon)
   line(V(a,y+30,z+18*k),V(a,y+15,z),.85,melon)
   glow(a,y+32,z+18*k,1.5,2,1.5,hot)
  end
 end
end

box(0,-227,0,1980,14,1980,"392B50")
for n=-4,4 do
 glow(n*69,-219,0,2,.5,926,"BA6C5F")
 glow(0,-218,n*76,921,.5,2,"BA6C5F")
end

-- Portal towers cover both traffic turnarounds. Canal boats pass under their rear wings.
for _,s in {-1,1} do
 local x=s*304
 box(x,-127,-251,66,202,137,"4A4675")
 for _,z in {-269,-194,-354} do box(x,-4,z,65,44,18,glass) end
 box(x,25,-275,67,20,180,iron)
 box(x,44,-247,51,19,67,"534779")
 for n=1,3 do glow(x,21+n*4,-184,55,1.1,2,"C98169") end
end

-- Compressed values and fewer lit bands keep depth and contrast behind the playfield.
local rng=Random.new(128)
local colors={"50416F","815483","AA6787"}
for layer=1,3,2 do
 for i=-10,10 do
  local x=i*79+rng:NextInteger(-9,9)
  local z=-315-layer*157+rng:NextInteger(-25,25)
  local y=rng:NextInteger(-45,44+layer*37)
  local w=rng:NextInteger(39,72)
  local c=colors[layer]
  box(x,(y-220)/2,z,w,y+220,60,c)
  if (i+layer)%4==0 then
   box(x,y+8,z,w*.66,16,44,c)
   box(x,y+26,z,2.6,25,3,c)
  elseif (i+layer)%4==1 then
   box(x,y-4,z,w+3,4,63,c)
  end
  if layer==1 and math.abs(i)<=5 then
   for n=1,2 do
    box(x,y-10*n,z+30.5,w*(if i%2==0 then .68 else .42),2.4,1.3,if i%3==1 then "CE897E" else "9A7496")
   end
   box(x+w*.39,y-17,z+31,2.5,34,2,if i%2==0 then "B58093" else "7A879E")
   if i%2==0 then box(x+w*.21,y+7,z,w*.58,14,51,"574573") end
  end
 end
end
for _,s in {-1,1} do
 for j=1,13 do
  local x=s*rng:NextInteger(390,790)
  local y=rng:NextInteger(-48,112)
  box(x,(y-220)/2,225-j*46,57,y+220,51,colors[j%3+1])
 end
end

-- Return skyline wraps behind the crowd. Stagger roof heights across the south avenue.
for _,side in {-1,1} do
 box(side*650,-106,280,95,228,1140,"875984")
 box(side*382,-136,197,97,168,642,"4B4074")
 for i=0,7 do
  local y=rng:NextInteger(-64,91)
  box(side*rng:NextInteger(406,590),(y-220)/2,177+i*75,97,y+220,86,colors[i%3+1])
 end
end
box(0,-95,647,1440,250,70,"8C5D8F")
for i=-7,7 do
 local x=i*79+rng:NextInteger(-12,12)
 local h=rng:NextInteger(-25,136)
 box(x,(h-220)/2,530,77,h+220,92,colors[i%2+1])
 if i%2==0 then glow(x,h-18,483,56,2.5,3,"D88F89") end
 local low=rng:NextInteger(-123,-28)
 box(x,(low-220)/2,271+i%3*36,68,low+220,89,"473665")
 if i%3==1 then box(x,low+5,271+i%3*36,25,10,30,iron) end
end
-- Riverbank silhouettes and lit crowns.
for n=-5,5 do
 local h=rng:NextInteger(-13,38)
 local x=if n==-1 then -51 else n*65
 local w=rng:NextInteger(42,57)
 box(x,(h-220)/2,-386,w,h+220,59,if n%2==0 then "534673" else "625384")
 if n%2==0 then box(x-5,h+5,-386,w*.6,10,36,"6E5986") end
 if math.abs(n)<2 then
  glow(x-w*.43,h-12,-356,1.1,24,2,if n%2==0 then "526787" else "935970")
 end
 for i=1,3 do
  box(x,h-i*10,-356,w*(if i==2 then .36 else .74),2,2,if n%3==1 then "8297AF" else "C4887C")
 end
end
-- Twin sails framing a skywalk, and a ringed observation tower across the canal.
do
 local x,z=-224,-373
 for _,s in {-1,1} do
  local a=x+s*21
  local h=108+s*8
  box(a,(h-220)/2,z,25,h+220,39,"433662")
  box(a,h+8,z,15,16,27,"5A4978")
  glow(a-s*11,h*.5,z+20,2,h,2,"5092A4")
  for n=1,4 do box(a,h-n*13,z+20,14,3,2,"D59382") end
 end
 box(x,76,z,36,10,27,"714F7C")
 glow(x,76,z+14,34,3,2,"E99081")
end
do
 local x,z=216,-386
 disc(x,-64,z,31,312,"50406C")
 for n=0,3 do disc(x,80+n*5,z,47+n*6,5,if n%2==1 then "A87589" else ink) end
 disc(x,101,z,48,8,"625178")
 disc(x,108,z,34,6,"D08578")
 disc(x,126,z,4,31,ink)
 glow(x,142,z,3,3,3,hot,"Beacon")
end
end
