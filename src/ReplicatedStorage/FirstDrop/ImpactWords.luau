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
local last
function Words.show(hit,reduced)
 if last==hit then return end
 last=hit
 count.Visible=false
 slam.Visible=false
 if not hit then return end
 count.Position=if hit.anvil then UDim2.fromScale(.5,.132) else UDim2.fromScale(.5,.205)
 count.Text=hit.n.." SMASHED"
 count.TextColor3=Color3.fromHSV(math.max(.025,.15-.015*hit.n),.87,1)
 count.Visible=hit.n>0
 if hit.word then
  slam.Text=hit.word
  slam.TextColor3=if hit.word=="PANCAKED!" then Color3.fromRGB(255,207,28) else Color3.fromRGB(67,255,214)
  slam.Visible=true
 end
 local function pose(scale,tilt)
  local size=math.min(if hit.anvil then .085 else .115,.064+.007*hit.n)
  count.Size=UDim2.fromScale(.58*scale,size*scale)
  slam.Size=UDim2.fromScale(.79*scale,.154*scale)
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
