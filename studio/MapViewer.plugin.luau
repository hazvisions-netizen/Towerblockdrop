-- Local plugin. MapViewer is a sibling ModuleScript.
if game.PlaceId~=133893526452208 and not (game.PlaceId==0 and workspace:FindFirstChild("MapDisplay")) then return end
local open=require(script.Parent.MapViewer)
local toolbar=plugin:CreateToolbar("Drop Anything · Maps")
for _,id in {"ALL MAPS","Harbour","Rooftop","Moon","Everest","Underwater"} do
 local b=toolbar:CreateButton("DA150"..id,"View "..id,"",id)
 b.Click:Connect(function() open(id) b:SetActive(false) end)
end
if workspace:FindFirstChild("MapDisplay") then task.defer(open,"ALL MAPS") end
