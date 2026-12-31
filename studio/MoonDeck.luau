return function(root,kit)
 local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
 local k=kit(root)
 local box,disc,line=k.box,k.disc,k.line
 local ink,hot,white,metal="212D51","FF5D14","F5FAFF","7382A5"
 local function round(x,y,z,w,h,d,c) return box(x,y,z,w,h,d,c,"Shell",Enum.PartType.Ball) end
 for i=0,2 do
  for j=0,1 do
   local x,z=-76.5+i*6.7,22+j*6.4
   box(x,4.108,z,6.61,.08,6.28,if (i+j)%2==0 then "A2AEC4" else "94A5BC")
   for _,s in {-1,1} do disc(x+s*2.88,4.18,z+2.75,.33,.09,ink) end
  end
 end
 for i=1,2 do
  local x=-80+i*2.25
  disc(x,7,21,2.1,5.6,white)
  round(x,9.65,21,2.12,1.9,2.12,white)
  disc(x,10.6,21,.68,.69,ink)
  disc(x,8.24,21,2.17,1.01,if i==1 then hot else "129CFD")
  disc(x,5,21,2.17,.44,ink)
  local sign=box(x,6.6,22,.97,1.12,.17,ink)
  k.sign(sign,"O2","E7FDFF")
 end
 local a=V(-75.5,10.7,21)
 for _,b in {V(-74,11,21),V(-73.5,5,20),V(-74,4.35,24),V(-77,4.35,26),V(-75,4.35,28),V(-70,4.35,27)} do
  line(a,b,.31,ink)
  a=b
 end
 box(-69,5.2,28,4.3,2,2.3,hot)
 box(-69,6,28,4.45,.29,2.43,ink)
 for _,s in {-1,1} do box(-69+s*1.34,5.94,29.2,.42,.74,.13,white) end
 box(-69,6.44,28,1.72,.51,.41,metal)
 round(-72,5.62,27,3.42,3.2,3.2,white)
 round(-71.69,5.62,27.83,3.02,2.47,2.2,"FF9A1D")
 round(-71.47,5.62,28.04,2.8,2.24,2.11,ink)
 disc(-72,4.4,27,2.33,.4,"4381EA")
 for i=1,6 do
  local x=-73+i%2*1.22
  box(x,4.17,13+i*1.32,.77,.04,1.12,metal).CFrame*=A(0,i%2*.4-.2,0)
 end
 for i=1,6 do box(-81+i,4.19,25,.54,.05,1.88,if i%2==0 then ink else "FFB521").CFrame*=A(0,.31,0) end
 -- Recessed apron paint sits flush with the existing slab.
 for _,x in {-71,71} do
  local paint=box(x,3.95,45,21,.1,8,ink)
  paint.Transparency=1
  local label=k.panel(paint,Enum.NormalId.Top,420,160)
  label.Parent.ZOffset=.04
  label.Text="///  M7  ///" label.TextColor3=Color3.fromHex("F59C29")
  label.BackgroundTransparency=.12 label.BackgroundColor3=Color3.fromHex(ink)
 end
end
