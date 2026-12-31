-- Fitted skin around the six shared 23-stud bay rings and the crowd deck.
return function(root,kit)
 local V,A=Vector3.new,CFrame.Angles
 local k=kit(root)
 local box,disc,line=k.box,k.disc,k.line
 local ink,hot,white,metal,gold="212D51","FF681D","EEF6FF","56678D","FFBC38"
 local function oval(x,y,z,w,h,d,c)
  return box(x,y,z,w,h,d,c,"Shell",Enum.PartType.Ball)
 end
 local function panel(x,w,z1,z2,n)
  local d=(z2-z1)/n
  box(x,4.115,(z1+z2)/2,w,.11,z2-z1,ink)
  for i=1,n do
   local z=z1+d*(i-.5)
   box(x,4.18,z,w-.14,.08,d-.16,({"8496AE","758BA7","91A2BA"})[(i+math.floor(x/12))%3+1],"Alloy")
   for _,s in {-1,1} do
    disc(x+s*(w/2-.65),4.235,z+d/2-.6,.4,.055,metal)
   end
  end
 end
 for x=-60,60,24 do
  local z=math.abs(x)*.19-10
  local front=z+11.51
  panel(x,24,-41,z-11.51,3)
  panel(x,24,front,22.95,2)
  for _,s in {-1,1} do
   box(x+11.75*s,4.11,z,.48,.12,23,ink)
   box(x+s*9.1,4.25,front+1.9,.55,.05,3.4,gold)
   box(x+s*7.8,4.25,front+3.35,2.1,.05,.5,gold)
   box(x+s*8.5,4.27,front+3.35,.48,.04,.53,metal).CFrame*=A(0,.21,0)
   k.glow(x+s*4,4.25,front+3.35,3.5,.06,.23,"60DEDE")
  end
  local drain=x+5
  box(drain,4.24,front+5,5.2,.07,1.42,ink)
  for i=-3,3 do box(drain+i*.66,4.29,front+5,.27,.07,1.3,metal) end
  -- Recessed hatch with a striped pull, visible on the climb out.
  box(x,4.235,-22.6,8,.06,2.95,metal)
  for i=-2,2 do box(x+i*1.12,4.28,-22.6,.61,.04,1.93,if i%2==1 then ink else hot).CFrame*=A(0,.38,0) end
 end
 for _,s in {-1,1} do
  panel(s*77,10,-41,37.95,10)
  panel(s*46.5,17,22.95,37.95,2)
  panel(s*63.5,17,22.95,37.95,2)
  box(s*55,4.25,32,33.3,.05,.44,white)
  for i=0,6 do
   box(s*(41+i*2.25),4.25,27,1.35,.05,4,if i%2==1 then ink else gold).CFrame*=A(0,s*.44,0)
  end
 end
 panel(0,76,35.05,37.95,1)
 -- Painted apron has no geometry above y=4 in front of the yard.
 for i=-4,4 do
  local paint=box(i*18,3.95,44.5,17.8,.1,12.9,ink)
  paint.Transparency=1
  local l=k.panel(paint,Enum.NormalId.Top,360,260)
  l.Parent.ZOffset=.045
  l.BackgroundTransparency=.04
  l.BackgroundColor3=Color3.fromHex(if i%2==0 then "475372" else "596688")
  l.TextColor3=Color3.fromHex(if i%2==0 then gold else "86BDCE")
  l.Text=if i%2==0 then "///  M7  ///" else "=   +   ="
 end

 -- Air supply, power lead and the scout's repair kit.
 for i=1,2 do
  local x=-80+i*2.25
  disc(x,7,21,2.1,5.6,white)
  oval(x,9.65,21,2.12,1.9,2.12,white)
  disc(x,10.6,21,.68,.69,ink)
  disc(x,8.24,21,2.17,1.01,if i==1 then hot else "129CFD")
  disc(x,5,21,2.17,.44,ink)
  k.sign(box(x,6.6,22,1.46,.9,.17,ink),"O2","E7FDFF")
 end
 local a=V(-75.5,10.7,21)
 for _,b in {V(-74,11,21),V(-73.5,5,20),V(-74,4.45,24),V(-77,4.45,26),V(-75,4.45,28),V(-70,4.45,27)} do
  line(a,b,.31,ink)
  a=b
 end
 for i=0,2 do box(-70.4+i*.33,4.52,27,.34,.55,.55,if i==1 then gold else metal).CFrame*=A(0,.2,0) end
 box(-69,5.22,28.7,4.3,2,2.3,hot)
 box(-69,6,28.7,4.45,.29,2.43,ink)
 for _,s in {-1,1} do box(-69+s*1.34,5.94,29.9,.42,.74,.13,white) end
 box(-69,6.44,28.7,1.72,.51,.41,metal)
 oval(-73,5.77,28.8,3.42,3.2,3.2,white)
 oval(-72.69,5.77,29.63,3.02,2.47,2.2,"FF9A1D")
 oval(-72.47,5.77,29.84,2.8,2.24,2.11,ink)
 disc(-73,4.45,28.8,2.33,.4,"4381EA")
 disc(-73,7.19,28.8,2,.35,hot)
 disc(-73,7.37,28.8,1.72,.09,"623C47")
 for i=-1,1 do
  local b=V(-73+i*.87,9.55-math.abs(i)*.66,28.8+i*.27)
  line(V(-73,7.39,28.8),b,.16,"51B14E")
  oval(-73+i*.64,8,28.8,1.56,.47,.69,"92DE68").CFrame*=A(0,0,.56*i)
  for j=0,4 do
   local t=j*math.pi*.4
   oval(b.X+.43*math.cos(t),b.Y+.43*math.sin(t),b.Z,.61,.61,.39,"FF469B")
  end
  oval(b.X,b.Y,b.Z+.17,.57,.57,.35,gold)
 end
 for i=1,7 do
  local x,z=-73+i%2*1.22,12+i*1.23
  for j=0,1 do box(x,4.255,z+j*.49,.73,.04,.38+j*.19,metal).CFrame*=A(0,i%2*.4-.2,0) end
 end

 -- Dust piled against the stops, with one overworked sweeper.
 for _,xz in {{-80,32},{-79,-33},{78,-34},{49,19},{-50,19},{57,20}} do
  for i=1,6 do
   local d=k.rng:NextNumber(.45,2.3)
   oval(xz[1]+k.rng:NextNumber(-2,2),4.23,xz[2]+k.rng:NextNumber(-1,1),d,d*.24,d*.78,"C0B6BA")
  end
 end
 disc(53,4.6,19,4.2,.64,ink)
 disc(53,4.97,19,4,.51,white)
 disc(53,5.28,19,1.88,.28,hot)
 box(53,4.91,20.9,2,.7,.41,ink)
 for _,s in {-1,1} do
  k.glow(53+s*.5,4.94,21.12,.41,.14,.05,"6FF7FD").CFrame*=A(0,0,s*.45)
  for i=1,3 do box(51,4.35,19+s*1.24,.19,.17,1.52,ink).CFrame*=A(0,i*1.05,0) end
 end
 -- Lost glove, cuff and thumb.
 oval(-53.1,4.59,17,1.2,.66,1.1,white)
 box(-53.1,4.6,16.45,1.2,.67,.37,hot)
 for i=0,3 do oval(-53.55+i*.31,4.55,17.53,.32,.44,.89-(i-1)^2*.06,white) end
 oval(-53.77,4.54,17,.49,.46,.85,white).CFrame*=A(0,-.7,0)
end
