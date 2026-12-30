-- Client-only daily spin panel (DA-074). The server decides the result; this animates and reports it.
-- XP and WEIGHT must match SEGMENTS in ServerScriptService/Spin (clients cannot require server modules).
local TweenService=game:GetService("TweenService")
local PALETTE={"FFC83D","48E6CE","FF91CB","3867B5","E45C42","20344B"}
local TEXT_DARK={true,true,true,false,false,false}
local XP={10,15,20,25,30,50}
local WEIGHT={30,25,20,13,8,4}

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
 -- A real pie wheel drawn into an EditableImage: six slices centred on each prize, white dividers, yellow rim.
 -- The image and its labels rotate together under a fixed pointer. Falls back to a plain disc if no image memory.
 local wheel=make("ImageLabel",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Fit},holder)
 local okImg,img=pcall(function() return game:GetService("AssetService"):CreateEditableImage({Size=Vector2.new(256,256)}) end)
 if okImg and img then
  local N=256
  local buf=buffer.create(N*N*4)
  local cols={}
  for i,hex in PALETTE do local c=Color3.fromHex(hex) cols[i]={c.R*255,c.G*255,c.B*255} end
  local c,R=N/2,N/2-1
  for y=0,N-1 do
   for x=0,N-1 do
    local dx,dy=x+.5-c,y+.5-c
    local r=math.sqrt(dx*dx+dy*dy)
    local o=(y*N+x)*4
    if r<=R then
     local rgb
     if r>R-3 then rgb={32,52,75} -- navy outer edge
     elseif r>R-14 then rgb={255,200,61} -- yellow rim
     else
      local ang=math.deg(math.atan2(dx,-dy))%360 -- clockwise from the top
      local seg=math.floor((ang+30)/60)%6+1
      local off=((ang+30)%60) -- distance in degrees from the slice's start edge
      if math.min(off,60-off)*math.pi/180*r<1.6 and r>8 then rgb={255,255,255} else rgb=cols[seg] end
     end
     buffer.writeu8(buf,o,rgb[1]) buffer.writeu8(buf,o+1,rgb[2]) buffer.writeu8(buf,o+2,rgb[3]) buffer.writeu8(buf,o+3,255)
    end
   end
  end
  img:WritePixelsBuffer(Vector2.zero,Vector2.new(N,N),buf)
  wheel.ImageContent=Content.fromObject(img)
  conns[#conns+1]=body.Destroying:Connect(function() img:Destroy() end)
 else
  wheel.BackgroundTransparency=0
  wheel.BackgroundColor3=Color3.fromHex("F5F0E6")
  make("UICorner",{CornerRadius=UDim.new(1,0)},wheel)
  make("UIStroke",{Color=Color3.fromHex("FFC83D"),Thickness=6},wheel)
 end
 for i=1,6 do
  local a=math.rad((i-1)*60)
  make("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5+.3*math.sin(a),.5-.3*math.cos(a)),Size=UDim2.fromScale(.26,.13),Rotation=(i-1)*60,Font=font,Text="+"..XP[i],TextScaled=true,TextColor3=if TEXT_DARK[i] then Color3.fromHex("20344B") else Color3.new(1,1,1),ZIndex=2},wheel)
 end
 local hub=make("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(.24,.24),BackgroundColor3=Color3.fromHex("20344B"),ZIndex=3},holder)
 make("UICorner",{CornerRadius=UDim.new(1,0)},hub)
 make("TextLabel",{BackgroundTransparency=1,Size=UDim2.fromScale(1,1),Font=font,Text="XP",TextScaled=true,TextColor3=Color3.fromHex("FFC83D"),ZIndex=4},hub)
 make("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,0),Position=UDim2.fromScale(.5,-.08),Size=UDim2.fromScale(.16,.14),Font=font,Text="▼",TextScaled=true,TextColor3=Color3.fromHex("E45C42"),TextStrokeTransparency=0,ZIndex=5},holder)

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
  -- chip i sits (i-1)*60 degrees clockwise from the top, so rotate by -(i-1)*60 (mod 360) to bring it under the pointer
  local goal=angle+1080+(-(r.segment-1)*60-angle)%360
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
