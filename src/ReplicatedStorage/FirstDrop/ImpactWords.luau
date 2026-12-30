-- One overlay for the current spectator target. Never predicts the next hit.
local gui=Instance.new("ScreenGui")
gui.Name="ImpactWords"
gui.ResetOnSpawn=false
gui.DisplayOrder=6
gui.Parent=game.Players.LocalPlayer.PlayerGui
local function label(name,y)
 local t=Instance.new("TextLabel")
 t.Name=name
 t.BackgroundTransparency=1
 t.AnchorPoint=Vector2.new(.5,.5)
 t.Position=UDim2.fromScale(.5,y)
 t.Font=Enum.Font.FredokaOne
 t.TextScaled=true
 t.Visible=false
 local stroke=Instance.new("UIStroke",t)
 stroke.Color=Color3.fromRGB(31,17,47)
 stroke.Thickness=4
 local cap=Instance.new("UISizeConstraint",t)
 cap.MaxSize=Vector2.new(620,98)
 t.Parent=gui
 return t
end
local count=label("Counter",.205)
local slam=label("Verdict",.335)
local Words={}
local last,shown,quiet
function Words.show(hit,reduced)
 local ready=hit and hit.word and (reduced or not hit.showAt or workspace:GetServerTimeNow()>=hit.showAt)
 if ready then
  local point=workspace.CurrentCamera:WorldToScreenPoint(hit.anchor)
  local size=gui.AbsoluteSize
  local width=math.min(size.X*.72,size.Y*.57,470)
  local margin=width*.64
  slam.Position=UDim2.fromOffset(math.clamp(point.X,margin,size.X-margin),size.Y*.38)
 end
 if last==hit and shown==ready and quiet==reduced then return end
 shown,quiet=ready,reduced
 last=hit
 count.Visible=false
 slam.Visible=false
 if not hit then return end
 local portrait=gui.AbsoluteSize.X<640
 count.Position=UDim2.fromScale(.5,if portrait then .213 elseif hit.anvil then .132 else .205)
 count.Text=hit.n.." SMASHED"
 count.TextColor3=Color3.fromHSV(math.max(.025,.15-.015*hit.n),.87,1)
 count.Visible=hit.n>0
 if ready then
  slam.Text=hit.word
  slam.TextColor3=if hit.word=="PANCAKED!" then Color3.fromRGB(255,207,28) else Color3.fromRGB(67,255,214)
  slam.Visible=true
 end
 local function pose(scale,tilt)
  local size=math.min(if hit.anvil then .085 else .115,.064+.007*hit.n)
  count.Size=UDim2.fromScale(.58*scale,(if portrait then math.min(size,.085) else size)*scale)
  local screen=gui.AbsoluteSize
  slam.Size=UDim2.fromOffset(math.min(screen.X*.72,screen.Y*.57,470)*scale,screen.Y*.12*scale)
  slam.Rotation=tilt-3
  count.Rotation=-tilt
 end
 if reduced then pose(1,0) return end
 pose(1.24,8)
 task.spawn(function()
  local t=0
  while t<.32 and last==hit do
   local beat=math.cos(t*32)*math.exp(-10*t)
   pose(1+.24*beat,8*beat)
   t+=game:GetService("RunService").RenderStepped:Wait()
  end
  if last==hit then pose(1,0) end
 end)
end
return Words
