-- DA-128. Require beside the four Rooftop modules in Edit after CheckYard.
-- Build into storage, never the active yard. Shared installs are add-only.
local localFile=game.PlaceId==0
assert(not game.RunService:IsRunning() and (localFile or
 (game.PlaceId==133893526452208 and game.GameId==10797496419)),"Wrong place or mode")
local display=workspace:FindFirstChild("MapDisplay")
assert(not (display and display:FindFirstChild("Rooftop")),"Rooftop already staged. Build in a clean local copy first.")
local scenery=game.ServerStorage:WaitForChild("SceneryStore",5)
assert(scenery and workspace.DropYard.Scenery:FindFirstChild("Harbour"),"Expected Harbour in Edit")
assert(not workspace.DropYard.Scenery:FindFirstChild("Rooftop"),"Rooftop already active")
local old=scenery:FindFirstChild("Rooftop")
assert(not old or (localFile and old:GetAttribute("Builder")=="DA-128"),"Stored set exists")
local root=Instance.new("Model")
root.Name="Rooftop"
root:SetAttribute("Builder","DA-128")
local kit=require(script.Parent.RooftopKit)(root)
local count,totals=0,{}
for _,name in {"RooftopRoof","RooftopCity","RooftopChopper"} do
 require(script.Parent[name])(root,kit)
 local total=0
 for _,p in root:GetDescendants() do if p:IsA("BasePart") then
  assert(p.Locked and p.Anchored and not (p.CanQuery or p.CanTouch or p.CanCollide),p.Name)
  total+=1
 end end
 totals[name]=total-count
 count=total
end
totals.parts=count
assert(count<=2000,tostring(count))
if old then old:Destroy() end
root.Parent=scenery
return totals
