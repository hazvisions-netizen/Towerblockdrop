-- Client-only daily spin panel (DA-074, polished DA-085). The server decides the result; this animates and reports it.
-- XP and WEIGHT must match SEGMENTS in ServerScriptService/Spin (clients cannot require server modules).
local TweenService=game:GetService("TweenService")
local Players=game:GetService("Players")
local UISounds=require(script.Parent:WaitForChild("UISounds"))
local PALETTE={"FFC83D","48E6CE","FF91CB","3867B5","E45C42","20344B"}
local TEXT_DARK={true,true,true,false,false,false}
local XP={10,15,20,25,30,50}
local WEIGHT={30,25,20,13,8,4}
local NAVY=Color3.fromHex("20344B")
local YELLOW=Color3.fromHex("FFC83D")
local RED=Color3.fromHex("E45C42")
local WHITE=Color3.new(1,1,1)

local function make(class,props,parent)
 local o=Instance.new(class)
 for k,v in props do o[k]=v end
 o.Parent=parent
 return o
end
local function reduced() return Players.LocalPlayer:GetAttribute("ReducedMotion")==true end
local function play(o,t,goal,style,dir)
 local x=TweenService:Create(o,TweenInfo.new(t,style or Enum.EasingStyle.Quad,dir or Enum.EasingDirection.Out),goal)
 x:Play()
 return x
end

