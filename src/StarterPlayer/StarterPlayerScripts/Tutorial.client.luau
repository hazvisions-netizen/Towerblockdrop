-- DA-106 first-round tutorial (client only). Guides one round with a short bubble and a pointer per step.
-- Read-only: it never changes rules, timing or rewards. Skippable, shown once per profile (tutorialDone from the
-- private state, stored by ServerScriptService/Onboarding), replayable via the TutorialReplay attribute from Settings.
local Players=game:GetService("Players")
local TweenService=game:GetService("TweenService")
local player=Players.LocalPlayer
local F=game:GetService("ReplicatedStorage"):WaitForChild("FirstDrop")
local signal=F:WaitForChild("Signal")

local INK,PAPER,GOLD=Color3.fromHex("20344B"),Color3.fromHex("F5F0E6"),Color3.fromHex("FFC83D")
local FONT=Enum.Font.FredokaOne
local DOWN_AT=UDim2.new(.5,0,0,82)
local SIDE_AT=UDim2.new(1,6,0,38)
local TEXT={
 "Tap a material to add a floor",
 "Stack more floors, then tap READY",
 "This is what drops. Check its stats!",
 "Watch your tower take the hit!",
}

local function reduced() return player:GetAttribute("ReducedMotion")==true end
local new=function(c,p,parent) local o=Instance.new(c) for k,v in p do o[k]=v end o.Parent=parent return o end

local gui=new("ScreenGui",{Name="Tutorial",ResetOnSpawn=false,ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets,DisplayOrder=9,Enabled=true},player:WaitForChild("PlayerGui"))
local root=new("Frame",{AnchorPoint=Vector2.new(.5,0),Position=UDim2.fromScale(.5,.32),Size=UDim2.fromOffset(340,116),BackgroundTransparency=1,Visible=false},gui)
local scale=new("UIScale",{},root)
local bubble=new("Frame",{Size=UDim2.new(1,0,0,76),BackgroundColor3=INK,BorderSizePixel=0},root)
new("UICorner",{CornerRadius=UDim.new(0,18)},bubble)
new("UIStroke",{Color=GOLD,Thickness=3},bubble)
local line=new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(14,8),Size=UDim2.new(1,-28,0,36),Font=FONT,TextScaled=true,TextColor3=PAPER,TextXAlignment=Enum.TextXAlignment.Left,Text=""},bubble)
new("UITextSizeConstraint",{MaxTextSize=22,MinTextSize=10},line)
local skip=new("TextButton",{Position=UDim2.new(1,-80,1,-30),Size=UDim2.fromOffset(68,22),BackgroundColor3=GOLD,BorderSizePixel=0,Font=FONT,TextScaled=true,TextColor3=INK,Text="SKIP",AutoButtonColor=true},bubble)
new("UICorner",{CornerRadius=UDim.new(0,8)},skip)
new("UITextSizeConstraint",{MaxTextSize=14},skip)
local down=new("TextLabel",{AnchorPoint=Vector2.new(.5,0),BackgroundTransparency=1,Position=DOWN_AT,Size=UDim2.fromOffset(40,30),Font=FONT,TextScaled=true,TextColor3=GOLD,Text="▼",Visible=false},root)
local side=new("TextLabel",{AnchorPoint=Vector2.new(0,.5),BackgroundTransparency=1,Position=SIDE_AT,Size=UDim2.fromOffset(32,40),Font=FONT,TextScaled=true,TextColor3=GOLD,Text="▶",Visible=false},root)

-- Phones: scale the bubble down so it never covers much of the screen
local fitScale=1
local function fit()
 local s=gui.AbsoluteSize
 if s.X<=0 then return end
 fitScale=math.clamp(math.min(s.X*.86/372,s.Y*.5/116),.6,1)
 scale.Scale=fitScale
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
task.defer(fit)

local tween
local function point(arrow)
 if tween then tween:Cancel() tween=nil end
 down.Visible=arrow==down
 side.Visible=arrow==side
 if not arrow then return end
 local at=if arrow==down then DOWN_AT else SIDE_AT
 arrow.Position=at
 if reduced() then return end
 tween=TweenService:Create(arrow,TweenInfo.new(.45,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Position=at+(if arrow==down then UDim2.fromOffset(0,8) else UDim2.fromOffset(8,0))})
 tween:Play()
end

local active,finished,step,resultText=false,false,1,""
local known -- last tutorialDone seen in a private copy; public broadcasts do not carry it
local want,pointing -- want = {text, arrow} while a step is due; nil otherwise

local function paint()
 local on=want~=nil and active and player:GetAttribute("MenuOpen")~=true
 if not on then
  root.Visible=false
  pointing=nil
  point(nil)
  return
 end
 line.Text=want.text
 if not root.Visible then
  root.Visible=true
  if not reduced() then
   scale.Scale=fitScale*.85
   TweenService:Create(scale,TweenInfo.new(.25,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=fitScale}):Play()
  end
 end
 if want.arrow~=pointing then
  pointing=want.arrow
  point(want.arrow)
 end
end

local function finish()
 if not active then return end
 active=false
 finished=true
 known=true
 want=nil
 paint()
 player:SetAttribute("TutorialActive",false)
 signal:FireServer("Tut:done",0)
end
skip.Activated:Connect(finish)

player:GetAttributeChangedSignal("MenuOpen"):Connect(paint)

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

 if not me then
  want=nil
  paint()
  return
 end

 local phase=s.phase
 local stack=me.stack or {}
 if step==1 and phase=="BUILDING" and #stack>=1 then step=2 end
 if step==2 and (me.ready==true or phase~="BUILDING") then step=3 end
 if step==3 and phase=="DROP" then step=4 end
 if step==4 and phase=="RESULTS" and s.confirmed==true then
  step=5
  local alive=(me.hit and me.hit.alive) or 0
  resultText=if alive>0 then "You kept "..alive.." floors! Most floors left wins." else "Wiped out! Try stronger floors at the bottom."
  local token=(player:GetAttribute("TutorialToken") or 0)+1
  player:SetAttribute("TutorialToken",token)
  task.delay(4,function()
   if active and step==5 and player:GetAttribute("TutorialToken")==token then finish() end
  end)
 end

 if step<=2 then
  want=if phase=="BUILDING" then {text=TEXT[step],arrow=down} else nil
 elseif step==3 then
  want=if phase=="OBJECT_REVEAL" then {text=TEXT[3],arrow=side} else nil
 elseif step==4 then
  want=if phase=="DROP" then {text=TEXT[4],arrow=nil} else nil
 else
  want={text=resultText,arrow=nil}
 end
 paint()
end)
