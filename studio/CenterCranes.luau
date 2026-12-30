-- DA-104 one-off migration (Studio command bar, Edit mode): rebuild every crane centred behind its tower.
-- Removes the old left-offset crane (and any previous centred one) from Workspace.DropYard's direct children,
-- then builds the crane exactly as studio/BuildYard.luau now does. Flat floor markings are never touched.
local F=game.ReplicatedStorage.FirstDrop
local plots=require(F.Plots)
local part=require(F.Parts)
local V=Vector3.new
local yard=workspace.DropYard
local yellow,blue,ink="FFC32A","2756AD","243851"
local report={}
for i,o in plots do
 local gone=0
 for _,d in yard:GetChildren() do
  if d:IsA("BasePart") and d.Size.Y>=.2 then
   local r=d.Position-o
   local column=r.Z>-14 and r.Z<-8 and ((r.X>-12 and r.X<-6) or (r.X>-3 and r.X<3))
   local top=r.Y>=50.5 and r.X>-13 and r.X<3 and r.Z>-15 and r.Z<3
   if column or top then d:Destroy() gone+=1 end
  end
 end
 local made={}
 local function box(at,size,c) local p=part(yard,at,size,c) made[#made+1]=p return p end
 local function b(x,y,z,w,h,d,c) return box(o+V(x,y,z),V(w,h,d),c) end
 local function beam(a,c,w,col) return box(CFrame.lookAt((a+c)/2,c),V(w,w,(a-c).Magnitude),col) end
 b(0,1,-11,5,6,5,blue)
 for _,x in {-1.3,1.3} do b(x,31,-11,1.1,56,1.5,yellow) end
 for j=0,12 do
  beam(o+V(-1.3,4+j*4,-11),o+V(1.3,8+j*4,-11),.73,"E79918")
  b(0,4+j*4,-11,3.4,.58,1.6,yellow)
 end
 b(0,56,-11,3.4,.58,1.6,yellow)
 for _,y in {58,61} do b(0,y,-4.75,2,1,14,yellow) end
 for k=0,4 do
  local a=o+V(0,58,-11)+V(0,0,2.5)*k
  beam(a,a+V(0,3,2.5),.72,"E79918")
 end
 b(0,57,0,3,2,3,ink)
 b(0,55.7,0,2,.65,2,yellow)
 for _,p in made do p.Locked=true end
 report[#report+1]=("bay%d removed %d built %d"):format(i,gone,#made)
end
print(table.concat(report," | "))
return table.concat(report," | ")
