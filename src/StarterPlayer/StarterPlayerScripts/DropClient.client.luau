-- Touch phones can rotate between both landscape orientations. Leave tablets on Sensor.
local screen=game.Players.LocalPlayer:WaitForChild("PlayerGui")
local camera=workspace.CurrentCamera
if game:GetService("UserInputService").TouchEnabled then
 while math.min(camera.ViewportSize.X,camera.ViewportSize.Y)<2 do camera:GetPropertyChangedSignal("ViewportSize"):Wait() end
 if math.min(camera.ViewportSize.X,camera.ViewportSize.Y)>=600 then
  screen.ScreenOrientation=Enum.ScreenOrientation.Sensor
 else
  local function landscape()
   screen.ScreenOrientation=Enum.ScreenOrientation.LandscapeSensor
  end
  -- StarterGui can reapply its default when the character first spawns.
  screen:GetPropertyChangedSignal("ScreenOrientation"):Connect(landscape)
  landscape()
 end
end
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
local state
local light=require(F:WaitForChild("DropLight"))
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
 light.remember(state)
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
