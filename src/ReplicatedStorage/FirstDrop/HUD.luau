local F=script.Parent
local M=require(F.Materials)
local impact=require(F.Impact)
local sounds=require(F.UISounds)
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
local navy,gold,cream=style.ink,style.signal,style.paper
local color=Color3.fromHex
local Tween=game:GetService("TweenService")
local function pop(b,scale)
 if impact.reduced then return end
 local u=b:FindFirstChildOfClass("UIScale") or Instance.new("UIScale",b)
 if b:IsA("TextButton") then
  local side=math.min(b.AbsoluteSize.X,b.AbsoluteSize.Y)
  scale=math.clamp(scale,math.min(1,44*u.Scale/math.max(side,1)),1)
 end
 u.Scale=scale
 Tween:Create(u,TweenInfo.new(.24,Enum.EasingStyle.Back),{Scale=1}):Play()
end
local function edge(b,c)
 local stroke=Instance.new("UIStroke",b)
 stroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
 stroke.Color=color(c)
 stroke.Thickness=3
 return stroke
end
local function at(b,x,y,w,h)
 b.Position=UDim2.fromOffset(x,y)
 b.Size=UDim2.fromOffset(w,h)
 return b
end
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
 if action then
  local scale=Instance.new("UIScale",p)
  local pressed
  local function release()
   if pressed then pop(p,pressed) pressed=nil end
  end
  p.MouseButton1Down:Connect(function()
   if impact.reduced then return end
   local side=math.min(p.AbsoluteSize.X,p.AbsoluteSize.Y)
   pressed=math.clamp(44*scale.Scale/math.max(side,1),.86,1)
   Tween:Create(scale,TweenInfo.new(.03),{Scale=pressed}):Play()
  end)
  p.MouseLeave:Connect(release)
  p.MouseButton1Up:Connect(release)
  p.Activated:Connect(function()
   release()
   sounds.click()
   action()
  end)
 end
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
local head=bar("Header",680,110,true)
local title=tile(head,"Timer",navy,cream,52)
edge(title,cream)
local clock=Instance.new("Frame",title)
clock.Name="Clock"
clock.BackgroundColor3=color(gold)
clock.BorderSizePixel=0
clock.AnchorPoint=Vector2.new(1,.5)
clock.Position=UDim2.new(0,-3,.5,0)
Instance.new("UICorner",clock).CornerRadius=UDim.new(.5,0)
for _,hand in {UDim2.fromScale(.12,.36),UDim2.fromScale(.29,.12)} do
 local bar=Instance.new("Frame",clock)
 bar.BorderSizePixel=0
 bar.BackgroundColor3=color(navy)
 bar.Size=hand
 bar.Position=UDim2.fromScale(.44,.56-hand.Y.Scale)
end
local sub=tile(head,"Info",gold,navy,19)
local cash=tile(head,"Credits",gold,navy,32)
edge(cash,navy)
local mode=tile(cash,"Mode",gold,navy,13)
mode.BackgroundTransparency=1
mode.Position=UDim2.new(0,0,1,0)
mode.Size=UDim2.new(1,0,0,14)
mode.UIPadding:Destroy()
cash.UIPadding.PaddingBottom=UDim.new(0,14)
local function reject(b)
 if cash.BackgroundColor3~=color(gold) then return end
 cash.BackgroundColor3=color(style.danger)
 task.delay(.26,function() cash.BackgroundColor3=color(gold) end)
 if impact.reduced then return end
 b.Rotation=-5
 Tween:Create(b,TweenInfo.new(.055,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,1,true),{Rotation=5}):Play()
 task.delay(.23,function() b.Rotation=0 end)
end
local info=tile(head,"Stats",navy,cream,18)
local build=bar("Build",740,178,false)
local nav=bar("Watch",338,44,false)
local watching=tile(nav,"Target",navy,cream,16)
local summary=tile(nav,"Summary",navy,cream,17)
summary.TextScaled=false
summary.TextSize=16
summary.TextWrapped=false
local function compact(n)
 return if n>=1000000 then math.floor(n/1000000).."M" elseif n>=10000 then math.floor(n/1000).."k" else tostring(n)
end
local collection=require(F.Collection)(gui,tile,style)
local scores=require(F.Standings)(gui,tile,style)
local icons={117974697444581,118037544353299,94257214044435,99050481353721,132085198838334,95847248369246}
local money=Instance.new("NumberValue")
local function price()
 cash.Text="¢ "..math.round(money.Value)
