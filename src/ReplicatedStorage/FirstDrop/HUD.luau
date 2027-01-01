local F=script.Parent
local M=require(F.Materials)
local impact=require(F.Impact)
local sounds=require(F.UISounds)
local U=require(F.UIKit)
local tower=require(F.Tower)
local user=game.Players.LocalPlayer
local gui=Instance.new("ScreenGui")
gui.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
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
local sub=tile(head,"Info",gold,navy,19)
local build=bar("Build",style.size.deck*1.6,style.size.card*1.6,false)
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
local S=style
local I,Z,T=S.icon,S.size,S.time
local offset,scale=UDim2.fromOffset,UDim2.fromScale
local function group(name,parent)
 local shell=U.new("Frame",parent,name)
 shell.AnchorPoint=Vector2.new(.5,0)
 shell.Visible=false
 return shell,Instance.new("UIScale",shell)
end
local strip,zoom=group("Strip",gui)
strip.Size=offset(334,Z.dial)
local floors=at(U.plate(strip,"Floors",S.dark,4),0,0,135,Z.strip)
local cash=at(U.plate(strip,"Credits",S.dark,4),199,0,135,Z.strip)
for _,p in {floors,cash} do
 local band=U.new("Frame",p.Face,"Keyline")
 band.BackgroundColor3=S.yellow
 band.BackgroundTransparency=0
 band.Size=UDim2.new(1,-11,0,3)
 band.Position=UDim2.new(0,1,1,-3)
end
U.icon(floors.Face,I.floors,.24,.5,25)
local count=U.number(floors.Face,"Count",.58,Z.number,S.white)
U.icon(cash.Face,I.coin,.36,.5,28)
local credits=U.number(cash.Face,"Amount",.68,Z.number,S.yellow)
local dial=at(U.plate(strip,"Dial",S.hot,5),116,0,102,Z.dial)
local timer=U.number(dial.Face,"Time",.5,Z.time,S.white)
Instance.new("UIStroke",timer).Color=S.black
local warning={}
for _,x in {.185,.815} do
 local mark=U.icon(dial.Face,I.stripes,x,.51,20,37)
 mark.Rotation=10
 mark.ImageColor3=S.black
 table.insert(warning,mark)
end
local mode=at(U.plate(strip,"Mode",S.dark,2),8,Z.strip+3,104,20)
local rules=U.text(mode.Face,"Round","",.5,.48,1,1,Z.small,S.yellow)
local money=Instance.new("NumberValue")
money.Changed:Connect(function(v) credits.Text=tostring(math.round(v)) end)
local amount,animation,second,round,length,ack
local deck,deckZoom=group("Deck",build)
deck.Visible=true
deck.Position=scale(.5,0)
local confirm,confirmScale=group("Confirmed",gui)
local badge=U.plate(confirm,"Ready",S.confirmed,5)
U.icon(badge.Face,I.tick,.21,.5,28)
local done=U.text(badge.Face,"State","READY!",.6,.47,.8,1,Z.ready,S.white,true)

-- Keep the existing MENU shortcut and its handlers. Only dress the in-game button.
local function dressMenu(o)
 if not o:IsA("TextButton") or o.Text~="☰ MENU" or o:FindFirstChild("Shortcut") then return end
 local w=o.Parent
 if not (w:FindFirstChild("Base") and w:FindFirstChild("Shadow") and o:FindFirstChild("Sheen")
  and o:FindFirstChild("UIStroke") and o:FindFirstChild("UIPadding")) then return end
 w.Size=offset(80,50)
 w.Position=offset(5,4)
 w.Base.Visible=false
 w.Shadow.Visible=false
 o.BackgroundTransparency=1
 o.TextTransparency=1
 o.Sheen.Visible=false
 o.UIStroke.Enabled=false
 o.UIPadding.PaddingTop=UDim.new()
 o.UIPadding.PaddingBottom=UDim.new()
 o.UIPadding.PaddingLeft=UDim.new()
 o.UIPadding.PaddingRight=UDim.new()
 local plate=U.plate(o,"Shortcut",S.dark,4)
 plate.ZIndex=3
 U.text(plate.Face,"Title","MENU",.5,.5,1,1,Z.label)
