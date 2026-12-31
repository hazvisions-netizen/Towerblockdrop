-- DA-132 yard backup. Run in the Studio command bar (Edit mode) after an approved yard change, and only when
-- studio/CheckYard.luau says OK. Replaces ServerStorage.YardBackup with a locked copy of Workspace.DropYard.
local y=workspace:FindFirstChild("DropYard")
assert(y,"DropYard missing: restore it first, do not back up an empty place")
local n=0 for _,d in y:GetDescendants() do if d:IsA("BasePart") then n+=1 end end
assert(n>=1000,"DropYard has only "..n.." parts: check it before backing up")
local old=game.ServerStorage:FindFirstChild("YardBackup")
if old then old:Destroy() end
local copy=y:Clone()
copy.Name="YardBackup"
for _,d in copy:GetDescendants() do if d:IsA("BasePart") then d.Locked=true end end
copy.Parent=game.ServerStorage
copy:SetAttribute("SavedAt",DateTime.now():ToIsoDate())
copy:SetAttribute("Parts",n)
return "YardBackup saved: "..n.." parts"
