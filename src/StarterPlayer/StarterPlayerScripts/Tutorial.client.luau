local player=game.Players.LocalPlayer
local F=game.ReplicatedStorage:WaitForChild("FirstDrop")
local signal=F:WaitForChild("Signal")
local screen=player:WaitForChild("PlayerGui")
local gui=Instance.new("ScreenGui")
gui.Name="Tutorial"
gui.ResetOnSpawn=false
gui.DisplayOrder=9
gui.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.Enabled=false
gui.Parent=screen
local active,finished,step,known=false,false,1,nil
local phase,alive,participating,plot,budget
local function finish()
 if not active then return end
 active=false
 finished=true
 known=true
 gui.Enabled=false
 player:SetAttribute("TutorialActive",false)
 signal:FireServer("Tut:done",0)
end
local paint=require(F.TutorialTips)(gui,finish)
game.RunService.PreRender:Connect(function()
 if not active then return end
 local hud=screen:FindFirstChild("FirstDrop")
 if not participating or player:GetAttribute("MenuOpen") or not hud or not hud.Enabled or hud.Collection.Visible or hud.Standings.Visible then
  paint(false)
  return
 end
 local target
 if phase=="BUILDING" and hud.Build.Visible and step<=2 then
  target=hud.Build.Deck:FindFirstChild(if step==1 then "Wood" else "Ready")
 elseif phase=="OBJECT_REVEAL" and step==3 then
  local stats=screen:FindFirstChild("StatCard")
  if stats and stats.Enabled then target=stats:FindFirstChild("Stats") end
 end
 local which=if step==5 and phase=="RESULTS" then (if alive>0 then 5 else 6) elseif target then step else 4
 paint(true,which,target,plot,budget)
end)
signal.OnClientEvent:Connect(function(s)
 if type(s)~="table" or not s.phase then return end
 if s.tutorialDone~=nil then known=s.tutorialDone end
 local me
 for _,r in s.rows or {} do
  if r.id==player.UserId then me=r end
 end

 if not active then
  local replay=player:GetAttribute("TutorialReplay")==true
  if not me or not (replay or (known==false and not finished)) then return end
  if replay then
   finished=false
   player:SetAttribute("TutorialReplay",false)
  end
  active=true
  step=1
  player:SetAttribute("TutorialActive",true)
 end

 participating=me~=nil
 if not me then return end
 plot=me.plot
 budget=me.budget
 phase=s.phase
 if phase=="BUILDING" then
  step=if me.ready then 3 elseif #(me.stack or {})>0 then 2 else 1
 elseif phase=="OBJECT_REVEAL" or phase=="COUNTDOWN" then step=3
 elseif phase=="DROP" then step=4
 elseif step==4 and phase=="RESULTS" and s.confirmed==true then
  step=5
  alive=(me.hit and me.hit.alive) or 0
  local token=(player:GetAttribute("TutorialToken") or 0)+1
  player:SetAttribute("TutorialToken",token)
  task.delay(4,function()
   if active and step==5 and player:GetAttribute("TutorialToken")==token then finish() end
  end)
 end

end)
