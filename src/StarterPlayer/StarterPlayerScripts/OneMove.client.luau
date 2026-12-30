-- DA-095 One Move Away card (client). In the BUILDING phase after a loss, shows the one-floor change the server
-- found (oneMove in this player's private state). Open automatically for the first three rounds, then a small
-- "Tip" button. Left side, clear of the build controls; hidden while the menu is open. Read-only.
local Players=game:GetService("Players")
local TweenService=game:GetService("TweenService")
local player=Players.LocalPlayer
local F=game:GetService("ReplicatedStorage"):WaitForChild("FirstDrop")
local signal=F:WaitForChild("Signal")
local INK,PAPER,GOLD,MINT=Color3.fromHex("20344B"),Color3.fromHex("F5F0E6"),Color3.fromHex("FFC83D"),Color3.fromHex("48E6CE")
local FONT=Enum.Font.FredokaOne
local function new(c,p,parent) local o=Instance.new(c) for k,v in p do o[k]=v end o.Parent=parent return o end

local gui=new("ScreenGui",{Name="OneMove",ResetOnSpawn=false,ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets,DisplayOrder=8},player:WaitForChild("PlayerGui"))
local card=new("Frame",{AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,12,.5,0),Size=UDim2.fromOffset(240,150),BackgroundColor3=INK,BorderSizePixel=0,Visible=false},gui)
new("UICorner",{CornerRadius=UDim.new(0,16)},card)
new("UIStroke",{Color=MINT,Thickness=3},card)
local scale=new("UIScale",{},card)
new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(12,8),Size=UDim2.new(1,-50,0,26),Font=FONT,TextScaled=true,TextColor3=MINT,TextXAlignment=Enum.TextXAlignment.Left,Text="ONE MOVE AWAY"},card)
local body=new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(12,38),Size=UDim2.new(1,-24,0,84),Font=FONT,TextScaled=true,TextWrapped=true,TextColor3=PAPER,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,Text=""},card)
new("UITextSizeConstraint",{MaxTextSize=20},body)
new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(12,124),Size=UDim2.new(1,-24,0,18),Font=FONT,TextScaled=true,TextColor3=Color3.fromHex("AEB8C0"),TextXAlignment=Enum.TextXAlignment.Left,Text="True for that payload only"},card)
local close=new("TextButton",{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-8,0,8),Size=UDim2.fromOffset(28,28),BackgroundColor3=Color3.fromHex("E45C42"),Font=FONT,Text="X",TextScaled=true,TextColor3=PAPER},card)
new("UICorner",{CornerRadius=UDim.new(1,0)},close)
local pill=new("TextButton",{AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,12,.5,0),Size=UDim2.fromOffset(84,40),BackgroundColor3=MINT,Font=FONT,Text="Tip",TextScaled=true,TextColor3=INK,Visible=false},gui)
new("UICorner",{CornerRadius=UDim.new(0,20)},pill)
new("UIStroke",{Color=INK,Thickness=3},pill)

local function fit()
 local s=gui.AbsoluteSize
 if s.X>0 then scale.Scale=math.clamp(math.min(s.X*.34/240,s.Y*.4/150),.62,1) end
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
task.defer(fit)

local tip,rounds,dismissed=nil,0,nil
local function fl(n) return n..(if n==1 then " floor" else " floors") end
local function words(t)
 if t.add then
  return ("Adding a %s floor on top would have kept %s instead of %d against the %s."):format(t.to,fl(t.alive),t.was,t.object)
 end
 return ("Floor %d as %s instead of %s would have kept %s instead of %d against the %s."):format(t.floor,t.to,t.from,fl(t.alive),t.was,t.object)
end
local function reduced() return player:GetAttribute("ReducedMotion")==true end
local function show(open)
 body.Text=words(tip)
 pill.Visible=not open
 if open and not card.Visible then
  card.Visible=true
  if not reduced() then
   card.Position=UDim2.new(0,-260,.5,0)
   TweenService:Create(card,TweenInfo.new(.3,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.new(0,12,.5,0)}):Play()
  end
 elseif not open then
  card.Visible=false
 end
end
local function hide() card.Visible=false pill.Visible=false end
close.Activated:Connect(function() dismissed=tip and tip.round show(false) end)
pill.Activated:Connect(function() dismissed=nil show(true) end)

signal.OnClientEvent:Connect(function(s)
 if type(s)~="table" or not s.phase then return end
 if s.profile then rounds=s.profile.rounds or rounds end
 if s.oneMove~=nil or s.profile then tip=s.oneMove end
 if s.phase=="BUILDING" and tip and tip.round<s.round and not player:GetAttribute("MenuOpen") then
  show(rounds<=3 and dismissed~=tip.round)
 else
  hide()
 end
end)
