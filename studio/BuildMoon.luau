-- Require beside RooftopKit and the Moon builders. Shared install is add-only.
assert((game.PlaceId==0 or game.PlaceId==133893526452208) and not game.RunService:IsRunning(),"Wrong target")
local display=workspace:FindFirstChild("MapDisplay")
assert(not (display and display:FindFirstChild("Moon")),"Moon already staged. Build in a clean local copy first.")
local store=game.ServerStorage.SceneryStore
local old=store:FindFirstChild("Moon")
assert(not old or (game.PlaceId==0 and old:GetAttribute("Builder")=="DA-129"),"Existing set")
local root=Instance.new("Model")
root.Name="Moon"
root:SetAttribute("Builder","DA-129")
local kit=require(script.Parent.RooftopKit)
local count,totals=0,{}
for _,name in {"MoonSky","MoonBase","MoonCrater","MoonRocket","MoonRover","MoonCrew","MoonDeck","MoonEdge"} do
 require(script.Parent[name])(root,kit)
 local total=0
 for _,p in root:GetDescendants() do
  if p:IsA("BasePart") then
   assert(p.Locked and p.Anchored and not (p.CanQuery or p.CanTouch or p.CanCollide),p.Name)
   if p.Position.Magnitude>110 then p.CastShadow=false end
   total+=1
  end
 end
 totals[name]=total-count
 count=total
end
assert(count+16<=5000,count) -- Includes the client dust pool.
totals.parts=count
if old then old:Destroy() end
root.Parent=store
return totals
