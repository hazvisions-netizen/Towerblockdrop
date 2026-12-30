-- DA-079 RefineYard: rebuilds Workspace.DropYard.Refine. Idempotent. Run in the Studio command bar (Edit mode).
-- Replaces the placeholder slate/grass skyline behind the sea with a layered toy-industrial skyline and adds
-- yard depth, bay identity rings and edge props. Keeps six plots, bay footprints and the front camera sightline clear.
local F=game.ReplicatedStorage.FirstDrop
local plots=require(F.Plots)
local V=Vector3.new
local CF=CFrame.new
local BUDGET=450
local DEMO=V(0,6,20) -- main menu demo tower (MenuBackdrop)
local rng=Random.new(79)

local yard=workspace:FindFirstChild("DropYard")
assert(yard and yard:IsA("Model"),"DropYard model missing")

local old=yard:FindFirstChild("Refine")
if old then old:Destroy() end

-- remove the placeholder slate/grass skyline from BuildYard (z <= -100)
local removed=0
for _,c in yard:GetChildren() do
 if c:IsA("BasePart") and c.Position.Z<=-100 and (c.Material==Enum.Material.Slate or c.Material==Enum.Material.Grass) then
  c:Destroy()
  removed+=1
 end
end

local refine=Instance.new("Model")
refine.Name="Refine"
refine.Parent=yard
local count,rejected=0,0

-- world-space half extents of an oriented box
local function ext(cf,s)
 local r,u,l=cf.RightVector,cf.UpVector,cf.LookVector
 return V(
  (math.abs(r.X)*s.X+math.abs(u.X)*s.Y+math.abs(l.X)*s.Z)/2,
  (math.abs(r.Y)*s.X+math.abs(u.Y)*s.Y+math.abs(l.Y)*s.Z)/2,
  (math.abs(r.Z)*s.X+math.abs(u.Z)*s.Y+math.abs(l.Z)*s.Z)/2)
end

local function legal(cf,s,sky)
 local e=ext(cf,s)
 local p=cf.Position
 local lo,hi=p-e,p+e
 if sky then return hi.Z<=-110 end
 if hi.Y<=4.3 then return true end -- floor-level markings and ground are exempt
 if hi.Z>-1 and hi.Y>8 and hi.X>=-82 and lo.X<=82 then return false end -- front sightline
 for _,pl in plots do
  if lo.X<pl.X+11.5 and hi.X>pl.X-11.5 and lo.Z<pl.Z+11.5 and hi.Z>pl.Z-11.5 then return false end
 end
 local near=V(math.clamp(DEMO.X,lo.X,hi.X),math.clamp(DEMO.Y,lo.Y,hi.Y),math.clamp(DEMO.Z,lo.Z,hi.Z))
 return (near-DEMO).Magnitude>=8
end

local function put(cf,s,hex,mat,name,sky,round)
 if count>=BUDGET or not legal(cf,s,sky) then
  rejected+=1
  return nil
 end
 local p=Instance.new("Part")
 p.Name=name
 p.Anchored=true
 p.Locked=true
 p.CanCollide=false
 p.CanTouch=false
 p.CanQuery=false
 p.Size=s
 p.CFrame=cf
 if round then p.Shape=Enum.PartType.Cylinder end
 p.Color=Color3.fromHex(hex)
 p.Material=Enum.Material[mat]
 p.TopSurface=Enum.SurfaceType.Smooth
 p.BottomSurface=Enum.SurfaceType.Smooth
 p.Parent=refine
 count+=1
 return p
end

-- vertical cylinder (axis along world Y)
local function cyl(x,y,z,h,d,hex,mat,name,sky)
 return put(CF(x,y,z)*CFrame.Angles(0,0,math.pi/2),V(h,d,d),hex,mat,name,sky,true)
end

-- Layer 1 (near, z -111..-127): warehouses, roofs, chimneys
local skin={"D9C8B2","657797","9AA7B8","AEB8C0"}
local roof={"E45C42","20344B","3867B5"}
for i=0,13 do
 local x=-318+i*46+(i%3)*4
 local z=-120-(i%3)*8
 local w=26+(i%2)*10
 local h=12+rng:NextInteger(0,10)
 put(CF(x,.4+h/2,z),V(w,h,18),skin[i%4+1],"Concrete","Warehouse",true)
 put(CF(x,.4+h+.5,z),V(w+2,1,18),roof[i%3+1],"Metal","Roof",true)
 if i%3==0 then cyl(x+w*.3,.4+h+5,z,10,2.4,"657797","Metal","Chimney",true) end
end

-- Layer 2 (mid, z -158..-170): stacked container towers
local boxes={"F05B36","2756AD","FFC32A","97CB61"}
for i=0,9 do
 local x=-290+i*60
 local z=-164-(i%2)*6
 for j=0,1+(i*3)%4 do
  put(CF(x,.4+4+j*8,z),V(20,8,8),boxes[(i+j)%4+1],"Metal","Container",true)
 end
end

