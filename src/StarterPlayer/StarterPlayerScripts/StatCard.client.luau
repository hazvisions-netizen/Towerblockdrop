-- DA-088 payload stat card (client only). During OBJECT_REVEAL and COUNTDOWN it shows the payload's name, a 3D view
-- and four 1-5 bars derived from Objects (relative to all payloads), plus a short hint. Hides when the drop starts.
-- Read-only: it never changes the payload choice, timing or damage.
local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local TweenService=game:GetService("TweenService")
local player=Players.LocalPlayer
local F=game:GetService("ReplicatedStorage"):WaitForChild("FirstDrop")
local objects=require(F:WaitForChild("Objects"))
local models=require(F:WaitForChild("Models"))
local signal=F:WaitForChild("Signal")

local INK,PAPER,GOLD=Color3.fromHex("20344B"),Color3.fromHex("F5F0E6"),Color3.fromHex("FFC83D")
local FONT=Enum.Font.FredokaOne
local STATS={
 {key="mass",label="WEIGHT",color="E45C42"},
 {key="strength",label="POWER",color="FFC83D"},
 {key="area",label="SIZE",color="48E6CE"},
 {key="bounce",label="BOUNCE",color="FF91CB"},
}
-- 1..5 relative to the payload list, so bars stay right if Objects values change
local range={}
for _,s in STATS do
 local lo,hi=math.huge,-math.huge
 for _,o in objects do lo=math.min(lo,o[s.key]) hi=math.max(hi,o[s.key]) end
 range[s.key]={lo,hi}
end
local function level(o,key)
 local lo,hi=range[key][1],range[key][2]
 if hi<=lo then return 3 end
 return 1+math.round(4*(o[key]-lo)/(hi-lo))
end
local function hint(o)
 local w,p,s,b=level(o,"mass"),level(o,"strength"),level(o,"area"),level(o,"bounce")
 local shape=if s<=2 then "Narrow" elseif s>=4 then "Wide" else "Medium"
 local force=if p>=4 or w>=4 then "heavy" elseif p<=2 then "soft" else "solid"
 local what=if s<=2 and (p>=4 or w>=4) then "punches deep through floors"
  elseif s>=4 then "spreads damage across every floor"
  elseif b>=4 then "bounces back for a second hit"
  else "hits the top floors hard"
 return shape.." and "..force..": "..what
end

local new=function(c,p,parent) local o=Instance.new(c) for k,v in p do o[k]=v end o.Parent=parent return o end
local gui=new("ScreenGui",{Name="StatCard",ResetOnSpawn=false,ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets,DisplayOrder=8,Enabled=true},player:WaitForChild("PlayerGui"))
local card=new("Frame",{AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,300,.5,0),Size=UDim2.fromOffset(250,300),BackgroundColor3=INK,BorderSizePixel=0,Visible=false},gui)
new("UICorner",{CornerRadius=UDim.new(0,18)},card)
new("UIStroke",{Color=GOLD,Thickness=3},card)
new("UISizeConstraint",{MaxSize=Vector2.new(250,300)},card)
local scale=new("UIScale",{},card)
local title=new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(14,8),Size=UDim2.new(1,-28,0,30),Font=FONT,TextScaled=true,TextColor3=GOLD,TextXAlignment=Enum.TextXAlignment.Left,Text=""},card)
local view=new("ViewportFrame",{Position=UDim2.fromOffset(14,42),Size=UDim2.new(1,-28,0,86),BackgroundColor3=Color3.fromHex("2C4866"),BorderSizePixel=0,Ambient=Color3.fromRGB(200,200,200),LightColor=Color3.new(1,1,1),LightDirection=Vector3.new(-1,-1,-1)},card)
new("UICorner",{CornerRadius=UDim.new(0,12)},view)
local cam=new("Camera",{FieldOfView=40},view)
view.CurrentCamera=cam
local bars={}
for i,s in STATS do
 local y=136+(i-1)*26
 new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(14,y),Size=UDim2.fromOffset(78,22),Font=FONT,TextScaled=true,TextColor3=PAPER,TextXAlignment=Enum.TextXAlignment.Left,Text=s.label},card)
 local pips={}
 for k=1,5 do
  local pip=new("Frame",{Position=UDim2.fromOffset(96+(k-1)*28,y+3),Size=UDim2.fromOffset(24,16),BackgroundColor3=Color3.fromHex(s.color),BorderSizePixel=0},card)
  new("UICorner",{CornerRadius=UDim.new(0,5)},pip)
  pips[k]=pip
 end
 bars[s.key]=pips
end
local tip=new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(14,242),Size=UDim2.new(1,-28,0,34),Font=FONT,TextScaled=true,TextWrapped=true,TextColor3=PAPER,TextXAlignment=Enum.TextXAlignment.Left,Text=""},card)
new("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(14,276),Size=UDim2.new(1,-28,0,18),Font=FONT,TextScaled=true,TextColor3=Color3.fromHex("AEB8C0"),TextXAlignment=Enum.TextXAlignment.Left,Text="Same drop speed for everyone"},card)

-- Phones: shrink the card so it never covers more than about a third of the screen width
local function fit()
 local s=gui.AbsoluteSize
 if s.X<=0 then return end
 scale.Scale=math.clamp(math.min(s.X*.36/250,s.Y*.55/300),.62,1)
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
task.defer(fit)

local shown,current,model,spin
local function reduced() return player:GetAttribute("ReducedMotion")==true end
local function fill(id)
 local o=objects[id]
 if not o then return end
 title.Text=o.name
 for _,s in STATS do
  local n=level(o,s.key)
  for k,pip in bars[s.key] do pip.BackgroundTransparency=if k<=n then 0 else .78 end
 end
 tip.Text=hint(o)
 if model then model:Destroy() end
 model=models.payload(id)
 model.Parent=view
 local cf,size=model:GetBoundingBox()
 local r=math.max(size.X,size.Y,size.Z)
 local centre=cf.Position
 local angle=0
 if spin then spin:Disconnect() end
 local function place() cam.CFrame=CFrame.lookAt(centre+Vector3.new(math.sin(angle)*r*1.5,r*.55,math.cos(angle)*r*1.5),centre) end
 place()
 spin=RunService.RenderStepped:Connect(function(dt)
  if not reduced() then angle+=dt*.8 place() end
 end)
end
local function show(id)
 if current~=id then current=id fill(id) end
 if shown then return end
 shown=true
 card.Visible=true
 if reduced() then card.Position=UDim2.new(1,-12,.5,0) return end
 card.Position=UDim2.new(1,300,.5,0)
 TweenService:Create(card,TweenInfo.new(.3,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Position=UDim2.new(1,-12,.5,0)}):Play()
end
local function hide()
 if not shown then return end
 shown=false
 if spin then spin:Disconnect() spin=nil end
 current=nil
 if reduced() then card.Visible=false return end
 local tw=TweenService:Create(card,TweenInfo.new(.2,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Position=UDim2.new(1,300,.5,0)})
 tw.Completed:Connect(function() if not shown then card.Visible=false end end)
 tw:Play()
end
signal.OnClientEvent:Connect(function(s)
 if type(s)~="table" or not s.phase then return end
 if (s.phase=="OBJECT_REVEAL" or s.phase=="COUNTDOWN") and s.object and not player:GetAttribute("MenuOpen") then show(s.object) else hide() end
end)
