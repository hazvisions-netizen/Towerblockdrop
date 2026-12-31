local F=game.ReplicatedStorage:WaitForChild("FirstDrop")
local signal=F:WaitForChild("Signal")
local me=game.Players.LocalPlayer
local view=require(F:WaitForChild("View"))
local effects=require(F:WaitForChild("Effects"))
local hints=require(F:WaitForChild("Hints"))
local impact=require(F:WaitForChild("Impact"))
local function motion()
 impact.reduced=me:GetAttribute("ReducedMotion")==true
end
me:GetAttributeChangedSignal("ReducedMotion"):Connect(motion)
motion()
local plots=require(F.Plots)
local lighting=game:GetService("Lighting")
lighting.ClockTime=14
lighting.Brightness=2.7
lighting.Ambient=Color3.fromRGB(102,107,133)
lighting.OutdoorAmbient=Color3.fromRGB(143,148,167)
lighting.GlobalShadows=true
lighting.ShadowSoftness=.48
lighting.ColorShift_Top=Color3.fromRGB(18,10,3)
local decorate=require(F:WaitForChild("YardDetail"))
local state,life
-- Only the disconnected preview predates DA-118. MapClient owns live map changes.
if game.PlaceId==0 and not script.Parent:FindFirstChild("MapClient") then
 local scenery=workspace:WaitForChild("DropYard"):WaitForChild("Scenery")
 local light=require(F.DropLight)
 local sunset=require(F:WaitForChild("Sunset"))
 local daylight={}
 for key in sunset.day do daylight[key]=lighting[key] end
 local active
 local function syncScenery()
  local root=scenery:FindFirstChild("Rooftop")
  if root==active then return end
  -- End the previous map's transient grade before snapshotting either baseline.
  light.setDusk(nil)
  if life then
   life.stop()
   for key,value in daylight do lighting[key]=value end
   life=nil
  end
  active=root
  if root then
   for key,value in sunset.day do lighting[key]=value end
   light.setDusk(sunset.dusk)
   life=sunset.start(root)
   if state then life.update(state) end
  end
 end
 scenery.ChildAdded:Connect(syncScenery)
 scenery.ChildRemoved:Connect(syncScenery)
 syncScenery()
end
local draw,hud=require(F:WaitForChild("HUD"))(function(key)
 if state then signal:FireServer(key,state.round) end
end,function(delta)
 if state then view.move(state,delta) view.apply(state,true) end
end)
F:WaitForChild("Equip").OnClientEvent:Connect(function(profile)
 if state and profile then
  state.profile=profile
  decorate(state,me.UserId)
 end
end)
local function watchGear(player)
 for _,key in {"DropBadge","DropTrim","DropBurst"} do
  player:GetAttributeChangedSignal(key):Connect(function()
   if state then decorate(state,me.UserId) end
  end)
 end
end
game.Players.PlayerAdded:Connect(watchGear)
for _,player in game.Players:GetPlayers() do watchGear(player) end
local function restore()
 view.target=0
 if state then
  for _,row in state.rows do if row.id==me.UserId then view.target=row.id end end
  view.apply(state,true)
 end
end
me.CharacterAdded:Connect(function() task.defer(restore) end)
local crowd=require(F:WaitForChild("Crowd"))(hud)
signal.OnClientEvent:Connect(function(nextState)
 local fresh=not state or state.round~=nextState.round
 if state then
  nextState.profile=nextState.profile or state.profile
  nextState.challenges=nextState.challenges or state.challenges
 end
 state=nextState
 crowd(state)
 if life then life.update(state) end
 if fresh then restore() end
 effects.update(state)
 decorate(state,me.UserId)
 draw(state,view.target)
 hints.show(state,game.Players.LocalPlayer:WaitForChild("PlayerGui"))
end)
signal:FireServer("Sync")
local elapsed,lastSize=0,nil
game:GetService("RunService"):BindToRenderStep("DropView",Enum.RenderPriority.Camera.Value+1,function(dt)
 if not state then return end
 view.apply(state,false)
 -- Leave room for the deck and expanded scores without changing the drop camera.
 if state.phase=="BUILDING" then
  local camera=workspace.CurrentCamera
  local size=camera.ViewportSize
  if hud.Build.Visible and size.Y<510 then camera.FieldOfView=74
  elseif size.X<640 and hud.Standings.Visible then camera.FieldOfView=if size.Y<710 then 79 else 62 end
 end
 effects.step(state)
 impact.step(state,view.target,plots,me.UserId)
 elapsed+=dt
 if elapsed>.1 or lastSize~=hud.AbsoluteSize then
  lastSize=hud.AbsoluteSize
  elapsed=0
  draw(state,view.target)
 end
end)
