-- DA-129 • the bowl, two rover circuits, low-gravity mine and orbital terminal.
return function(root,kit)
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local rng=Random.new(129)
 local rand=function(a,b) return rng:NextNumber(a,b) end
 local k=kit(root)
 local box,glow,disc,line=k.box,k.glow,k.disc,k.line
 local pale,ink,aqua,hot,ice,gold="FFF5DF","262844","45D9ED","FE742A","9197B2","FFBC58"
 local stone={"72677B","94828B","A399A6","665C77","AF9DA0","85849B"}
 local function chip(x,y,z,w,h,c)
  local p=box(x,y,z,w,h,w*rand(.63,1.4),c or stone[rng:NextInteger(1,6)],"Shard",if w>12 and w<22 then Enum.PartType.Wedge else nil)
  p.CFrame*=A(rand(-.4,.4),rand(0,6),rand(-.5,.5))
  if w>=22 and w<=40 then
   p.Size=V(w,math.clamp(h,12,21),p.Size.Z)
   p.CFrame=C(x,y-4,z)*A(.12,p.Orientation.Y*math.pi/180,.13)
  end
 end
 local function hollow(x,y,z,w,n)
  disc(x,y+.25,z,w,.8,"AFA0A4")
  disc(x+w*.022,y+.69,z,w*.88,.28,"645975")
  disc(x+w*.054,y+.88,z,w*.71,.2,"82778A")
  for i=1,n do
   local a=i*6.28/n+rand(-.3,.3)
   chip(x+w*.467*math.sin(a),y+1,z+w*.467*math.cos(a),w*rand(.06,.16),math.min(1.8,w*.08))
  end
 end
 disc(0,-162,0,1930,24,"645D79")
 box(0,-93,241,906,144,406,"898397","Lowlands")
 -- Interlocking lava lobes break up the plateau outline in the high launch shot.
 for j=-6,6 do
  local x,z=j*86,445+math.cos(j*1.6)*44
  disc(x,-97,z+48,296+(j%3)*31,124-j%3*5,"6B6481")
  disc(x,-87,z,239+(j%4)*19,129-j%3*.6,"847E94")
  for m=1,3 do
   local p=box(x+30*m-60,-33,z+70+24*math.sin(m+j),95,22,74,stone[(m+j)%6+1],"Scarp",Enum.PartType.Wedge)
   p.CFrame*=A(0,j*.37+m,0)
  end
 end
 for _,s in {-1,1} do
  for j=0,4 do
   local x,z=s*(460+math.sin(j*2)*27),125+j*80
   disc(x+62*s,-95,z,289,126,"756F89")
   disc(x,-87,z,216+j%2*22,130,"8B8499")
   for m=1,3 do chip(x+s*65,-26,z+m*16-30,rand(19,32),rand(10,18)) end
  end
 end
 -- A pair of tyre grooves and low sodium marker posts lead to the wreck.
 local trail={{-336,46},{-294,69},{-269,104},{-273,168},{-243,201},{-183,207},
  {-159,248},{-167,305},{-144,346},{-84,360},{-66,418},{-12,438},{58,427},
  {134,441},{181,419},{189,366},{216,332},{265,324},{301,286},{311,268}}
 for i=2,#trail do
  local a,b=trail[i-1],trail[i]
  local p=line(V(a[1],-20.58,a[2]),V(b[1],-20.58,b[2]),16,"655970")
  p.Size=V(16,.46,p.Size.Z+5)
  for _,s in {-1,1} do
   box(0,0,0,2,.24,p.Size.Z,"958593").CFrame=p.CFrame*C(s*4,.31,0)
  end
  local q=p.CFrame*V(11,0,0)
  box(q.X,-17,q.Z,2,8,2,ink)
  glow(q.X,-12,q.Z,3.4,3,3.4,gold)
 end
 -- Eroded foreground and horizon. Wide low facets stay under the crowd.
 rng=Random.new(129) -- Keep the established crater layout independent of the new lowlands.
 for i=1,26 do
  local a=i*.24166
  local x,z=math.sin(a)*742,math.cos(a)*742
  local h=if z> -210 then rand(-36,-6) else rand(4,103)
  local p=box(x,h-125,z,390,250,360,if i%2==0 then "554F6B" else "655F76","Horizon",Enum.PartType.Ball)
  p.CFrame*=A(0,a,0)
  if z< -310 then
   chip(x,h-36,z,135,143,"585475")
   chip(x+44,h-29,z+81,91,104,"716986")
  end
 end
 for i=-4,4 do
  for j=1,3 do
   local x,z=i*114+rand(-21,21),j*133+rand(-49,22)
   hollow(x,-21,z,rand(36,111),5)
   chip(x+42,-22,z+25,15,12)
   chip(x+58,-22,z+15,10,9)
  end
 end
 -- Broken, layered escarpments. Each ledge overlaps the one behind it.
 for j=1,3 do
  local r=165+j*52
  for i=-9,9 do
   local cf=C(0,0,-198)*A(0,i*.211,0)
   local y=j*43+rand(-11,9)-150
   local tint=if math.abs(i)<=3 then ({"584E66","655874","716882"})[j] else ({"807387","9E8D98","AEA4AB"})[j]
   local function ledge(dx,dy,dz,w,h,d,c,tilt)
    local p=box(0,0,0,w,h,d,c,"Terrace")
    p.CFrame=cf*C(dx,y+dy,-r+dz)*A(0,0,tilt or 0)
   end
   ledge(0,-85,0,r*.247,170,80,tint)
   ledge(-3,-20,41,r*.22,6,6,if math.abs(i)<4 then "544B63" else "6D637A",rand(-.09,.09))
   ledge(4,-4,38,r*.181,9,13,if math.abs(i)<4 then "776883" else "BAA8A7",rand(-.13,.13))
   for m=1,5 do
    local p=cf*V(rand(-.11,.11)*r,y-2,-r+rand(4,47))
    local w=if m==1 then rand(22,40) else rand(4,19)
    chip(p.X,p.Y,p.Z,w,w*rand(.5,1.3),if math.abs(i)<4 then tint else nil)
   end
  end
 end
 -- Far supply station and its old wreck.
 for _,x in {208,255,302} do
  local z=-432+(x-208)*.74
  disc(x,-66,z,71,168,"71637C")
  for j=1,10 do
   local cf=C(x,-17,z)*A(0,j*.628,0)*C(0,0,35)
   box(0,0,0,4,69,4,ice).CFrame=cf
   glow(0,0,0,2,7,5,gold).CFrame=cf*C(0,22,0)
  end
  for _,y in {-29,0,13} do disc(x,y,z,74,3,ink) end
  disc(x,19,z,60,5,ink)
  disc(x,24,z,44,9,pale)
  box(x,28,z,44,32,44,pale,"Outpost",Enum.PartType.Ball)
  disc(x,29,z,45,4,ink)
  for j=-2,2 do
   glow(0,0,0,6,2.8,2,gold,"Window").CFrame=C(x,29,z)*A(0,j*.43,0)*C(0,0,22)
  end
  disc(x,51,z,1.5,19,hot)
  glow(x,61,z,4,4,4,"FF6760","Beacon")
 end
 local wreck=C(328,-15,261)*A(.12,.49,-.57)
 for i,v in {{0,25,20,ink},{5,28,9,"C98250"},{10,19,5,ice},{13,15,4,ink}} do
  box(0,0,0,v[2],v[3],v[2],v[4],"Wreck").CFrame=wreck*C(0,v[1],0)
 end
 for j=1,4 do
  local cf=wreck*A(0,j*1.57,0)
  line(cf*V(0,3,10),cf*V(0,-8,26),3,"CC8053")
 end
 for i=1,9 do chip(317-i*8,-20,260+i*5,rand(4,13),6,"694E54") end
 -- Framed service shafts under the shared plot deck and both colony shelves.
 for _,v in {{0,-16,163,109},{-239,-23,134,120},{240,-23,134,120},{128,-50,88,80}} do
  local x,z,w,d=table.unpack(v)
  box(x,-77,z,w-12,153,d-12,"494461","Vault")
  for j=0,3 do
   local cf=C(x,0,z)*A(0,j*math.pi*.5,0)
   local width,depth=if j%2==0 then w else d,if j%2==0 then d else w
   local face=cf*C(0,0,depth*.5-3)
   local function plate(u,y,f,l,h,b,c)
    box(0,0,0,l,h,b,c,"Bulkhead").CFrame=face*C(u,y,f)
   end
   plate(0,-6,0,width,12,6,ice)
   plate(0,-13,0,width,3,5,hot)
   plate(0,-78,-1,width,9,4,"6E6A87")
   plate(0,-139,-1,width,17,4,ink)
   local n=math.ceil(width/36)
   local span=width/n
   for m=1,n do
    local u=(m-.5)*span-width*.5
    plate(u,-5,3,span*.76,4,.4,ink)
    plate(u,-5,3.3,span*.52,1.25,.32,if m%2==0 then aqua else gold)
    plate(u-span*.47,-79,-1,4,134,6,"8D8291")
    plate(u,-42,-2,span*.63,44,4,if m%2==0 then "363551" else "5A546C")
    line(face*V(u-span*.43,-83,1),face*V(u+span*.43,-131,1),3.4,"81778A")
    if m%2==1 then
     plate(u,-42,1,6,58,4,ink)
     plate(u,-42,3,3,56,1,"CF7344")
    end
   end
  end
 end
 -- Equipment bays visible looking along the rear of the slab.
 for x=-66,66,22 do
  box(x,.34,-54,20,.76,23,"5A5973")
  box(x,1,-54,12,.8,12,ice)
  for _,z in {-46,-63} do
   box(x,1.56,z,22,1.4,1.4,if z==-46 then hot else pale,"Conduit",Enum.PartType.Cylinder)
   box(x+7,1.56,z,1,2,2,ink,"Collar",Enum.PartType.Cylinder)
  end
  disc(x-6,1.12,-50,5,1,ink)
  disc(x-6,1.75,-50,3.7,.42,gold)
  line(V(x+5,2,-46),V(x+8,1.3,-54),.62,ink)
  line(V(x+8,1.3,-54),V(x+4,2,-63),.62,ink)
  for _,s in {-1,1} do
   box(x+s*8,.82,-54,1,.3,17,gold)
   box(x+s*6,1,-61,1.6,2,3,ice)
  end
  for n=0,4 do box(x,1.86,-57+n*2,9,2,1.2,ink) end
  glow(x,2.1,-64,7,1,1,aqua)
 end
 -- Pitted mare and ejecta. Kept off the vehicle lanes.
 for _,v in {{-67,-197,52},{-50,-258,38},{82,-229,43},{0,-349,59},{-100,-331,51},{52,-329,22},{140,-109,35},{-121,-117,28},{-8,-177,33},{-170,-232,33}} do
  hollow(v[1],-150,v[2],v[3],7)
 end
 for j=1,102 do
  local x,z=rand(-182,182),rand(-360,-94)
  local r=(x/139)^2+((z+202)/107)^2
  if math.abs(r-1)>.28 and (z< -180 or x< -22) then chip(x,-150,z,rand(2,13),rand(3,9)) end
 end
 local function road(a,b,w,id)
  local p=line(a,b,w,"403A54")
  p.Size=V(w,.52,p.Size.Z+3)
  for _,s in {-1,1} do
   box(0,0,0,.62,.24,p.Size.Z,if s==1 then gold else ice).CFrame=p.CFrame*C(s*(w/2-1),.32,0)
   box(0,0,0,1.45,.12,p.Size.Z,"63586B").CFrame=p.CFrame*C(s*4,.31,0)
  end
  if id%2==0 then
   local v=p.CFrame*V(w*.5,0,0)
   disc(v.X,v.Y+3,v.Z,.9,6,ink)
   glow(v.X,v.Y+6,v.Z,2.4,1.7,2.4,gold,"Lamp")
  end
 end
 for i=1,28 do
  local function point(j)
   local a=j*math.pi/14
   return V(139*math.sin(a),-149.6,-202+107*math.cos(a))
  end
  road(point(i),point(i+1),18,i)
 end
 for i=1,16 do
  local cf=C(-129,-15,-10)*A(0,i*math.pi/8,0)*C(0,0,-36)
  box(0,0,0,18,4,18,ink,"Track").CFrame=cf
  for _,s in {-1,1} do
   glow(0,0,0,17,.5,.8,if s==1 then aqua else hot).CFrame=cf*C(0,2.1,s*8)
   box(0,0,0,16,.25,1.4,"55516B").CFrame=cf*C(0,2,s*4)
  end
  if i%2==0 then disc(cf.X,-82,cf.Z,7,132,ice) end
 end
 -- Launch drum, catwalk ribs and scalloped pad lights.
 disc(-173,-91,-101,59,118,"625975")
 for i,c in {ink,hot,ink,ice} do disc(-173,-33+i,-101,62-i*6,1,c) end
 for j=1,12 do
  local cf=C(-173,-28,-101)*A(0,j*.524,0)
  glow(0,0,0,2,3,2,aqua,"Beacon").CFrame=cf*C(0,0,24)
  box(0,0,0,5,108,4,if j%2==1 then ice else "CE774F").CFrame=cf*C(0,-60,29)
 end
 for i=1,3 do disc(-173,-35-i*29,-101,64,5,ink) end
 local function vehicle(name,x,y,z)
  local model=Instance.new("Model",root)
  model.Name=name
  model.WorldPivot=C(x,y,z)
  return kit(model)
 end
 -- Crystal quarry. The two ore shuttles share a loading lane beside the belt.
 for _,v in {{-82,-163,"FE68B0"},{80,-177,"55EAD7"},{11,-135,"FF9046"}} do
  local x,z,c=table.unpack(v)
  disc(x,-149,z,28,3,"51475D")
  for i=-2,2 do
   local p=glow(x+i*4,-144,z+i%2*6,5,rand(15,30),5,c,"Ore")
   p.CFrame*=A(.21,i,-i*.29)
   box(0,0,0,5,5,5,pale,"Facet",Enum.PartType.Wedge).CFrame=p.CFrame*C(0,p.Size.Y/2+2,0)
  end
 end
 local drill=vehicle("Drill",16,-132,-169)
 for j=1,7 do
  drill.disc(16,-149+j*3,-169,j*2+1,3,if j%2==0 then hot else ice)
  drill.box(0,0,0,4,3,3,ink).CFrame=C(16,-149+j*3,-169)*A(0,j,0)*C(0,0,j)
 end
 drill.disc(16,-119,-169,6,20,ink)
 for _,s in {-1,1} do
  line(V(16+s*16,-150,-169),V(16+s*5,-107,-169),3.4,hot)
  box(45,-146,-146+s*4,83,2,1,ice)
 end
 box(16,-107,-169,21,5,12,gold)
 glow(16,-103,-169,4,3,4,"FF5339","Beacon")
 box(47,-140,-158,55,4,7,ink)
 for i=0,10 do
  box(23+i*5,-137,-158,2,2,8,ice)
  if i%2==0 then chip(23+i*5,-135,-158,4,4,"31B7C3") end
 end
 for _,x in {25,68} do box(x,-145,-158,5,10,6,hot) end
 for i=1,2 do
  local z=if i==1 then -146 else -130
  local cart=vehicle("Cart"..i,45,-140,z)
  if i==2 then
   for _,s in {-1,1} do box(45,-146,z+s*4,83,2,1,ice) end
  end
  cart.box(45,-140,z,13,6,10,hot)
  cart.box(45,-137,z,14,2,11,ink)
  for j=-1,1 do cart.glow(45+j*3,-135,z,4,4+j%2*3,5,if i==1 then aqua else "FF6CAB") end
  for _,s in {-1,1} do
   cart.box(45+s*4,-144,z,11,4,4,ink,"Roller",Enum.PartType.Cylinder).CFrame*=A(0,math.pi/2,0)
  end
 end
 -- Return line from the crystal sorter to the processing hut.
 box(-24,-145,-153,19,10,21,ice)
 box(-24,-139,-153,21,3,23,hot)
 for j=-1,1 do
  glow(-24+j*5,-143,-142,4,4,1,gold)
  box(-24+j*6,-135,-153,4,6,13,ink)
 end
 for j=1,11 do
  box(-20+3*j,-148,-149,2,4,6,"A48379")
  if j%2==0 then glow(-20+3*j,-145,-149,1,2,4,gold) end
 end
 -- Suspended cross-crater train. Rail above cabin, pylons behind its path.
 box(0,-63,-244,338,5,6,ink)
 box(0,-61,-241,337,1.3,1,gold)
 for i=-2,2 do
  local x=i*78
  box(x,-104,-256,7,92,7,ice)
  box(x,-59,-250,12,5,21,hot)
  glow(x,-55,-247,3,2,3,gold,"Beacon")
  line(V(x,-87,-256),V(x+18,-60,-256),2.4,ice)
 end
 local train=vehicle("Tram",0,-76,-244)
 train.box(0,-68,-244,14,8,4,ink)
 train.box(0,-76,-244,33,14,12,hot)
 train.box(0,-75,-244,34,8,12.5,ink)
 train.box(0,-69,-244,34,2,13,pale)
 for i=-2,2 do train.glow(i*6,-75,-244,5,5,13,aqua) end
 -- Auxiliary pad and the space elevator on the west rim.
 disc(-244,-82,-253,82,152,"736A84")
 for i,c in {ink,hot,ice,ink} do disc(-244,i-6,-253,88-i*8,1,c) end
 for j=1,10 do glow(0,0,0,6,1,2,gold).CFrame=C(-244,-1,-253)*A(0,j*.628,0)*C(0,0,32) end
 local x,z=-620,-318
 disc(x,-69,z,115,162,"726B87")
 disc(x,12,z,94,8,ink)
 disc(x,19,z,78,9,pale)
 disc(x,25,z,72,5,hot)
 disc(x,31,z,62,8,ink)
 for i=1,2 do
  local s=2*i-3
  line(V(x+s*40,20,z),V(x+s*4,101,z),9,ice)
  box(x+s*5,475,z,5,890,6,pale)
  box(x+s*9,475,z,1.6,890,3,hot)
  local cx=x+s*21
  local car=vehicle("Lift"..i,cx,177,z)
  car.box(cx,177,z,24,39,24,if i==1 then hot else pale)
  car.box(cx,177,z,25,24,25,ink)
  for j=-1,1 do car.glow(cx,177+j*7,z,26,4.7,26,if i==1 then gold else aqua) end
  for _,dy in {-19,19} do
   car.box(cx,177+dy,z,28,5,28,ink)
   car.box(cx,177+dy*1.25,z,19,6,19,ice)
  end
 end
 for i=1,9 do
  box(x,99*i,z,16,8,11,ink)
  glow(x,99*i+2,z,17,3,12,gold,"Beacon")
 end
end