-- Layer 3 (far, z -206..-222): water-tower silhouettes
for i=0,7 do
 local x=-270+i*76
 local z=-212-(i%2)*10
 for _,dx in {-3,3} do
  for _,dz in {-3,3} do
   put(CF(x+dx,.4+11,z+dz),V(1,22,1),"AEB8C0","Metal","Leg",true)
  end
 end
 cyl(x,.4+25,z,8,12,"9AA7B8","Metal","Tank",true)
 cyl(x,.4+30.5,z,2.2,6,"657797","Metal","Cap",true)
end

-- Ground apron in front of the yard (collidable, flush with the slab top y=4)
local apron=put(CF(0,2,46),V(164,4,10),"C9B79C","Concrete","GroundApron")
if apron then apron.CanCollide=true end

-- Yard depth: painted walkways
put(CF(0,4.05,-30),V(150,.08,2.2),"F5F0E6","SmoothPlastic","Walkway")
put(CF(0,4.05,30),V(150,.08,2.2),"F5F0E6","SmoothPlastic","Walkway")
for _,x in {-77,77} do put(CF(x,4.05,0),V(2.2,.08,70),"F5F0E6","SmoothPlastic","Walkway") end

-- Yard depth: yellow/black hazard edging
for i=-10,9 do
 local x=i*8+4
 local c=if i%2==0 then "FFC32A" else "243851"
 put(CF(x,4.08,39.4)*CFrame.Angles(0,math.rad(45),0),V(5.6,.08,1.6),c,"SmoothPlastic","HazardEdge")
 put(CF(x,4.08,-39.4)*CFrame.Angles(0,math.rad(45),0),V(5.6,.08,1.6),c,"SmoothPlastic","HazardEdge")
end
for _,x in {-79.4,79.4} do
 for j=-4,3 do
  local c=if j%2==0 then "FFC32A" else "243851"
  put(CF(x,4.08,j*8+4)*CFrame.Angles(0,math.rad(45),0),V(1.6,.08,5.6),c,"SmoothPlastic","HazardEdge")
 end
end

-- Yard depth: drain grates
local grates={{-64,-37},{-40,-37},{-16,-37},{16,-37},{40,-37},{64,-37},{-48,35},{-16,35},{16,35},{48,35}}
for _,g in grates do
 local x,z=g[1],g[2]
 put(CF(x,4.09,z),V(3.2,.1,3.2),"243851","Metal","DrainGrate")
 put(CF(x,4.14,z),V(2.4,.06,.2),"AEB8C0","Metal","DrainBar")
 put(CF(x,4.14,z),V(.2,.06,2.4),"AEB8C0","Metal","DrainBar")
end

-- Bay identity: six distinct palette colours, one floor ring per bay
local ringHex={"FFC32A","2756AD","F05B36","30B9D0","97CB61","E79918"}
for i,pl in plots do
 local c=ringHex[i]
 put(CF(pl.X,4.1,pl.Z+11),V(23,.1,1),c,"SmoothPlastic","BayRing")
 put(CF(pl.X,4.1,pl.Z-11),V(23,.1,1),c,"SmoothPlastic","BayRing")
 put(CF(pl.X+11,4.1,pl.Z),V(1,.1,21),c,"SmoothPlastic","BayRing")
 put(CF(pl.X-11,4.1,pl.Z),V(1,.1,21),c,"SmoothPlastic","BayRing")
end

-- Props: traffic cones along the front edge
for _,x in {-76,-60,-44,-28,28,44,60,76} do
 cyl(x,5.3,37,2.6,1.4,"E79918","SmoothPlastic","Cone")
 cyl(x,6.8,37,.4,.5,"FFF0CC","SmoothPlastic","Cone")
end

-- Props: barrier blocks on the back edge and sides
for k,x in {-72,-24,24,72} do
 put(CF(x,5.2,-38.6),V(6,2.4,1.6),if k%2==0 then "F5F0E6" else "E45C42","Concrete","Barrier")
end
for _,z in {-14,14} do
 for _,x in {-79,79} do
  put(CF(x,5.2,z)*CFrame.Angles(0,math.rad(90),0),V(6,2.4,1.6),"F5F0E6","Concrete","Barrier")
 end
end

-- Props: tyre stacks
for _,p in {{-80,-28},{80,-28},{-80,28},{80,28}} do
 cyl(p[1],4.8,p[2],1.6,3.2,"243851","Rubber","Tyre")
 cyl(p[1],6.4,p[2],1.6,3.2,"243851","Rubber","Tyre")
end

-- Props: pallets with crates
local function pallet(x,z)
 put(CF(x,4.2,z-1.1),V(4,.4,.5),"9C7A4E","Wood","PalletRunner")
 put(CF(x,4.2,z+1.1),V(4,.4,.5),"9C7A4E","Wood","PalletRunner")
 put(CF(x,4.55,z),V(4,.3,3.2),"C89B5E","Wood","PalletDeck")
 put(CF(x,5.8,z),V(2.4,2.2,2.4),"D9C8B2","SmoothPlastic","Crate")
end
pallet(-74,-12)
pallet(74,-12)
pallet(-74,10)
pallet(74,10)

print(("RefineYard: %d parts added, %d rejected (rules or budget), %d placeholder skyline parts removed"):format(count,rejected,removed))
return count