end
money.Changed:Connect(price)
local amount,animation,second,round
local buttons={}
return function(send,move)
 for i,key in M.Order do
  local m=M[key]
  local b
  b=tile(build,key,m.color,navy,18,function()
   if amount<m.cost then reject(b) return end
   if not buttons[i].full then send(key) end
  end)
  b.Text=""
  b.UIPadding:Destroy()
  local icon=Instance.new("ImageLabel",b)
  icon.BackgroundTransparency=1
  icon.Image="rbxassetid://"..icons[i]
  icon.ScaleType=Enum.ScaleType.Fit
  icon.Size=UDim2.fromScale(1,.57)
  local caption=tile(b,key,navy,cream,17)
  caption.Position=UDim2.fromScale(0,.55)
  caption.Size=UDim2.fromScale(1,.45)
  caption.UIPadding:Destroy()
  caption.Text=""
  local name=tile(caption,key,navy,cream,16)
  local cost=tile(caption,"Price",navy,cream,17)
  for j,label in {name,cost} do
   label.BackgroundTransparency=1
   label.UIPadding:Destroy()
   label.Position=UDim2.fromScale(.025,(j-1)*.5)
   label.Size=UDim2.fromScale(.95,.5)
  end
  buttons[i]={b=b,pic=icon,text=caption,name=name,cost=cost,line=edge(b,navy)}
 end
 for i,key in {"Undo","Reset","Ready"} do
  local b=tile(build,key,if i==3 then gold else navy,if i==3 then navy else cream,if i==3 then 34 else 19,function() send(key) end)
  b.UICorner.CornerRadius=UDim.new(0,16)
  b.Text=if i==3 then "READY!" else string.upper(key)
  edge(b,if i==3 then navy else cream)
 end
 for i,label in {"‹ PREV","ARENA","NEXT ›"} do
  local b=tile(nav,label,if i==2 then gold else navy,if i==2 then navy else cream,17,function() move(i-2) end)
  b.Position=UDim2.fromScale((i-1)/3,0)
  b.Size=UDim2.new(1/3,-5,0,49)
 end
 build.Visible=false
 local function draw(s,target)
  local w,h=gui.AbsoluteSize.X,gui.AbsoluteSize.Y
  if w<1 or h<1 then return end
  local narrow,short=w<640,h<510

  local phase=s.phase
  local fall=phase=="DROP" or phase=="RESOLUTION"
  local reveal=phase=="OBJECT_REVEAL" or phase=="COUNTDOWN"
  local mine,watch
  for _,r in s.rows do
   if r.id==user.UserId then mine=r end
   if r.id==target then watch=r end
  end
  local building=phase=="BUILDING" and mine~=nil and not mine.ready and not gui.Collection.Visible
  local entering=building and not build.Visible
  build.Visible=building
  collection(s,short)
  head.Visible=not fall and not gui.Collection.Visible
  nav.Visible=not building and #s.rows>0 and not gui.Collection.Visible
  nav.Size=UDim2.fromOffset(if narrow or short then 232 else 320,49)
  nav.Position=UDim2.new(if short then .26 else .5,0,1,-8)
  nav.ARENA.Text=if not watch and mine then "MY BAY" else "ARENA"
  summary.Visible=false
  watching.TextScaled=true
  watching.TextWrapped=true
  watching.Visible=not fall and not reveal
  watching.Size=UDim2.new(1,-5,0,24)
  watching.Position=UDim2.fromOffset(0,-28)
  watching.Text=if not watch then "Arena overview" elseif watch==mine then "Your tower" else "Watching "..watch.name
  scores(s,short,reveal)
  if fall then return end
  local secs=math.max(0,math.ceil(s.deadline-workspace:GetServerTimeNow()))
  local cx=math.min(w-12,680)/2
  title.TextColor3=color(cream)
  title.BackgroundColor3=color(navy)
  cash.Visible=building
  info.Visible=building
  sub.Visible=not building
  local tw=if narrow then math.clamp(w-284,74,112) elseif short then 116 else 152
  local th=if short then 48 else 58
  clock.Visible=building
  local dial=math.floor(tw*.24)
  clock.Size=UDim2.fromOffset(dial,dial)
  title.UIPadding.PaddingLeft=UDim.new(0,if building then dial+9 else 4)
  at(title,cx-tw/2,6,tw,th)
  if building then
   local stack,rules=mine.stack,s.rules
   mode.Text=rules.name
   local left=rules.budget-tower.cost(stack)
   title.Text=tostring(secs)
   title.TextColor3=color(if secs<=3 then gold else cream)
   if secs<=3 and second~=secs then pop(title,1.09) end
   second=secs
   if narrow then
    at(cash,cx-48,73,96,42)
    at(info,cx+w/2-109,72,99,42)
   else
    at(cash,cx+tw/2+10,10,if short then 101 else 132,th-8)
    at(info,cx-tw/2-116,10,106,th-8)
   end
   info.Text="★ LV "..(if s.profile then s.profile.level else 1).."\n▤ "..#stack.."/"..rules.limit.." "..(if #stack==rules.limit then "FULL" else "floors")
   if left~=amount or round~=s.round then
    if animation then animation:Cancel() end
    if round~=s.round or impact.reduced then money.Value=left price()
    else
     animation=Tween:Create(money,TweenInfo.new(.18),{Value=left})
     animation:Play()
    end
    amount,round=left,s.round
   end
   local bh=if short then 68 elseif narrow then 88 else 110
   local bw=math.min(w-12,if short then math.max(318,w-318) else 740)
   build.Size=UDim2.fromOffset(bw,bh+60)

   for i,item in buttons do
    local key=M.Order[i]
    local m=M[key]
    local full=#stack>=rules.limit
    local locked=left<m.cost or full
    local selected=stack[#stack]==key
    local b=item.b
    at(b,(i-1)*bw/6+4,0,bw/6-8,bh)
    item.full=full
    b.BackgroundColor3=color(if locked then "B7BEC5" else m.color)
    item.pic.ImageTransparency=if locked then .65 else 0
    item.cost.Text="¢ "..m.cost
    item.text.BackgroundColor3=color(if selected then gold else navy)
    item.name.TextColor3=color(if selected then navy else cream)
    item.cost.TextColor3=color(if selected or locked then navy else gold)
    if locked then item.text.BackgroundColor3=color("B7BEC5") item.name.TextColor3=color(navy) end
    item.line.Color=color(if selected then gold else navy)
    item.line.Thickness=if selected then 4 else 2
   end
   at(build.Undo,5,bh+9,bw*.23-10,49)
   at(build.Reset,bw*.23+5,bh+9,bw*.23-10,49)
   at(build.Ready,bw*.46+5,bh+9,bw*.54-10,49)
   if entering then pop(build.Ready,.76) end
   return
  end
  sub.BackgroundColor3=color(gold)
  sub.TextColor3=color(navy)
  local wide=math.min(w-318,if short then 254 else 420)
  if narrow then wide=w-26 end
  if reveal and short then wide=math.min(wide,w-2*math.clamp(w*.36+18,173,270)) end
  at(title,cx-wide/2,if narrow then 74 else 4,wide,if short then 38 else 46)
  at(sub,cx-wide/2,if narrow then 124 elseif short then 46 else 54,wide,28)
  if phase=="BUILDING" then
   title.Text=(if mine then "READY" else "NEXT ROUND").."  •  "..secs.."s"
   sub.Text=s.rules.name
  elseif reveal then
   title.Text=if phase=="COUNTDOWN" then "DROP IN  "..math.max(1,secs) else objects[s.object].name
   sub.Visible=false
  elseif phase=="RESULTS" then
   title.Text,sub.Text=impact.result(s,mine,secs)
   local p=s.profile
   if p then
    local reward=if p.lastRound==s.round then p.lastResult else nil
    local status=if reward and reward.levelUp then "LEVEL UP! " else "LV "
    if narrow then
     local width=w-24
     at(summary,(232-width)/2,-58,width,26)
     at(watching,(232-width)/2,-30,width,26)
     summary.Visible=true
     summary.Text=(if reward and reward.levelUp then "LV UP " else "LV ")..compact(p.level).." • "..compact(p.into).."/"..compact(p.needed).." XP"..(if reward then "   +"..compact(p.lastXP).." XP" else "")
     watching.TextScaled=false
     watching.TextSize=16
     watching.TextWrapped=false
     watching.Text=(if reward and reward.record then "New best " else "Best ")..compact(p.best).."  Wins "..compact(p.wins).."  Streak "..compact(p.streak)
    else
     watching.Text=status..p.level.." • "..p.into.."/"..p.needed.." XP  •  "..(if reward and reward.record then "NEW BEST " else "Best ")..p.best.."  Wins "..p.wins.."  Streak "..p.streak
     if reward then
      watching.Size=UDim2.new(1,-6,0,46)
      watching.Position=UDim2.new(0,3,0,-50)
      watching.Text="Played +"..reward.participation.." • Floors +"..reward.survival..(if reward.victory>0 then " • Win +"..reward.victory else "").." = "..p.lastXP.." XP\n"..watching.Text
     end
    end
   end
   if s.winners~="" then
    title.Text=(if s.winners:find(" + ",1,true) then "TIE" else "WIN").."  •  "..title.Text
    title.BackgroundColor3=color(gold)
    title.TextColor3=color(navy)
    sub.BackgroundColor3=color(navy)
    sub.TextColor3=color(cream)
    if mine and mine.rank==1 and mine.hit.alive>0 then sub.TextColor3=color(gold) end
   end
  else title.Text="FIRST DROP" sub.Text="Preparing bays…" end
 end
 return draw,gui
end