return function(body,style,signal,getState)
 local font=(style and style.font) or Enum.Font.FredokaOne
 local conns,tween={},nil
 local spinning,spent,angle=false,false,0
 local blinkers,pulse,tick={},nil,nil

 make("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,8)},body)
 local holder=make("Frame",{BackgroundTransparency=1,Size=UDim2.new(.9,0,0,250),LayoutOrder=1},body)
 make("UIAspectRatioConstraint",{AspectRatio=1,AspectType=Enum.AspectType.FitWithinMaxSize},holder)
 make("UISizeConstraint",{MaxSize=Vector2.new(280,280)},holder)

 -- Soft elliptical shadow under the wheel
 local ws=make("Frame",{Name="WheelShadow",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.52,1),Size=UDim2.fromScale(.8,.1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=.62,BorderSizePixel=0,ZIndex=0},holder)
 make("UICorner",{CornerRadius=UDim.new(.5,0)},ws)

 -- Wheel: bevelled gold rim (gradient) around a pie face built from 1-degree spokes with white dividers.
 local wheel=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundColor3=WHITE,BorderSizePixel=0,ZIndex=1},holder)
 make("UICorner",{CornerRadius=UDim.new(1,0)},wheel)
 make("UIGradient",{Rotation=90,Color=ColorSequence.new(Color3.fromHex("FFF2A6"),Color3.fromHex("C98B12"))},wheel)
 make("UIStroke",{Color=NAVY,Thickness=4},wheel)
 local face=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(.86,.86),BackgroundTransparency=1},wheel)
 for deg=0,359 do
  local seg=math.floor(((deg+30)%360)/60)+1
  local divider=(deg+30)%60==0
  local pivot=make("Frame",{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Rotation=deg},face)
  make("Frame",{AnchorPoint=Vector2.new(.5,1),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(if divider then .018 else .03,.5),BackgroundColor3=if divider then WHITE else Color3.fromHex(PALETTE[seg]),BorderSizePixel=0,ZIndex=if divider then 2 else 1},pivot)
 end
 for i=1,6 do
  local a=math.rad((i-1)*60)
  make("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5+.3*math.sin(a),.5-.3*math.cos(a)),Size=UDim2.fromScale(.26,.13),Rotation=(i-1)*60,Font=font,Text="+"..XP[i],TextScaled=true,TextColor3=if TEXT_DARK[i] then NAVY else WHITE,TextStrokeTransparency=if TEXT_DARK[i] then 1 else .6,ZIndex=3},wheel)
 end

 -- 12 rim bulbs, alternating white and yellow; they blink while spinning
 local studs={}
 for i=1,12 do
  local a=math.rad((i-1)*30+15)
  local stud=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5+.465*math.sin(a),.5-.465*math.cos(a)),Size=UDim2.fromScale(.05,.05),BackgroundColor3=if i%2==1 then WHITE else YELLOW,BorderSizePixel=0,ZIndex=4},wheel)
  make("UICorner",{CornerRadius=UDim.new(1,0)},stud)
  make("UIStroke",{Color=NAVY,Thickness=1.5},stud)
  studs[i]=stud
 end

 -- Static gloss on the top-left; lives on the holder so it does not rotate with the wheel
 local gloss=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(.86,.86),BackgroundColor3=WHITE,BorderSizePixel=0,ZIndex=5},holder)
 make("UICorner",{CornerRadius=UDim.new(1,0)},gloss)
 make("UIGradient",{Rotation=45,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,.55),NumberSequenceKeypoint.new(.45,1),NumberSequenceKeypoint.new(1,1)})},gloss)

 -- Hub with its own shadow and gradient
 local hubShadow=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,0,.5,4),Size=UDim2.fromScale(.24,.24),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=.5,BorderSizePixel=0,ZIndex=6},holder)
 make("UICorner",{CornerRadius=UDim.new(1,0)},hubShadow)
 local hub=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(.24,.24),BackgroundColor3=NAVY,ZIndex=7},holder)
 make("UICorner",{CornerRadius=UDim.new(1,0)},hub)
 make("UIStroke",{Color=YELLOW,Thickness=3},hub)
 make("UIGradient",{Rotation=90,Color=ColorSequence.new(Color3.fromHex("3B5A7A"),NAVY)},hub)
 make("TextLabel",{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Font=font,Text="XP",TextScaled=true,TextColor3=YELLOW,ZIndex=8},hub)

 -- Chunky red pointer with a drop shadow; it ticks while the wheel spins
 local pointer=make("Frame",{Name="Pointer",AnchorPoint=Vector2.new(.5,0),Position=UDim2.fromScale(.5,-.09),Size=UDim2.fromScale(.17,.15),BackgroundTransparency=1,ZIndex=9},holder)
 make("TextLabel",{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(2,4),Font=font,Text="▼",TextScaled=true,TextColor3=Color3.new(0,0,0),TextTransparency=.6,ZIndex=9},pointer)
 make("TextLabel",{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Font=font,Text="▼",TextScaled=true,TextColor3=RED,TextStrokeTransparency=0,TextStrokeColor3=NAVY,ZIndex=10},pointer)

 -- Result badge: "+N XP!" pops in with a bounce
 local badge=make("TextLabel",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.86,.1),Size=UDim2.fromOffset(110,42),BackgroundColor3=YELLOW,Font=font,Text="",TextScaled=true,TextColor3=NAVY,Visible=false,ZIndex=11},holder)
 make("UICorner",{CornerRadius=UDim.new(0,21)},badge)
 make("UIStroke",{Color=NAVY,Thickness=3,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},badge)
 local badgeScale=make("UIScale",{Scale=0},badge)
 local function showBadge(text)
  badge.Text=text
  badge.Visible=true
  badgeScale.Scale=0
  play(badgeScale,.45,{Scale=1},Enum.EasingStyle.Back)
 end
 local function hideBadge() badge.Visible=false badgeScale.Scale=0 end

 local btn=make("TextButton",{LayoutOrder=2,Size=UDim2.fromOffset(220,56),BackgroundColor3=YELLOW,TextColor3=NAVY,Font=font,TextScaled=true,Text="SPIN!",AutoButtonColor=false},body)
 make("UICorner",{CornerRadius=UDim.new(0,16)},btn)
 make("UIStroke",{Color=NAVY,Thickness=3,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},btn)
 make("UIGradient",{Rotation=90,Color=ColorSequence.new(Color3.fromHex("FFE07A"),YELLOW)},btn)
 local btnScale=make("UIScale",{},btn)
 conns[#conns+1]=btn.MouseEnter:Connect(function() if btn.Active then UISounds.hover() end end)

 local odds={}
 for i=1,6 do odds[#odds+1]=("+%d XP %d%%"):format(XP[i],WEIGHT[i]) end
 local lines={"One free spin every day. Odds:",table.concat(odds,"  ·  ",1,3),table.concat(odds,"  ·  ",4,6)}
 make("TextLabel",{LayoutOrder=4,BackgroundTransparency=1,Size=UDim2.new(.95,0,0,60),Font=font,TextSize=16,TextColor3=WHITE,TextYAlignment=Enum.TextYAlignment.Top,Text=table.concat(lines,"\n")},body)
 local status=make("TextLabel",{LayoutOrder=3,BackgroundTransparency=1,Size=UDim2.new(.9,0,0,30),Font=font,TextSize=20,TextColor3=YELLOW,Text=""},body)

 local function blinkOn()
  if reduced() then return end
  for i,s in studs do
   blinkers[#blinkers+1]=TweenService:Create(s,TweenInfo.new(.25,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,-1,true),{BackgroundColor3=if i%2==1 then YELLOW else WHITE})
   blinkers[#blinkers]:Play()
  end
 end
 local function blinkOff()
  for _,t in blinkers do t:Cancel() end
  table.clear(blinkers)
  for i,s in studs do s.BackgroundColor3=if i%2==1 then WHITE else YELLOW end
 end
 local function pulseOn()
  if pulse or reduced() then return end
  pulse=TweenService:Create(btnScale,TweenInfo.new(.7,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Scale=1.05})
  pulse:Play()
 end
 local function pulseOff() if pulse then pulse:Cancel() pulse=nil end btnScale.Scale=1 end
 local function ticksOn()
  if tick or reduced() then return end
  pointer.Rotation=-10
  tick=TweenService:Create(pointer,TweenInfo.new(.1,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Rotation=10})
  tick:Play()
 end
 local function ticksOff() if tick then tick:Cancel() tick=nil end pointer.Rotation=0 end

 conns[#conns+1]=btn.Activated:Connect(function()
  if spinning or spent then return end
  UISounds.click()
  spinning=true
  btn.Active=false
  status.Text="Spinning..."
  pulseOff()
  hideBadge()
  blinkOn()
  signal:FireServer("Spin",0)
 end)
 conns[#conns+1]=script.Parent:WaitForChild("MenuReply").OnClientEvent:Connect(function(msg) -- menu replies never reach Ben's state handler
  if type(msg)~="table" or msg.spin==nil or not spinning then return end
  local r=msg.spin
  if not r then
   spinning=false
   btn.Active=true
   status.Text="Spin unavailable right now, try again."
   blinkOff()
   pulseOn()
   return
  end
  -- prize i sits (i-1)*60 degrees clockwise from the top, so rotate by -(i-1)*60 (mod 360) to bring it under the pointer
  local goal=angle+1080+(-(r.segment-1)*60-angle)%360
  angle=goal
  ticksOn()
  tween=TweenService:Create(wheel,TweenInfo.new(3,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Rotation=goal})
  tween.Completed:Connect(function(playback)
   if playback~=Enum.PlaybackState.Completed or not body.Parent then return end
   spinning=false
   spent=r.already
   btn.Active=not spent
   btn.BackgroundColor3=if spent then Color3.fromHex("AEB8C0") else YELLOW
   status.Text=if r.already then "Already spun today, come back tomorrow!" else "You won +"..r.xp.." XP!"
   blinkOff()
   ticksOff()
   if spent then hideBadge() else showBadge("+"..r.xp.." XP!") end
   if btn.Active then pulseOn() else pulseOff() end
  end)
  tween:Play()
 end)
 conns[#conns+1]=body.Destroying:Connect(function()
  for _,c in conns do c:Disconnect() end
  if tween then tween:Cancel() end
  blinkOff()
  ticksOff()
  pulseOff()
 end)
 pulseOn()
end
