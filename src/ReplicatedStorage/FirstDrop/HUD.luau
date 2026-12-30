local F=script.Parent
local M=require(F.Materials)
local impact=require(F.Impact)
local objects=require(F.Objects)
local tower=require(F.Tower)
local user=game.Players.LocalPlayer
local gui=Instance.new("ScreenGui")
gui.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets
gui.Name="FirstDrop"
gui.ResetOnSpawn=false
gui.DisplayOrder=5
gui.Parent=user:WaitForChild("PlayerGui")
local style=require(F.Style)
local navy,gold,cream,blue,red=style.ink,style.signal,style.paper,style.action,style.danger
local color=Color3.fromHex
local function tile(parent,name,bg,fg,cap,action)
 local p=Instance.new(if action then "TextButton" else "TextLabel")
 p.Name=name
 p.Text=name
 p.Font=style.font
 p.TextScaled=true
 p.TextWrapped=true
 p.BorderSizePixel=0
 p.BackgroundColor3=color(bg)
 p.TextColor3=color(fg)
 p.Parent=parent
 Instance.new("UICorner",p).CornerRadius=UDim.new(0,style.radius)
 Instance.new("UITextSizeConstraint",p).MaxTextSize=cap
 local pad=Instance.new("UIPadding",p)
 pad.PaddingLeft=UDim.new(0,4)
 pad.PaddingRight=UDim.new(0,4)
 if action then p.Activated:Connect(action) end
 return p
end
local function bar(name,width,height,top)
 local f=Instance.new("Frame",gui)
 f.Name=name
 f.BackgroundTransparency=1
 f.AnchorPoint=Vector2.new(.5,if top then 0 else 1)
 f.Position=UDim2.new(.5,0,if top then 0 else 1,if top then 4 else -6)
 f.Size=UDim2.new(1,-12,0,height)
 Instance.new("UISizeConstraint",f).MaxSize=Vector2.new(width,height)
 return f
end
local function place(p,x,y,w,h)
 p.Position=UDim2.new(x,3,0,y)
 p.Size=UDim2.new(w,-6,0,h)
 return p
end
local head=bar("Header",530,88,true)
local title=place(tile(head,"Timer",navy,cream,27),0,0,1,42)
local sub=place(tile(head,"Info",gold,navy,19),.025,44,.95,31)
local build=bar("Build",660,108,false)
local nav=bar("Watch",490,48,false)
local watching=place(tile(nav,"Target",navy,cream,16),.18,-29,.64,25)
local buttons={}
local volume,motion
local function settings()
 volume.Text="Sound "..math.round(impact.volume*100).."%"
 motion.Text=if impact.reduced then "Motion: low" else "Motion: full"
end
volume=tile(gui,"Volume",navy,cream,15,function() impact.volumeStep() settings() end)
motion=tile(gui,"Motion",navy,cream,15,function() user:SetAttribute("ReducedMotion",not impact.reduced) end)
local function syncSettings()
 impact.reduced=user:GetAttribute("ReducedMotion")==true
 settings()
end
user:GetAttributeChangedSignal("ReducedMotion"):Connect(syncSettings)
syncSettings()
for i,b in {volume,motion} do
 b.AnchorPoint=Vector2.new(1,0)
 b.Size=UDim2.fromOffset(98,44)
 b.Position=UDim2.new(1,-6,0,4+(i-1)*47)
