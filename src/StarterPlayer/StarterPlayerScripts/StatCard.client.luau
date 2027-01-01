-- Compact reveal. Same relative stats, driven by the same server snapshot as the countdown tick.
local player=game.Players.LocalPlayer
local F=game.ReplicatedStorage:WaitForChild("FirstDrop")
local S,U=require(F.Style),require(F.UIKit)
local objects=require(F.Objects)
local impact=require(F.Impact)
local I,T,Z=S.icon,S.time,S.size
local gui=Instance.new("ScreenGui")
gui.Name="StatCard"
gui.ResetOnSpawn=false
gui.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.DisplayOrder=8
gui.Enabled=false
gui.Parent=player:WaitForChild("PlayerGui")

local bar=U.new("Frame",gui,"Stats")
bar.AnchorPoint=Vector2.new(.5,1)
bar.Position=UDim2.new(.5,0,1,-8)
local rowScale=Instance.new("UIScale",bar)
local bars={}
for i,key in {"mass","strength","area","bounce"} do
 local lo,hi=math.huge,-math.huge
 for _,o in objects do lo=math.min(lo,o[key]) hi=math.max(hi,o[key]) end
 local plate,fill=U.bar(bar,({"WEIGHT","POWER","SIZE","BOUNCE"})[i])
 plate.Size=UDim2.new(.25,1,1,0)
 plate.Position=UDim2.fromScale((i-1)*.25,0)
 bars[i]=function(o)
  fill(if hi==lo then 3 else 1+math.round(4*(o[key]-lo)/(hi-lo)))
 end
end
local band=U.plate(gui,"Band",S.hot,5)
band.AnchorPoint=Vector2.new(.5,0)
local face=band.Face
local title=U.text(face,"Object","",.58,.47,.62,1,Z.ready,S.white,true)
local pic=U.icon(face,I.firstObject,.23,.5,1)
local stripes={}
for i,x in {.1,.9} do
 local rail=U.new("ImageLabel",face,"Warning")
 rail.AnchorPoint=Vector2.one*.5
 rail.Image=S.mask
 rail.ImageColor3=S.yellow
 local mark=U.icon(rail,I.stripes,.5,.5,1)
 mark.ImageColor3=S.black
 mark.Size=UDim2.fromScale(.81,.94)
 mark.Rotation=7
 stripes[i]=rail
end
local count=U.text(gui,"Countdown","",.5,0,1,1,Z.count,S.yellow,true)
count.UIStroke.Thickness=4
local state,shown,large,last
local function layout(animate)
 local w,h=gui.AbsoluteSize.X,gui.AbsoluteSize.Y
 local top=game.GuiService:GetGuiInset().Y
 local k=math.clamp(math.min(w/760,(h+top)/390),1,1.6)
 rowScale.Scale=k
 bar.Size=UDim2.fromOffset(math.min((w-206)/k,430),Z.stats)
 local H=math.min((h+top)*.22,(if large then Z.band else Z.settled)*k)
 local W=math.min(w*(if large then .68 else .43),(if large then 490 else 306)*k,math.max(270,w-2*game.GuiService.TopbarInset.Min.X-10))
 local size=UDim2.fromOffset(W,H)
 local pos=UDim2.new(.5,0,0,6-top)
 local function measure(px)
  return game.TextService:GetTextSize(title.Text,px,Enum.Font.Bangers,Vector2.new(2000,200)).X
 end
 local font=math.max(Z.compact,math.floor(math.min(H*.86,W*.455*100/measure(100))))
 local iconX=.5-(measure(font)+W*.18)/(2*W)+.08
 title.Position=UDim2.fromScale(.59,.47)
 if animate and not impact.reduced then
  if large then
   band.Position=pos-UDim2.fromOffset(0,H)
   band.Size=size
  end
  U.tween(band,if large then T.punch else T.arrive,{Position=pos,Size=size},if large then Enum.EasingStyle.Quart else Enum.EasingStyle.Quad)
  if large then
   title.TextSize=font
  else
   U.tween(title,T.punch,{TextSize=font})
  end
 else
  band.Position=pos
  band.Size=size
  title.TextSize=font
 end
 pic.Size=UDim2.fromScale(.18,1.04)
 pic.ScaleType=Enum.ScaleType.Fit
 pic.Position=UDim2.fromScale(iconX,.5)
 for i,mark in stripes do
  mark.Size=UDim2.fromScale(.128,.72)
  mark.Position=UDim2.fromScale(if i==1 then .108 else .892,.5)
 end
 count.TextSize=math.floor(math.min(Z.count*k,(h+top)*.19))
 count.Size=UDim2.fromOffset(72*k,76*k)
 count.Position=UDim2.new(.5,W*.5+47*k,0,42*k-top)
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() if shown then layout(false) end end)
local function update()
 local s=state
 local active=s and (s.phase=="OBJECT_REVEAL" or s.phase=="COUNTDOWN") and s.object and not player:GetAttribute("MenuOpen")
 if not active then
  if shown then
   shown=nil
   if impact.reduced then gui.Enabled=false return end
   U.tween(band,T.leave,{Position=band.Position-UDim2.fromOffset(0,140)})
   U.tween(bar,T.leave,{Position=UDim2.fromScale(.5,1.3)})
   count.Visible=false
   task.delay(T.leave,function() if not shown then gui.Enabled=false end end)
  end
  return
 end
 if shown==s.round then return end
 shown=s.round
 last=nil
 gui.Enabled=true
 count.Visible=false
 local o=objects[s.object]
 title.Text=o.name
 pic.ImageRectOffset=Vector2.new((s.object+5)%4*256+8,(s.object+5)//4*256+8)
 bar.Position=UDim2.new(.5,0,1,-8)
 for i,fill in bars do fill(o) end
 large=not impact.reduced and s.phase=="OBJECT_REVEAL" and workspace:GetServerTimeNow()-s.start<T.hold
 layout(not impact.reduced)
 if impact.reduced then U.enter(face) end
 U.enter(bar)
end
F.Signal.OnClientEvent:Connect(function(s) state=s update() end)
player:GetAttributeChangedSignal("MenuOpen"):Connect(update)
game.RunService.RenderStepped:Connect(function()
 if not shown then return end
 local now=workspace:GetServerTimeNow()
 if large and (state.phase=="COUNTDOWN" or now-state.start>=T.hold) then large=false layout(not impact.reduced) end
 if state.phase=="COUNTDOWN" then
  local n=math.clamp(math.ceil(state.deadline-now),1,3)
  if last~=n then
   count.Text=tostring(n)
   count.Visible=true
   U.pop(count,1.12)
   last=n
  end
 end
end)
