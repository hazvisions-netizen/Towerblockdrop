-- DA-132 yard restore. Run in the Studio command bar (Edit mode) when studio/CheckYard.luau says DropYard is
-- MISSING. Copies ServerStorage.YardBackup back into Workspace as DropYard. One undo step. If there is no
-- backup, run studio/RebuildYard.luau instead (rebuilds from source).
assert(not workspace:FindFirstChild("DropYard"),"DropYard exists: rename or remove it first if you really want to replace it")
local b=game.ServerStorage:FindFirstChild("YardBackup")
assert(b,"no ServerStorage.YardBackup: run studio/RebuildYard.luau")
local CHS=game:GetService("ChangeHistoryService")
local rec=CHS:TryBeginRecording("Restore DropYard from backup")
local y=b:Clone()
y.Name="DropYard"
y.Parent=workspace
if rec then CHS:FinishRecording(rec,Enum.FinishRecordingOperation.Commit) end
return "DropYard restored from backup saved "..tostring(b:GetAttribute("SavedAt"))