end
local standings=require(F.Standings)(gui,tile,style)
local resultScale=Instance.new("UIScale",head)
local lastResult
local collection=require(F.Collection)(gui,tile,style)
return function(send,move)
 for i,key in M.Order do
  local m=M[key]
  local b=place(tile(build,key,m.color,navy,20,function() send(key) end),(i-1)/#M.Order,0,1/#M.Order,56)
  b.Text=key.."\n"..m.icon.."  "..m.cost
  local edge=Instance.new("UIStroke",b)
  edge.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
  edge.Color=color(navy)
  edge.Thickness=2
  buttons[key]=b
 end
 for i,key in {"Undo","Reset","Ready"} do
  place(tile(build,key,({blue,red,gold})[i],if i==3 then navy else cream,21,function() send(key) end),(i-1)/3,61,1/3,47)
 end
 for i,label in {"‹ PREV","ARENA","NEXT ›"} do
  place(tile(nav,label,if i==2 then blue else navy,cream,19,function() move(i-2) end),(i-1)/3,0,1/3,48)
 end
 return function(s,target)
  local compact=gui.AbsoluteSize.Y<510
  collection(s,compact)
  standings(s,compact)
  settings()
  local narrow=gui.AbsoluteSize.X<820 or compact
  head.AnchorPoint=Vector2.new(if narrow then 0 else .5,0)
  head.Position=if narrow then UDim2.fromOffset(134,4) else UDim2.new(.5,0,0,4)
  head.Size=UDim2.new(1,if narrow then (if compact then -242 else -140) else -10,0,88)
  for i,b in {volume,motion} do
   b.Position=if compact then UDim2.new(1,-6,0,4+(i-1)*47) else UDim2.new(1,-6-(i-1)*102,0,86)
  end
  local mine,watch
  for _,r in s.rows do
   if r.id==user.UserId then mine=r end
   if r.id==target then watch=r end
  end
  local phase=s.phase
  local secs=math.max(0,math.ceil(s.deadline-workspace:GetServerTimeNow()))
  local viewing=if watch then watch.name else "All bays"
  if utf8.len(viewing)>15 then viewing=viewing:sub(1,utf8.offset(viewing,15)-1).."…" end
  build.Visible=phase=="BUILDING" and mine~=nil and not mine.ready
  nav.Visible=not build.Visible and #s.rows>0
  watching.Size=UDim2.new(.88,-6,0,25)
  watching.Position=UDim2.new(.06,3,0,-29)
  watching.Visible=phase~="DROP" and phase~="RESOLUTION"
  watching.BackgroundColor3=color(navy)
  watching.Text=if watch==nil then "Arena overview" elseif watch==mine then "Your tower" else "Watching "..viewing
  nav.ARENA.Text=if not watch and mine then "MY TOWER" else "ARENA"
  title.BackgroundColor3=color(navy)
  title.TextColor3=color(cream)
  sub.BackgroundColor3=color(gold)
  sub.TextColor3=color(navy)
  sub.Visible=true
  if build.Visible then
   local cash=(s.rules and s.rules.budget or M.Budget)-tower.cost(mine.stack)
   title.Text=(if s.profile then "LV "..s.profile.level else "BUILD").."   /   "..secs.."s     •     "..cash.." CREDITS"
   local rules=s.rules
   local mode=if rules then rules.name else "STANDARD"
   local limit=if rules then rules.limit else 8
   sub.Text=mode.."   •   "..(if #mine.stack>=limit then #mine.stack.." / "..limit.." FULL" elseif cash<10 then #mine.stack.." FLOORS   •   OUT OF CREDITS" else "Tap to stack    •    "..#mine.stack.." / "..limit.." floors")
   for key,b in buttons do
    local locked=cash<M[key].cost or #mine.stack>=limit
    b.Text=key.."\n"..(if locked then "–" else M[key].icon).."  "..M[key].cost
    b.BackgroundColor3=color(if locked then "AEB8C0" else M[key].color)
    b.TextColor3=color(if key=="Brick" and not locked then "171627" else navy)
   end
  elseif phase=="BUILDING" then
   title.Text=(if mine then "READY" else "JOIN NEXT ROUND").."   •   "..secs.."s"..(if s.rules then "   •   "..s.rules.name else "")
   sub.Text=viewing
  elseif phase=="OBJECT_REVEAL" or phase=="COUNTDOWN" then
   local name=objects[s.object].name
   title.Text=if phase=="COUNTDOWN" then "DROP IN  "..math.max(1,secs) else name
   sub.Text=if phase=="COUNTDOWN" then name.."  •  ALL BAYS" else "Same drop for everyone"
   if phase=="COUNTDOWN" and secs==1 then title.TextColor3=color(gold) end
  elseif phase=="DROP" or phase=="RESOLUTION" then
   title.Text=(if phase=="DROP" then "IMPACT" else "SCORING").."   /   "..viewing
   sub.Visible=false
  elseif phase=="RESULTS" then
   title.Text,sub.Text=impact.result(s,mine,secs)
   if lastResult~=s.round then
    lastResult=s.round
    if not impact.reduced then
     resultScale.Scale=.87
     game.TweenService:Create(resultScale,TweenInfo.new(.32,Enum.EasingStyle.Quad),{Scale=1}):Play()
    end
   end
   local p=s.profile
   if p then
    local reward=if p.lastRound==s.round then p.lastResult else nil
    local status=if reward and reward.levelUp then "LEVEL UP! " else "LV "
    watching.Text=status..p.level.." • "..p.into.."/"..p.needed.." XP  •  "..(if reward and reward.record then "NEW BEST " else "Best ")..p.best.."  Wins "..p.wins.."  Streak "..p.streak
    if reward then
     watching.Size=UDim2.new(1,-6,0,46)
     watching.Position=UDim2.new(0,3,0,-50)
     watching.Text="Played +"..reward.participation.." • Floors +"..reward.survival..(if reward.victory>0 then " • Win +"..reward.victory else "").." = "..p.lastXP.." XP\n"..watching.Text
    end
   end
   watching.BackgroundColor3=color(if p and p.lastRound==s.round and p.lastResult and (p.lastResult.record or p.lastResult.levelUp) then blue else navy)
   if s.winners~="" then
    title.Text=(if s.winners:find(" + ",1,true) then "TIE" else "WIN").."  •  "..title.Text
    title.BackgroundColor3=color(gold)
    title.TextColor3=color(navy)
    sub.BackgroundColor3=color(navy)
    sub.TextColor3=color(cream)
    if mine and mine.rank==1 and mine.hit.alive>0 then sub.TextColor3=color(gold) end
   end
  else title.Text="FIRST DROP" sub.Text="Preparing bays…" end
  if compact then
   -- Keep the reward and next-round time on their respective lines.
   title.Text=title.Text:gsub(" +"," "):gsub("%+1 ★","+1★")
   sub.Text=sub.Text:gsub(" +"," ")
  end
 end
end
