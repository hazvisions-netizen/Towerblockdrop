-- DA-132 yard backup. Run in the Studio command bar (Edit mode) after an approved yard change, and only when
-- studio/CheckYard.luau says OK. Replaces ServerStorage.YardBackup with a locked copy of Workspace.DropYard.
assert(game.RunService:IsEdit(),"Edit only")
local display=workspace:FindFirstChild("MapDisplay")
local y=workspace:FindFirstChild("DropYard")
assert(y,"DropYard missing: restore it first, do not back up an empty place")
local n=0 for _,d in y:GetDescendants() do if d:IsA("BasePart") then n+=1 end end
assert(n>=1000,"DropYard has only "..n.." parts: check it before backing up")
local old=game.ServerStorage:FindFirstChild("YardBackup")
-- Real maps stay in place. Back up the yard only, never a second live display.
local copy=y:Clone()
if display then
 for _,m in require(game.ReplicatedStorage.FirstDrop.Maps:Clone()) do
  local set=display:FindFirstChild(m.set)
  if set then
   assert(set:GetAttribute("MapHome") and set:GetAttribute("DisplayX"),m.set.." has no home")
   copy:SetAttribute("Display_"..m.set,set:GetAttribute("DisplayX"))
  end
 end
end
copy.Name="YardBackup"
for _,d in copy:GetDescendants() do if d:IsA("BasePart") then d.Locked=true end end
if old then old:Destroy() end
copy.Parent=game.ServerStorage
copy:SetAttribute("SavedAt",DateTime.now():ToIsoDate())
copy:SetAttribute("Parts",n)
return "YardBackup saved: "..n.." parts"
