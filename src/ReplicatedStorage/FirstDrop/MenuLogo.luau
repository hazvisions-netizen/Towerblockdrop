-- DA-089 animated logo: "DROP ANYTHING!" as chunky toy blocks, like tower floors. Letters drop in and bounce,
-- then every few seconds a bowling ball (the first payload) drops on a random letter and squashes it.
-- ReducedMotion keeps the logo still.
local TweenService=game:GetService("TweenService")
local Players=game:GetService("Players")
local NAVY=Color3.fromHex("20344B")
local COLS={"48E6CE","FF91CB","6EC6FF","E45C42","3867B5","FFC83D"}
local LIGHT={["48E6CE"]=true,["FF91CB"]=true,["6EC6FF"]=true,["FFC83D"]=true}
local function make(c,p,parent) local o=Instance.new(c) for k,v in p do o[k]=v end o.Parent=parent return o end
local function tw(o,t,g,s,d)
 local x=TweenService:Create(o,TweenInfo.new(t,s or Enum.EasingStyle.Quad,d or Enum.EasingDirection.Out),g)
 x:Play()
 return x
end
local function reduced() return Players.LocalPlayer:GetAttribute("ReducedMotion")==true end
local REST=UDim2.fromScale(.5,1)

return function(parent,font)
 local box=make("Frame",{Name="Logo",BackgroundTransparency=1,Size=UDim2.fromScale(1,1)},parent)
 local rows=make("Frame",{BackgroundTransparency=1,Size=UDim2.fromScale(1,1)},box)
 make("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,6)},rows)
 local blocks={}
 local function row(text,h,order,big)
  local r=make("Frame",{BackgroundTransparency=1,Size=UDim2.new(1,0,h,-6),LayoutOrder=order},rows)
  make("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Center,VerticalAlignment=Enum.VerticalAlignment.Bottom,Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder},r)
  for i=1,#text do
   local ch=text:sub(i,i)
   local col=if big then "FFC83D" else COLS[(i-1)%#COLS+1]
   local slot=make("Frame",{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),LayoutOrder=i},r)
   make("UIAspectRatioConstraint",{AspectRatio=if ch=="!" then .55 else .9},slot)
   local sh=make("Frame",{AnchorPoint=Vector2.new(.5,1),Position=UDim2.new(.5,3,1,6),Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromHex("0E1E2E"),BackgroundTransparency=.55,BorderSizePixel=0},slot)
   make("UICorner",{CornerRadius=UDim.new(.18,0)},sh)
   local b=make("Frame",{AnchorPoint=Vector2.new(.5,1),Position=REST,Size=UDim2.fromScale(1,1),Rotation=math.random(-5,5),BackgroundColor3=Color3.fromHex(col),BorderSizePixel=0,ZIndex=2},slot)
   make("UICorner",{CornerRadius=UDim.new(.18,0)},b)
   make("UIStroke",{Color=NAVY,Thickness=3,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},b)
   local gloss=make("Frame",{Size=UDim2.fromScale(1,.48),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=2},b)
   make("UICorner",{CornerRadius=UDim.new(.36,0)},gloss)
   make("UIGradient",{Rotation=90,Transparency=NumberSequence.new(.55,1)},gloss)
   local l=make("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.52),Size=UDim2.fromScale(.86,.86),Font=font,Text=ch,TextScaled=true,TextColor3=if LIGHT[col] then NAVY else Color3.new(1,1,1),ZIndex=3},b)
   make("UIStroke",{Color=NAVY,Thickness=if LIGHT[col] then 0 else 2},l)
   blocks[#blocks+1]={b=b,sh=sh,big=big}
  end
 end
 row("DROP",.56,1,true)
 row("ANYTHING!",.44,2,false)

 -- The bowling ball with finger holes (plain Frames, faded by transparency tweens: no CanvasGroup re-render)
 local ball=make("Frame",{AnchorPoint=Vector2.new(.5,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Visible=false,ZIndex=6},box)
 make("UICorner",{CornerRadius=UDim.new(1,0)},ball)
 make("UIGradient",{Rotation=45,Color=ColorSequence.new(Color3.fromHex("6A6390"),Color3.fromHex("1E1B2E"))},ball)
 local stroke=make("UIStroke",{Color=NAVY,Thickness=2},ball)
 local holes={}
 for _,p in {{.38,.3},{.58,.28},{.48,.48}} do
  local h=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(p[1],p[2]),Size=UDim2.fromScale(.15,.15),BackgroundColor3=Color3.fromHex("100E1E"),BorderSizePixel=0,ZIndex=7},ball)
  make("UICorner",{CornerRadius=UDim.new(1,0)},h)
  holes[#holes+1]=h
 end
 local function ballAlpha(a,t)
  if not t then
   ball.BackgroundTransparency=a stroke.Transparency=a
   for _,h in holes do h.BackgroundTransparency=a end
   return
  end
  tw(stroke,t,{Transparency=a})
  for _,h in holes do tw(h,t,{BackgroundTransparency=a}) end
 end

 local function hop(k,lift)
  local b=blocks[k]
  if not b then return end
  tw(b.b,.1,{Position=UDim2.new(.5,0,1,-lift)}).Completed:Connect(function() tw(b.b,.35,{Position=REST},Enum.EasingStyle.Bounce) end)
 end
 local function hit()
  local k=math.random(#blocks)
  local t=blocks[k].b
  local o=box.AbsolutePosition
  local x=t.AbsolutePosition.X+t.AbsoluteSize.X/2-o.X
  local y=t.AbsolutePosition.Y-o.Y
  local d=math.max(18,t.AbsoluteSize.X*.75)
  ball.Size=UDim2.fromOffset(d,d)
  ballAlpha(0)
  ball.Rotation=0
  ball.Position=UDim2.fromOffset(x,-d-o.Y)
  ball.Visible=true
  tw(ball,.45,{Position=UDim2.fromOffset(x,y)},Enum.EasingStyle.Quad,Enum.EasingDirection.In).Completed:Connect(function()
   -- squash the letter, its neighbours hop, the logo shakes, the ball bounces off and fades
   tw(t,.07,{Size=UDim2.fromScale(1.14,.7)}).Completed:Connect(function() tw(t,.6,{Size=UDim2.fromScale(1,1)},Enum.EasingStyle.Elastic) end)
   hop(k-1,10) hop(k+1,10) hop(k-2,5) hop(k+2,5)
   tw(box,.05,{Position=UDim2.fromOffset(0,4)}).Completed:Connect(function() tw(box,.3,{Position=UDim2.new()},Enum.EasingStyle.Elastic) end)
   local side=if math.random()<.5 then -1 else 1
   tw(ball,.3,{Position=UDim2.fromOffset(x+side*d*1.2,y-d*.9),Rotation=side*120}).Completed:Connect(function()
    ballAlpha(1,.45)
    tw(ball,.45,{Position=UDim2.fromOffset(x+side*d*2,y+d*1.5),Rotation=side*240,BackgroundTransparency=1},Enum.EasingStyle.Quad,Enum.EasingDirection.In).Completed:Connect(function() ball.Visible=false end)
   end)
  end)
 end

 -- Intro: letters drop in one by one and bounce on landing
 if not reduced() then
  for i,b in blocks do
   b.b.Position=UDim2.new(.5,0,1,-500)
   b.sh.BackgroundTransparency=1
   task.delay(.15+i*.07,function()
    tw(b.b,.6,{Position=REST},Enum.EasingStyle.Bounce)
    tw(b.sh,.6,{BackgroundTransparency=.55})
   end)
  end
 end
 task.spawn(function()
  task.wait(2.4)
  while box.Parent do
   if not reduced() and parent.Visible and box.AbsoluteSize.X>0 then hit() end
   task.wait(4.5)
  end
 end)
 return box
end
