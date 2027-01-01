-- DA-026 prototype: three first-round hint cards, once per session (module locals, never persisted).
local Hints={}
local user=game.Players.LocalPlayer
local Budget=require(script.Parent.Materials).Budget
local TEXT={
 "Tap a material to stack floors • Tap here to skip",
 "Stronger floors cost more. You have "..Budget.." credits",
 "READY locks your tower • Survive for extra XP",
}
local DELAY=4
local style=require(script.Parent.Style)
local navy,gold,cream=Color3.fromHex(style.ink),Color3.fromHex(style.signal),Color3.fromHex(style.paper)
local replay=false
local seen,started=false,false
local screen,card,index,token
local advance
local function finish()
 seen,started,index=true,true,nil
 token=(token or 0)+1
 if screen then screen:Destroy() screen=nil end
end
local function showAt(i)
 index=i
 card.Text=TEXT[i]
 token=(token or 0)+1
 local mine=token
 task.delay(DELAY,function() if token==mine then advance() end end)
end
function advance()
 if not index then return end
 if index<#TEXT then showAt(index+1) else finish() end
end
local function ensure(gui)
 if screen then return end
 screen=Instance.new("ScreenGui")
 screen.Name="FirstDropHints"
 screen.ResetOnSpawn=false
 screen.DisplayOrder=6
 screen.Parent=gui
 card=Instance.new("TextButton")
 card.Name="Hint"
 card.AnchorPoint=Vector2.new(.5,1)
 local function fit()
  local short=screen.AbsoluteSize.Y<510
  card.AnchorPoint=Vector2.new(if short then 0 else .5,1)
  card.Position=if short then UDim2.new(0,8,1,-106) else UDim2.new(.5,0,1,-166)
  card.Size=if short then UDim2.fromOffset(126,90) else UDim2.new(.9,0,0,44)
 end
 screen:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
 fit()
 card.BackgroundColor3=navy
 card.BorderSizePixel=0
 card.AutoButtonColor=false
 card.FontFace=style.body
 card.TextScaled=true
 card.TextWrapped=true
 card.TextColor3=cream
 card.Parent=screen
 Instance.new("UICorner",card).CornerRadius=UDim.new(0,10)
 Instance.new("UITextSizeConstraint",card).MaxTextSize=21
 Instance.new("UISizeConstraint",card).MaxSize=Vector2.new(480,90)
 local stroke=Instance.new("UIStroke",card)
 stroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
 stroke.Color=gold
 stroke.Thickness=2
 card.Activated:Connect(finish)
end
function Hints.show(state,gui)
 if user:GetAttribute('MenuOpen') then return end
 if user:GetAttribute("TutorialActive") then return finish() end
 if seen then return end
 if not replay and state.profile and state.profile.rounds>0 then return finish() end
 local active=false
 for _,r in state.rows or {} do
  if r.id==user.UserId and not r.ready then active=true end
 end
 local building=state.phase=="BUILDING" and active
 if started and not building then return finish() end
 if building and not started then
  started=true
  TEXT[2]=(state.rules and state.rules.name or "STANDARD").." • "..(state.rules and state.rules.budget or Budget).." credits • "..(state.rules and state.rules.limit or 8).." floors" -- DA-039 round budget
  ensure(gui)
  showAt(1)
 end
end
user:GetAttributeChangedSignal("TutorialActive"):Connect(function()
 if screen and user:GetAttribute("TutorialActive") then finish() end
end)
local function settings()
 if user:GetAttribute("ResetHints") then
  finish()
  seen,started,replay=false,false,true
  user:SetAttribute("ResetHints",nil)
 end
 if screen then screen.Enabled=not user:GetAttribute("MenuOpen") end
end
user:GetAttributeChangedSignal("ResetHints"):Connect(settings)
user:GetAttributeChangedSignal("MenuOpen"):Connect(settings)
settings()
Hints.dismiss=finish
return Hints
