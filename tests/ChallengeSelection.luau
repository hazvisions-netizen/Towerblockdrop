-- Studio Client. The tile stub captures callbacks without sending a remote.
local P=require(game.ReplicatedStorage.FirstDrop.Collection)
local gui=Instance.new("ScreenGui")
local callbacks={}
local function tile(parent,name,bg,fg,cap,action)
 local b=Instance.new("TextButton",parent)
 b.Name=name callbacks[name]=action return b
end
local show=P(gui,tile,{mint="48E6CE",ink="20344B",paper="F5F0E6",signal="FFC83D"})
local function snapshot(ids)
 local list={}
 for _,id in ids do table.insert(list,{id=id,text=id,progress=1,goal=3}) end
 show({phase="BUILDING",profile={owned={},equipped={}},challenges={list=list}},false)
 return gui.Collection["Earn gear by levelling up"].Text
end
assert(snapshot({"First","Second"}):find("First"))
callbacks["›"]()
assert(snapshot({"First","Second"}):find("Second"))
assert(snapshot({"Other","First","Second"}):find("Second"))
assert(snapshot({"New"}):find("New"))
gui:Destroy()
return "PASS stable ID through refresh, reorder and fallback"
