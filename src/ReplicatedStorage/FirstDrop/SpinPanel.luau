-- Client-only daily spin panel (DA-074). The server decides the result; this animates and reports it.
-- XP and WEIGHT must match SEGMENTS in ServerScriptService/Spin (clients cannot require server modules).
local TweenService=game:GetService("TweenService")
local PALETTE={"FFC83D","48E6CE","FF91CB","3867B5","E45C42","20344B"}
local TEXT_DARK={true,true,true,false,false,false}
local XP={10,15,20,25,30,50}
local WEIGHT={30,25,20,13,8,4}
local POINTER=270 -- wheel rotation that puts segment 1 under the top pointer

local function make(class,props,parent)
 local o=Instance.new(class)
 for k,v in props do o[k]=v end
 o.Parent=parent
 return o
end

return function(body,style,signal,getState)
 local font=(style and style.font) or Enum.Font.FredokaOne
 local conns,tween={},nil
 local spinning,spent,angle=false,false,0

 make("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,8)},body)
 local holder=make("Frame",{BackgroundTransparency=1,Size=UDim2.new(0.9,0,0,240),LayoutOrder=1},body)
 make("UIAspectRatioConstraint",{AspectRatio=1,AspectType=Enum.AspectType.FitWithinMaxSize},holder)
 make("UISizeConstraint",{MaxSize=Vector2.new(260,260)},holder)
 local wheel=make("Frame",{BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1)},holder)
 for i,hex in PALETTE do
  local pivot=make("Frame",{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Rotation=(i-1)*60},wheel)
  local bar=make("Frame",{AnchorPoint=Vector2.new(0,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(.5,.34),BackgroundColor3=Color3.fromHex(hex),BorderSizePixel=0},pivot)
  make("UICorner",{CornerRadius=UDim.new(0,8)},bar)
  make("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromScale(.22,0),Size=UDim2.fromScale(.7,1),Font=font,Text="+"..XP[i].." XP",TextScaled=true,TextColor3=if TEXT_DARK[i] then Color3.fromHex("20344B") else Color3.new(1,1,1)},bar)
 end
 local hub=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(.16,.16),BackgroundColor3=Color3.fromHex("20344B"),ZIndex=3},holder)
 make("UICorner",{CornerRadius=UDim.new(1,0)},hub)
 make("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,0),Position=UDim2.fromScale(.5,-.06),Size=UDim2.fromOffset(34,30),Font=font,Text="▼",TextScaled=true,TextColor3=Color3.fromHex("FFC83D"),TextStrokeTransparency=0,ZIndex=5},holder)

 local btn=make("TextButton",{LayoutOrder=2,Size=UDim2.fromOffset(220,56),BackgroundColor3=Color3.fromHex("FFC83D"),TextColor3=Color3.fromHex("20344B"),Font=font,TextScaled=true,Text="SPIN!"},body)
 make("UICorner",{CornerRadius=UDim.new(0,14)},btn)
 make("UIStroke",{Color=Color3.fromHex("20344B"),Thickness=3,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},btn)

 local lines={"One free spin every day. Odds:"}
 for i=1,6 do lines[#lines+1]=("+%d XP  %d%%"):format(XP[i],WEIGHT[i]) end
 make("TextLabel",{LayoutOrder=3,BackgroundTransparency=1,Size=UDim2.new(.9,0,0,130),Font=font,TextSize=16,TextColor3=Color3.new(1,1,1),TextYAlignment=Enum.TextYAlignment.Top,Text=table.concat(lines,"\n")},body)
 local status=make("TextLabel",{LayoutOrder=4,BackgroundTransparency=1,Size=UDim2.new(.9,0,0,30),Font=font,TextSize=20,TextColor3=Color3.fromHex("FFC83D"),Text=""},body)

 conns[#conns+1]=btn.Activated:Connect(function()
  if spinning or spent then return end
  spinning=true
  btn.Active=false
  status.Text="Spinning..."
  signal:FireServer("Spin",0)
 end)
 conns[#conns+1]=script.Parent:WaitForChild("MenuReply").OnClientEvent:Connect(function(msg) -- menu replies never reach Ben's state handler
  if type(msg)~="table" or msg.spin==nil or not spinning then return end
  local r=msg.spin
  if not r then
   spinning=false
   btn.Active=true
   status.Text="Spin unavailable right now, try again."
   return
  end
  local goal=angle+1080+(POINTER-(r.segment-1)*60-angle)%360
  angle=goal
  tween=TweenService:Create(wheel,TweenInfo.new(3,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Rotation=goal})
  tween.Completed:Connect(function(playback)
   if playback~=Enum.PlaybackState.Completed or not body.Parent then return end
   spinning=false
   spent=r.already
   btn.Active=not spent
   status.Text=if r.already then "Already spun today, come back tomorrow!" else "+"..r.xp.." XP!"
  end)
  tween:Play()
 end)
 conns[#conns+1]=body.Destroying:Connect(function()
  for _,c in conns do c:Disconnect() end
  if tween then tween:Cancel() end
 end)
end
