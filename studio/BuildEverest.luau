-- Require this Studio module beside EverestRange, EverestCamp, EverestEdge and EverestExpedition.
assert(game.PlaceId==0 and not game.RunService:IsRunning(),"Everest preview only")
local display=workspace:FindFirstChild("MapDisplay")
assert(not (display and display:FindFirstChild("Everest")),"Everest already staged. Build in a clean local copy first.")
local store=game.ServerStorage.SceneryStore
local prior=store:FindFirstChild("Everest")
assert(not prior or prior:GetAttribute("Builder")=="DA-130","Unknown set")
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local function group(parent,name,cf)
 local m=Instance.new("Model")
 m.Name=name m.WorldPivot=cf or C() m.Parent=parent
 return m
end
local root=group(nil,"Everest")
root:SetAttribute("Builder","DA-130")
local function part(m,cf,size,color,name,shape)
 local p=Instance.new("Part")
 p.Name=name or "Detail"
 p.Anchored=true p.Locked=true p.CanCollide=false p.CanTouch=false p.CanQuery=false
 p.Size=size p.CFrame=m:GetPivot()*cf p.Color=Color3.fromHex(color)
 p.Material=Enum.Material.SmoothPlastic
 p.CastShadow=p.Position.Magnitude<140 and size.Magnitude>1.2 and size.Magnitude<44
 if shape=="oval" then Instance.new("SpecialMesh",p).MeshType=Enum.MeshType.Sphere
 elseif shape=="lamp" then p.Material=Enum.Material.Neon
 elseif shape then p.Shape=shape end
 p.Parent=m
 return p
end
local function oval(m,x,y,z,w,h,d,color,name)
 return part(m,C(x,y,z),V(w,h,d),color,name,"oval")
end
local function tube(m,a,b,w,color,name)
 local cf=CFrame.lookAt((a+b)*.5,b)*A(0,math.pi/2,0)
 return part(m,cf,V((a-b).Magnitude,w,w),color,name,Enum.PartType.Cylinder)
end
-- Split along the altitude to the longest edge, keeping both halves coplanar.
local function facet(m,a,b,c,color,name)
 local ab,ac,bc=(a-b).Magnitude,(a-c).Magnitude,(b-c).Magnitude
 if ab>=ac and ab>=bc then a,c=c,a elseif ac>=bc then a,b=b,a end
 local z=(c-b).Unit
 local x=z:Cross(a-b).Unit
 local y=x:Cross(z)
 local h=(a-b):Dot(y)
 for _,v in {b,c} do
  local len=math.abs((a-v):Dot(z))
  if len>.015 then
   local back=if v==b then z else -z
   local p=part(m,CFrame.fromMatrix((a+v)/2,y:Cross(back),y,back),V(.055,h,len),color,name,Enum.PartType.Wedge)
   if color=="FFDC78" or color=="FF9C3D" then p.Material=Enum.Material.Neon p.Color=Color3.fromHex(if color=="FFDC78" then "AB8C4A" else "966C39") end
  end
 end
end
local kit={group=group,part=part,oval=oval,tube=tube,facet=facet}
local totals,n={},0
for _,name in {"EverestRange","EverestCamp","EverestEdge","EverestExpedition"} do
 require(script.Parent[name])(root,kit)
 local count=0
 for _,v in root:GetDescendants() do
  if v:IsA("BasePart") then
   assert(v.Anchored and v.Locked and not (v.CanTouch or v.CanQuery or v.CanCollide))
   count+=1
  end
 end
 totals[name]=count-n n=count
end
if prior then prior:Destroy() end
root.Parent=store
totals.parts=n
return totals