end
task.defer(function()
 local menu=user.PlayerGui:WaitForChild("MainMenu")
 menu.DescendantAdded:Connect(function(o) if o:IsA("TextButton") then task.defer(dressMenu,o) end end)
 for _,o in menu:GetDescendants() do dressMenu(o) end
end)
local function deny(item)
 U.cue("deny")
 if impact.reduced then
  U.tween(item.price,T.fade,{TextColor3=S.red})
  task.delay(T.warn,function() if item.locked then U.tween(item.price,T.fade,{TextColor3=S.white}) end end)
  return
 end
 U.pop(credits,1.24)
 local price=item.price
 price.TextColor3=S.red
 U.pop(price,1.35)
 task.delay(T.warn,function() if item.locked then price.TextColor3=S.white end end)
 local cap=item.hit.Cap
 cap.Rotation=-5
 Tween:Create(cap,TweenInfo.new(T.shake,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,1,true),{Rotation=5}):Play()
 task.delay(T.warn,function() cap.Rotation=0 end)
end

return function(send,move)
 local buttons={}
 local function place(key)
  local item=buttons[key]
  if item.locked then deny(item) return end
  send(key)
  if not impact.reduced then
   item.pic.Rotation=-16
   U.tween(item.pic,T.back,{Rotation=0},Enum.EasingStyle.Back)
   U.pop(item.pic,1.18)
   U.pop(item.hit.Cap,1.075)
  end
 end
 for i,key in M.Order do
  local paint,hit,pic,price=U.card(deck,key,i,M[key],function() place(key) end)
  buttons[key]={hit=hit,paint=paint,pic=pic,price=price}
 end
 for i,key in {"Undo","Reset","Ready"} do
  local b,face=U.button(deck,key,function() send(key) end,i==3)
  buttons[key]={hit=b}
  if i==3 then
   local label=U.text(face,"Label","READY!",.5,.47,1,1,Z.ready,S.white,true)
   label.UIStroke.Thickness=2.5
  else
   U.icon(face,if i==1 then I.undo else I.bin,.5,.5,31)
  end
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
  local entering=building and (not build.Visible or round~=s.round)
  local ready=phase=="BUILDING" and mine and mine.ready
  local immediate=phase=="OBJECT_REVEAL" and mine and mine.ready and workspace:GetServerTimeNow()-s.start<T.confirmed
  if (ready or immediate) and ack~=s.round then
   ack=s.round
   U.cue("ready")
   U.burst(badge.Face)
   U.pop(done,1.24)
  end
  confirm.Visible=ready==true or immediate==true
  if build.Visible and not building and not impact.reduced then
   -- Exit separately from the controls, which relinquish focus immediately.
   local ghost=build:Clone()
   ghost.Name="Leaving"
   ghost.Interactable=false
   ghost.Parent=gui
   U.tween(ghost,T.leave,{Position=ghost.Position+offset(22,180)})
   game.Debris:AddItem(ghost,T.leave)
  end
  build.Visible=building
  local factor=math.clamp(math.min(w/760,(h+game.GuiService:GetGuiInset().Y)/390),1,1.6)
  confirmScale.Scale=if immediate then 1 else factor
  if immediate then
   confirm.Size=offset(104,40)
   confirm.Position=UDim2.new(0,56,1,-52)
   done.TextSize=Z.compact
   done.Text="READY!"
  elseif ready then
   confirm.Size=offset(200,46)
   confirm.Position=UDim2.new(.5,0,0,2)
   done.TextSize=Z.ready
   done.Text="READY!  "..math.max(0,math.ceil(s.deadline-workspace:GetServerTimeNow()))
  end
  strip.Visible=building
  collection(s,short)
  head.Visible=not fall and not reveal and not building and not ready and not gui.Collection.Visible
  nav.Visible=not building and not reveal and #s.rows>0 and not gui.Collection.Visible
  nav.Size=UDim2.fromOffset(if narrow or short then 232 else 320,49)
  nav.Position=UDim2.new(.5,0,1,-8)
  nav.ARENA.Text=if not watch and mine then "MY BAY" else "ARENA"
  summary.Visible=false
  watching.TextScaled=true
  watching.TextWrapped=true
  watching.Visible=not fall and not reveal
  watching.Size=UDim2.new(1,-5,0,24)
  watching.Position=UDim2.fromOffset(0,-28)
  watching.Text=if not watch then "Arena overview" elseif watch==mine then "Your tower" else "Watching "..watch.name
  scores(s,short,reveal)
  if fall or reveal or ready then return end
  local secs=math.max(0,math.ceil(s.deadline-workspace:GetServerTimeNow()))
  if building then
   local stack=mine.stack
   local left=s.rules.budget-tower.cost(stack)
   zoom.Scale=math.min(factor,math.max(.9,(w-2*game.GuiService.TopbarInset.Min.X-8)/334))
   strip.Position=UDim2.new(.5,0,0,3-game.GuiService:GetGuiInset().Y)
   rules.Text=s.rules.name
   count.Text=#stack.." / "..s.rules.limit
   timer.Text=tostring(secs)
   for _,mark in warning do mark.Visible=secs<=3 end
   if secs<=3 and secs~=second then U.pop(timer,1.19) end
   second=secs
   if entering then
    if gui.Enabled then U.cue("arrive") end
    for j,o in {floors,dial,cash,mode} do U.enter(o,(j-1)*T.stagger) end
   end
   if left~=amount or round~=s.round or entering or length~=#stack then
    length=#stack
    if animation then animation:Cancel() end
    if entering or impact.reduced then money.Value=left
    else
     U.pop(credits,1.18)
     animation=U.tween(money,T.count,{Value=left})
    end
    for _,key in M.Order do
     local item=buttons[key]
     item.locked=left<M[key].cost or #stack>=s.rules.limit
     item.paint(stack[#stack]==key,item.locked)
    end
    amount,round=left,s.round
   end
   deckZoom.Scale=factor
   local bw=math.min(w/factor-18,Z.deck)
   build.Size=offset(bw*factor,Z.card*factor)
   deck.Size=offset(bw,Z.card)
   local tools=math.max(48,bw*.073)
   local main=math.max(104,bw*.155)
   local width=(bw-tools*2-main)/6
   local x=0
   for j,key in {"Undo","Reset",table.unpack(M.Order)} do
    local item=buttons[key]
    local unit=if j<=2 then tools else width
    local hit=at(item.hit,x,if j<=2 then Z.card-Z.tool else 0,unit-3,if j<=2 then Z.tool else Z.card)
    if entering then U.enter(hit.Cap.Face,j*T.stagger) end
    x+=unit
   end
   local r=at(buttons.Ready.hit,x,5,main-2,Z.card-5)
   if entering then U.enter(r.Cap.Face,9*T.stagger) end
   return
  end
  local cx=math.min(w-12,680)/2
  title.TextColor3=color(cream)
  title.BackgroundColor3=color(navy)
  sub.Visible=true
  sub.BackgroundColor3=color(gold)
  sub.TextColor3=color(navy)
  local wide=math.min(w-318,if short then 254 else 420)
  if narrow then wide=w-26 end
  at(title,cx-wide/2,if narrow then 74 else 4,wide,if short then 38 else 46)
  at(sub,cx-wide/2,if narrow then 124 elseif short then 46 else 54,wide,28)
  if phase=="BUILDING" then
   title.Text=(if mine then "READY" else "NEXT ROUND").."  •  "..secs.."s"
   sub.Text=s.rules.name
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
