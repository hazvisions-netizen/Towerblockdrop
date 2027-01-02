-- DA-095 One Move Away card (client). In the BUILDING phase after a loss, shows the one-floor change the server
-- found (oneMove in this player's private state). Open automatically for the first three rounds, then a small
-- "Tip" button. Above the deck, clear of the build controls; hidden while the menu is open. Read-only.
local Players=game:GetService("Players")
local player=Players.LocalPlayer
local F=game:GetService("ReplicatedStorage"):WaitForChild("FirstDrop")
local signal=F:WaitForChild("Signal")
local S,U=require(F.Style),require(F.UIKit)
local order=require(F.Materials).Order
local root=player:WaitForChild("PlayerGui")
local gui=Instance.new("ScreenGui")
gui.Name="OneMove"
gui.ResetOnSpawn=false
gui.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets
gui.DisplayOrder=8
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.Parent=root
local tip,rounds,dismissed=nil,0,nil
local show,fold
local card,f=U.button(gui,"Advice",function() dismissed=tip.round show(false) end)
local pill,cap=U.button(gui,"Tip",function() dismissed=nil show(true) end)
U.text(cap,"Title","TIP",.5,.45,1,1,19,S.yellow)
for _,b in {card,pill} do
 b.AnchorPoint=Vector2.new(.5,1)
 b.Visible=false
end
pill.Size=UDim2.fromOffset(66,44)
card.Size=UDim2.fromOffset(380,51)
local object=U.caption(f,"Against","",.723,.234,.50,.52,18,S.yellow)
local before=U.icon(f,S.material[1],.105,.51,40)
local after=U.icon(f,S.material[2],.39,.51,40)
local move=U.text(f,"Move","",.25,.257,.25,.5,18)
local arrow=U.text(f,"Swap","→",.24,.665,.18,.5,26,S.yellow)
local kept=U.text(f,"Kept","",.71,.706,.50,.53,19,S.green)
local function blocked()
 local hud=root:FindFirstChild("FirstDrop")
 return player:GetAttribute("MenuOpen") or player:GetAttribute("TutorialActive") or root:FindFirstChild("FirstDropHints")~=nil
  or (hud and (hud.Collection.Visible or hud.Standings.Visible or not hud.Build.Visible))
end
local function visibility()
 local hud=root:FindFirstChild("FirstDrop")
 if not hud or not hud:FindFirstChild("Standings") then gui.Enabled=false return end
 card.Position=UDim2.new(.5,0,1,-hud.Build.AbsoluteSize.Y-17)
 pill.Position=UDim2.new(.5,44-hud.Build.AbsoluteSize.X*.5,1,-hud.Build.AbsoluteSize.Y-6)
 gui.Enabled=not blocked()
end
local function asset(key) return "rbxassetid://"..S.material[table.find(order,key) or 1] end
function show(open)
 visibility()
 object.Text="LAST ROUND · "..tip.object:upper()
 before.Visible=not tip.add
 before.Image=asset(tip.from)
 after.Image=asset(tip.to)
 move.Text=if tip.add then "+ TOP" else "FLOOR "..tip.floor
 arrow.Visible=not tip.add
 kept.Text=tip.alive.." WOULD HAVE HELD"
 pill.Visible=not open
 if open and not card.Visible then
  card.Visible=true
  U.enter(f)
  fold=task.delay(6,function()
   fold=nil
   dismissed=tip.round
   show(false)
  end)
 elseif not open then
  if fold then task.cancel(fold) fold=nil end
  card.Visible=false
 end
end
task.spawn(function()
 local hud=root:WaitForChild("FirstDrop")
 for _,n in {"Standings","Collection","Build"} do hud:WaitForChild(n):GetPropertyChangedSignal("Visible"):Connect(visibility) end
 hud.Build:GetPropertyChangedSignal("AbsoluteSize"):Connect(visibility)
 root.ChildRemoved:Connect(visibility)
 player:GetAttributeChangedSignal("MenuOpen"):Connect(visibility)
end)
local function hide() if fold then task.cancel(fold) fold=nil end card.Visible=false pill.Visible=false end
signal.OnClientEvent:Connect(function(s)
 if type(s)~="table" or not s.phase then return end
 if s.profile then rounds=s.profile.rounds or rounds end
 if s.oneMove~=nil or s.profile then tip=s.oneMove end
 if s.phase=="BUILDING" and tip and tip.round<s.round and not player:GetAttribute("MenuOpen") then
  show(card.Visible or (rounds<=3 and dismissed~=tip.round))
 else
  hide()
 end
end)
