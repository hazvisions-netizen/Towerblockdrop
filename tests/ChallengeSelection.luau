-- Studio Client. Exercise the real next button, never the claim remote.
local P=require(game.ReplicatedStorage.FirstDrop.Collection)
local gui=Instance.new("ScreenGui",game.Players.LocalPlayer.PlayerGui)
gui.DisplayOrder=100
game.Debris:AddItem(gui,5)
local show=P(gui)
local profile={owned={},equipped={}}
local function snapshot(ids)
 local list={}
 for _,id in ids do table.insert(list,{id=id,text=id,progress=1,goal=3}) end
 show({phase="BUILDING",profile=profile,challenges={list=list}},{ready=false})
 return gui.Collection.Face.Daily.Cap.Face.Challenge.Text
end
assert(snapshot({"First","Second"}):find("First"))
gui.Collection.Visible=true
task.wait(.15)
local v=game.UserInputService:CreateVirtualInput()
v.ScreenInsets=gui.ScreenInsets
local button=gui.Collection.Face.Next
local pos=button.AbsolutePosition+button.AbsoluteSize/2
v:SendMousePosition(pos)
task.wait()
v:SendMouseButton(pos,Enum.UserInputType.MouseButton1,true)
task.wait(.1)
v:SendMouseButton(pos,Enum.UserInputType.MouseButton1,false)
task.wait(.1)
assert(snapshot({"First","Second"}):find("Second"))
assert(snapshot({"Other","First","Second"}):find("Second"))
assert(snapshot({"New"}):find("New"))
gui:Destroy()
return "PASS stable ID through refresh, reorder and fallback"
