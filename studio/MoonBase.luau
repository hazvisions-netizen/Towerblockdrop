-- DA-129 • habitation, greenhouse, observatory and transfer apron.
return function(root,kit)
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local k=kit(root)
 local box,glow,disc,line=k.box,k.glow,k.disc,k.line
 local pale,ink,aqua,hot,ice,gold="FFF6E4","253154","42E6EA","FF7023","93A6C5","FFBB53"
 local function oval(x,y,z,w,h,d,c)
  return box(x,y,z,w,h,d,c,"Shell",Enum.PartType.Ball)
 end
 local function mast(x,y,z,h)
  disc(x,y+h/2,z,.84,h,ink)
  disc(x,y+h*.58,z,1.4,h*.22,hot)
  glow(x,y+h,z,1.56,1.56,1.56,"FF6250","Beacon",Enum.PartType.Ball)
 end
 local function crew(x,y,z,c)
  oval(x,y+1.6,z,2.8,3.5,2.3,c)
  oval(x,y+4,z,3.6,3.5,3.4,pale)
  oval(x,y+4,z+.78,3.16,2.67,2.67,ink)
  for _,s in {-1,1} do
   glow(x+s*.53,y+4,z+2,.35,.62,.32,aqua)
   line(V(x+s,y+2,z),V(x+s*1.6,y+1,z+1.2),.86,pale)
  end
 end
 -- Landing decks sit on the rock, while the small elevated lab bridges the rover loop.
 for _,v in {{-129,1.5,29.5,84,15},{143,0,15.5,106,43},{-239,0,-23,134,120},{240,0,-23,134,120},{128,0,-50,88,80}} do
  local x,y,z,w,d=table.unpack(v)
  box(x,y-.55,z,w,1.1,d,"89899D")
  for i=-2,2 do
   box(x+i*w*.19,y+.05,z,w*.186,.1,d-.8,if i%2==0 then "A8ABBA" else "B6B8C0")
   box(x+i*w*.19,y+.15,z+d*.5-1,w*.12,.14,.8,gold)
  end
  for _,s in {-1,1} do
   box(x+s*(w/2-.5),y+.14,z,.6,.16,d-.4,ink)
   if y>0 then disc(x+s*38,-75,36,4,151,ink) end
  end
 end
 for _,v in {{-117,16,-45,45},{-189,0,-37,39},{-225,0,-64,51}} do
  local x,y,z,r=table.unpack(v)
  local farm=x==-225
  local trim=if farm then "FF529C" else hot
  disc(x,y-1,z,r+6,4,ink)
  disc(x,y+1,z,r+3,2,ice)
  disc(x,y+3,z,r,3,pale)
  disc(x,y+8,z,r-6,8,if farm then "8B3566" else ink)
  disc(x,y+12,z,r+.8,1.4,trim)
  disc(x,y+13,z,r+1,1,pale)
  local cap=oval(x,y+13,z,r,r*.72,r,if farm then "FF83CE" else pale)
  if farm then cap.Transparency=.55 end
  disc(x,y+13+r*.33,z,r*.4,2,ice)
  disc(x,y+14+r*.33,z,r*.31,1,trim)
  mast(x,y+14+r*.33,z,if x==-117 then 9 else 14)
  for j=1,12 do
   local cf=C(x,y+8,z)*A(0,j*math.pi/6,0)
   local trimPost=box(0,0,0,1.35,8,3,pale)
   trimPost.CFrame=cf*A(0,.262,0)*C(0,0,r*.47)
   if j~=12 then
    local window=glow(0,0,0,r*.21,6.6,.38,if farm then "B4FF79" elseif j%3==0 then gold else aqua,"Window")
    window.CFrame=cf*C(0,0,r*.44)
    if j==1 or j==11 then
     local p=cf*V(0,-3.4,r*.48)
     crew(p.X,p.Y,p.Z,trim)
    end
   end
   if j%2==0 then
    local last=cf*V(0,5,r*.5)
    for m=1,3 do
     local a=m*.46
     local p=cf*V(0,5+r*.36*math.sin(a),r*.5*math.cos(a))
     line(last,p,if farm then 1.6 else .81,if farm then "FF458B" else ice)
     last=p
    end
   end
  end
  if x==-117 then
   disc(x,-68,z,10,165,ink)
   for j=0,4 do disc(x,12-j*28,z,13,4,if j%2==0 then hot else ice) end
  else
   box(x,y+8,z+r/2,12,10,3,ink)
   box(x,y+8,z+r/2+1.7,8,8,1,hot)
   glow(x,y+9,z+r/2+2.3,5,2,.4,aqua)
  end
 end
 for _,v in {{V(-132,23,-45),V(-174,8,-37)},{V(-199,8,-45),V(-221,8,-62)}} do
  local a,b=table.unpack(v)
  local tunnel=line(a,b,11,pale)
  for j=-2,2 do
   box(0,0,0,12,12,1.5,if j==0 then hot else ice).CFrame=tunnel.CFrame*C(0,0,j*6)
  end
  for _,c in {-1,1} do line(a+V(0,c*3,6),b+V(0,c*3,6),1.4,if c==1 then aqua else hot) end
 end
 -- Hydroponic terraces and fruit vines spilling out onto the apron.
 for j=0,2 do
  local z=-31+j*7
  box(-230,1.6,z,34,3,5,"FF529C")
  box(-230,3,z,33,1,4,ink)
  for i=-3,3 do
   local x=-230+i*4.6
   local h=4+(i+j)%4
   oval(x,3+h*.42,z,4.3,h,4,if i%2==0 then "6AE361" else "BDFF68").CFrame*=A(0,0,i*.18)
   oval(x+1,h+2,z+1.4,2.3,2.5,2.3,if j==1 then gold else "FF3E59")
  end
 end
 crew(-210,.36,-22,"97EE5B")
 line(V(-207,1,-22),V(-209,5,-21),.45,ink)
 box(-207,.84,-22,2,.6,1.6,hot)
 -- Water recovery tanks feed a packing bench and an outbound row of fruit bins.
 for i=1,3 do
  local x=-292+i*11
  disc(x,6,-37,9,12,pale)
  oval(x,12,-37,9,7,9,ice)
  disc(x,9,-37,9.4,3,"EE5897")
  disc(x,2,-37,9.6,2,ink)
  box(x,7,-32.4,2.6,6,.6,ink)
  glow(x,5+i*.5,-32,1.4,2+i,.4,aqua)
  line(V(x,14,-37),V(x,14,-43),1.2,hot)
 end
 line(V(-281,14,-43),V(-250,14,-43),1.4,hot)
 line(V(-250,14,-43),V(-250,1,-31),1.4,hot)
 line(V(-250,1,-31),V(-250,1,-17),1.4,hot)
 for j=1,3 do line(V(-250,1,-38+j*7),V(-246,1,-38+j*7),1.2,aqua) end
 box(-260,3,-7,36,2,9,ink)
 for i=1,3 do
  local x=-282+11*i
  box(x,1.4,-7,5,2.6,7,ice)
  box(x,5.5,-7,9,3,8,hot)
  box(x,7,-7,9.4,.75,8.4,pale)
  box(x,7.4,-7,8,.25,7,ink)
  for m=1,6 do
   oval(x+(m%3-1)*2.55,8,-8.5+math.floor((m-1)/3)*3,2.7,2.8,2.7,({"FFA838","AEF955","FF485E"})[i])
  end
 end
 for i=0,8 do
  local x=-296+i*14
  box(x,.21,7,11,.12,1.1,gold)
  box(x,.24,26,11,.12,1.1,ink)
  if i%2==0 then
   box(x,2.2,32,3,4,3,ink)
   glow(x,4.7,32,3,1.4,3,aqua)
  end
 end
 for _,z in {13,20} do box(-239,.19,z,128,.1,1.8,"766E80") end
 -- Solar sails on paired A-frames, with a collecting bus along the lower edge.
 for _,x in {95,116,137,158,214,235,256,277} do
  local z=if x<190 then -69 else -51
  local p=box(x,13,z,19,1,37,"194ABE","Array")
  p.CFrame*=A(.54,0,-.08)
  for j=-2,2 do box(0,0,0,.36,.22,37,ice).CFrame=p.CFrame*C(j*4.6,.6,0) end
  for j=-2,2 do box(0,0,0,19,.2,.42,ice).CFrame=p.CFrame*C(0,.63,j*8.9) end
  for _,s in {-1,1} do line(V(x,13,z),V(x+s*7,0,z+3),1.5,ink) end
  box(0,0,0,19,1.4,1,hot).CFrame=p.CFrame*C(0,0,18)
 end
 disc(101,8,-31,29,18,pale)
 disc(101,3,-31,30,2,hot)
 disc(101,14,-31,30,7,ink)
 disc(101,18,-31,31,1.4,pale)
 for i=1,14 do
  local cf=C(101,14,-31)*A(0,i*.449,0)
  glow(0,0,0,5.3,4.3,1,if i%3==1 then gold else aqua,"Window").CFrame=cf*C(0,0,14.8)
  if i%2==0 then box(0,0,0,2.8,10,2,ice).CFrame=cf*C(0,-8,14.6) end
 end
 box(101,5,-16,9,10,3,ink)
 box(101,5,-14,7,9,1,hot)
 glow(101,6,-13.4,4,2,.35,aqua)
 for _,s in {-1,1} do
  mast(101+s*11,18,-35,10)
  line(V(101+s*8,18,-31),V(101,27,-31),2,ice)
 end
 disc(101,23,-31,5,12,hot)
 local dish=Instance.new("Model",root)
 dish.Name="Dish"
 local d=kit(dish)
 for i=1,5 do d.disc(0,i*1.1,0,i*5+4,1.35,if i>=4 then pale else ice) end
 d.disc(0,6.18,0,27,.42,ink)
 d.disc(0,6.41,0,25,.26,"D4E3FB")
 for j=1,8 do
  local a=j*math.pi/4
  d.line(V(14*math.cos(a),5,14*math.sin(a)),V(0,0,0),.7,ice)
  if j%2==0 then d.line(V(12*math.cos(a),6,12*math.sin(a)),V(0,15,0),.7,ink) end
 end
 d.disc(0,14,0,5,1,ink)
 d.disc(0,15,0,3.8,2,hot)
 d.disc(0,16,0,2,1,pale)
 d.glow(0,17,0,1.7,1.7,1.7,gold,"Beacon",Enum.PartType.Ball)
 dish.WorldPivot=C()
 dish:PivotTo(C(101,28,-31)*A(.61,0,.48))
 -- Transfer lander, articulated outriggers and a tanker plugged into its service port.
 disc(157,1,-32,46,3,ink)
 disc(157,2.6,-32,42,.44,hot)
 disc(157,2.9,-32,37,.4,ice)
 for j=1,12 do
  glow(0,0,0,3.6,.5,.9,gold).CFrame=C(157,3,-32)*A(0,j*.524,0)*C(0,0,20)
 end
 disc(157,7,-32,11,7,ink)
 disc(157,9,-32,17,4,hot)
 disc(157,12,-32,15,4,pale)
 oval(157,14,-32,15,12,15,pale)
 oval(157,15,-29,14,7,11,ink)
 oval(157,15,-28.3,13,5,11,"5AC7FB")
 mast(157,19,-32,6)
 for i=1,4 do
  local cf=C(157,0,-32)*A(0,i*1.57+.78,0)
  local foot=cf*V(0,3.6,14)
  line(cf*V(0,10,7),foot,1.4,ink)
  line(cf*V(0,7,5),cf*V(0,5,12),1,ice)
  disc(foot.X,foot.Y,foot.Z,5,1,hot)
 end
 box(190,3,-23,21,3,9,ink)
 box(183,6,-23,7,7,9,hot)
 box(182,7,-23,6,3.5,9.4,ink)
 box(183,10,-23,8,1,10,pale)
 box(194,7,-23,13,8,8,pale,"Fuel",Enum.PartType.Cylinder)
 for _,x in {189,198} do box(x,7,-23,1.3,8.4,8.4,hot,"Band",Enum.PartType.Cylinder) end
 for _,x in {183,193,198} do
  box(x,2.4,-23,11,4.8,4.8,ink,"Tyre",Enum.PartType.Cylinder).CFrame*=A(0,math.pi/2,0)
  box(x,2.4,-23,11.5,2.5,2.5,ice,"Hub",Enum.PartType.Cylinder).CFrame*=A(0,math.pi/2,0)
 end
 line(V(190,6,-18),V(178,3,-17),1,hot)
 line(V(178,3,-17),V(163,9,-27),1,hot)
end
