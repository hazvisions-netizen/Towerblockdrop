-- DA-116 BuildHarbour: rebuilds Workspace.DropYard.Scenery.Harbour (bright construction dock by the sea).
-- Idempotent. Run in the Studio command bar (Edit mode). Set _G.HARBOUR_REVERT=true and run to revert.
-- The DA-079 skyline is kept, not deleted: it moves to ServerStorage.SceneryStore.Industrial so sets can be swapped.
local SS=game:GetService("ServerStorage")
local F=game.ReplicatedStorage.FirstDrop
local plots=require(F.Plots)
local V=Vector3.new
local CF=CFrame.new
local BUDGET=600
local DEMO=V(0,6,20) -- main menu demo tower (MenuBackdrop)
local rng=Random.new(116)
local SKY={Warehouse=true,Roof=true,Chimney=true,Container=true,Leg=true,Tank=true,Cap=true}

local yard=workspace:FindFirstChild("DropYard")
assert(yard and yard:IsA("Model"),"DropYard model missing")

local scenery=yard:FindFirstChild("Scenery")
if not scenery then
 scenery=Instance.new("Model")
 scenery.Name="Scenery"
 scenery.Parent=yard
end
local store=SS:FindFirstChild("SceneryStore")
if not store then
 store=Instance.new("Folder")
 store.Name="SceneryStore"
 store.Parent=SS
end
local industrial=store:FindFirstChild("Industrial")
if not industrial then
 industrial=Instance.new("Model")
 industrial.Name="Industrial"
 industrial.Parent=store
end
local refine=yard:FindFirstChild("Refine")

-- Revert path: restore the DA-079 skyline and remove Harbour, then stop.
if _G.HARBOUR_REVERT==true then
 local h=scenery:FindFirstChild("Harbour")
 if h then h:Destroy() end
 if not refine then
  refine=Instance.new("Model")
  refine.Name="Refine"
  refine.Parent=yard
 end
 local back=0
 for _,c in industrial:GetChildren() do
  c.Parent=refine
  back+=1
 end
 local s=("HarbourRevert: %d skyline parts restored to Refine, Harbour destroyed"):format(back)
 print(s)
 return s
end

-- Move the DA-079 skyline out of Refine. Only parts still in Refine move, so nothing moves twice.
local moved=0
if refine then
 for _,c in refine:GetChildren() do
  if c:IsA("BasePart") and SKY[c.Name] then
   c.Parent=industrial
   moved+=1
  end
 end
end
-- The DA-046 toy skyline (BuildPlayground, z about -210) also stands in the sea behind the towers; store it too
local pg=yard:FindFirstChild("Playground")
if pg then
 for _,c in pg:GetChildren() do
  if c:IsA("BasePart") and c.Position.Z<-150 then
   c.Parent=industrial
   moved+=1
  end
 end
end

local old=scenery:FindFirstChild("Harbour")
if old then old:Destroy() end
local harbour=Instance.new("Model")
harbour.Name="Harbour"
harbour.Parent=scenery
local count,skipped=0,0

local function part(cf,s,hex,mat,name)
 if count>=BUDGET then skipped+=1 return end
 local p=Instance.new("Part")
 p.Name=name
 p.Anchored=true
 p.Locked=true
 p.CanCollide=false
 p.CanTouch=false
 p.CanQuery=false
 p.Size=s
 p.CFrame=cf
 p.Color=Color3.fromHex(hex)
 p.Material=Enum.Material[mat]
 p.TopSurface=Enum.SurfaceType.Smooth
 p.BottomSurface=Enum.SurfaceType.Smooth
 p.Parent=harbour
 count+=1
 return p
end

local function inBay(x,z)
 for _,pl in plots do
  if math.abs(x-pl.X)<13 and math.abs(z-pl.Z)<13 then return true end -- pad plus a margin so rubble never sits on a pad edge
 end
 return false
end

-- Crowd strip (x -40..40, z 18..36) plus margin, and 10 studs around the menu demo.
local function blocked(x,z)
 if x>-42 and x<42 and z>16 and z<38 then return true end
 return (V(x,6,z)-DEMO).Magnitude<10
end

local function spot()
 for _=1,60 do
  local x=rng:NextNumber(-74,74)
  local z=rng:NextNumber(-33,33)
  if not inBay(x,z) and not blocked(x,z) then return x,z end
 end
 return nil
end

