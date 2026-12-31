-- DA-128 isolated preview. Require this ModuleScript beside the four Rooftop modules in local Edit.
assert(game.PlaceId==0 and not game.RunService:IsRunning(),"Local Edit only")
local yard=workspace.DropYard
local scenery=yard.Scenery
local old=scenery:FindFirstChild("Rooftop")
assert(not old or old:GetAttribute("Builder")=="DA-128","Unknown set")
local root=Instance.new("Model")
root.Name="Rooftop"
root:SetAttribute("Builder","DA-128")
local kit=require(script.Parent.RooftopKit)(root)
local count,totals=0,{}
for _,name in {"RooftopRoof","RooftopCity","RooftopChopper"} do
 require(script.Parent[name])(root,kit)
 local total=0
 for _,p in root:GetDescendants() do if p:IsA("BasePart") then total+=1 end end
 totals[name]=total-count
 count=total
end
totals.parts=count
assert(count<=2000,tostring(count))
if old then old:Destroy() end
root.Parent=scenery
return totals