-- Islands at sea level, behind (z -80..-250) and to the sides (|x| 110..220)
local ROCK={"8A8F99","A7AEB8","6E6A64"}
local FOL={"4FB548","6CCB4F","3E9E3C"}
local function island(x,z,r)
 local yaw=rng:NextNumber(0,6.28)
 local base=rng:NextNumber(3.5,5)
 part(CF(x,base/2,z)*CFrame.Angles(0,yaw,0),V(r*2,base,r*1.6),ROCK[rng:NextInteger(1,3)],"Slate","IslandRock")
 part(CF(x+r*.2,base+1.5,z-r*.1)*CFrame.Angles(0,yaw+.5,0),V(r*1.3,3,r),ROCK[rng:NextInteger(1,3)],"Slate","IslandRock")
 local topY=base+3
 part(CF(x,topY+.35,z)*CFrame.Angles(0,yaw,0),V(r*1.5,.7,r*1.2),"7BC65A","Grass","IslandGrass")
 for _=1,rng:NextInteger(1,3) do
  local tx=x+rng:NextNumber(-r*.5,r*.5)
  local tz=z+rng:NextNumber(-r*.4,r*.4)
  local ty=topY+.7
  part(CF(tx,ty+1.5,tz),V(1,3,1),"8B5A2B","Wood","Trunk")
  for k=1,3 do
   local s=rng:NextNumber(2.6,3.4)
   part(CF(tx+rng:NextNumber(-.8,.8),ty+3.2+k*.9,tz+rng:NextNumber(-.8,.8)),V(s,2.2,s),FOL[k],"Grass","TreeBlock")
  end
 end
end
for i=1,8 do
 if i<=5 then
  island(rng:NextNumber(-170,170),-80-rng:NextNumber(0,170),rng:NextNumber(9,14))
 else
  local sx=(i%2==0) and 1 or -1
  island(sx*rng:NextNumber(110,220),-60-rng:NextNumber(0,160),rng:NextNumber(9,13))
 end
end

-- Blocky clouds: clusters of 3-5 white blocks, high above the sea
local function cloud(x,y,z)
 for _=1,rng:NextInteger(3,5) do
  local s=V(rng:NextNumber(18,30),rng:NextNumber(8,12),rng:NextNumber(14,22))
  part(CF(x+rng:NextNumber(-14,14),y+rng:NextNumber(-4,4),z+rng:NextNumber(-8,8)),s,"FFFFFF","SmoothPlastic","Cloud")
 end
end
for i=1,12 do
 if i<=7 then
  cloud(rng:NextNumber(-280,280),rng:NextNumber(110,190),-150-rng:NextNumber(0,250))
 else
  local sx=(i%2==0) and 1 or -1
  cloud(sx*rng:NextNumber(240,420),rng:NextNumber(110,190),-120-rng:NextNumber(0,180))
 end
end

-- Orange painted arc in front of the bays (z 12..14), flat on the slab top (y 4)
local arc={}
for k=0,12 do
 local a=(k/12*2-1)*1.2
 arc[#arc+1]=V(72*math.sin(a),0,12+2*(1-math.cos(a)))
end
for k=1,#arc-1 do
 local p1,p2=arc[k]+V(0,4.06,0),arc[k+1]+V(0,4.06,0)
 part(CFrame.lookAt((p1+p2)/2,p2),V(.9,.06,(p2-p1).Magnitude+.2),"F28C28","SmoothPlastic","OrangeLine")
end

-- Orange diagonal edge stripes near the front and back railings
for i=0,19 do
 local x=-76+i*8
 local c=(i%2==0) and "F28C28" or "FF9A2E"
 for _,z in {-33.5,33.5} do
  part(CF(x,4.06,z)*CFrame.Angles(0,math.rad(45),0),V(2.4,.06,.8),c,"SmoothPlastic","OrangeStripe")
 end
end

-- Second blue railing along the back edge only if the BuildYard back rail is missing
local hasBack=false
for _,c in yard:GetChildren() do
 if c:IsA("BasePart") and c.Name=="Trim" and c.Size.X>100 and math.abs(c.Position.Z+36)<1 then
  hasBack=true
  break
 end
end
if not hasBack then
 for x=-80,80,8 do part(CF(x,6,-36),V(.65,4,.65),"2756AD","SmoothPlastic","BackRailPost") end
 for _,y in {6,8} do part(CF(0,y,-36),V(161,.5,.55),"2756AD","SmoothPlastic","BackRail") end
end

-- Wooden crate stacks (max 2 high) and rubble piles at free ground spots
local RUB={"9AA3AD","D9C8B2","F7A8C4","B39DDB","8A8F99"}
for _=1,8 do
 local x,z=spot()
 if x then
  local yaw=rng:NextNumber(-.3,.3)
  for k=0,rng:NextInteger(0,1) do
   part(CF(x+rng:NextNumber(-.2,.2),5.1+k*2.2,z)*CFrame.Angles(0,yaw,0),V(2.6,2.2,2.6),(k%2==0) and "C68A4E" or "A86F3A","Wood","Crate")
  end
 end
end
for _=1,14 do
 local x,z=spot()
 if x then
  for _=1,rng:NextInteger(3,5) do
   local s=rng:NextNumber(.8,2.2)
   local h=rng:NextNumber(.6,1.4)
   local ci=rng:NextInteger(1,#RUB)
   part(CF(x+rng:NextNumber(-1.5,1.5),4+h/2,z+rng:NextNumber(-1.5,1.5))*CFrame.Angles(0,rng:NextNumber(0,6.28),0),V(s,h,s*rng:NextNumber(.7,1.1)),RUB[ci],ci<=2 and "Concrete" or "SmoothPlastic","Rubble")
  end
 end
end

local s=("BuildHarbour: %d skyline parts moved to Industrial, %d parts built in Harbour, %d skipped (budget), back rail %s"):format(moved,count,skipped,hasBack and "present" or "added")
print(s)
return s
