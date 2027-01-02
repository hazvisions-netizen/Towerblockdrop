local F=script.Parent
local M=require(F.Materials)
local impact=require(F.Impact)
local U=require(F.UIKit)
local tower=require(F.Tower)
local cap=require(F.RoundRules).savingsCap
local user=game.Players.LocalPlayer
local gui=Instance.new("ScreenGui")
gui.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.Name="FirstDrop"
gui.ResetOnSpawn=false
gui.DisplayOrder=5
gui.Parent=user:WaitForChild("PlayerGui")
local style=require(F.Style)
local Tween=game:GetService("TweenService")
local function at(b,x,y,w,h)
 b.Position=UDim2.fromOffset(x,y)
 b.Size=UDim2.fromOffset(w,h)
 return b
end
local function bar(name,width,height)
 local f=Instance.new("Frame",gui)
 f.Name=name
 f.BackgroundTransparency=1
 f.AnchorPoint=Vector2.new(.5,1)
 f.Position=UDim2.new(.5,0,1,-6)
 f.Size=UDim2.new(1,-12,0,height)
 Instance.new("UISizeConstraint",f).MaxSize=Vector2.new(width,height)
 return f
end
local build=bar("Build",style.size.deck*1.6,style.size.card*1.6)
local nav=bar("Watch",404,46)
local collection=require(F.Collection)(gui)
local scores=require(F.Standings)(gui)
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
U.tower(floors.Face,.224,.5,30)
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
local mode=at(U.plate(strip,"Mode",S.dark,2),8,Z.strip+3,109,20)
local rules=U.text(mode.Face,"Round","",.5,.48,1,1,Z.small,S.yellow)
local money=Instance.new("NumberValue")
money.Changed:Connect(function(v) credits.Text=tostring(math.round(v)) end)
local amount,animation,second,round,length,ack
local bank=at(U.plate(strip,"Savings",S.dark,2),211,Z.strip+3,145,26)
local saving=U.text(bank.Face,"Next","",.5,.45,1,1,21,S.yellow)
local collecting
local function balance(mine,left,entering,fresh)
 if animation then animation:Cancel() end
 if collecting then
  task.cancel(collecting)
  collecting=nil
  for _,icon in cash:GetChildren() do if icon:IsA("ImageLabel") and icon.Name=="Icon" then icon:Destroy() end end
 end
 local n=mine.nextSaved
 local threshold=tower.saveThreshold(mine)
 saving.Text=if mine.budget-left<threshold then "SPEND "..threshold.." TO SAVE"
  else "NEXT +"..n..(if n==cap then " MAX" else "")
 if fresh and mine.saved>0 and #mine.stack==0 then
  money.Value=mine.budget-mine.saved
  saving.Text="+ "..mine.saved.." SAVED"
  if not impact.reduced then
   for i=1,3 do
    local coin=U.icon(cash,I.coin,.19+.08*i,1.92+.24*i,22)
    U.tween(coin,.43+i*.09,{Position=scale(.36,.5),Rotation=180,Size=offset(15,15)})
    game.Debris:AddItem(coin,.43+i*.09)
   end
  end
  collecting=task.delay(.8,function()
   collecting=nil
   balance(mine,left,false,false)
  end)
 elseif entering or impact.reduced then money.Value=left
 else
  U.pop(credits,1.18)
  animation=U.tween(money,T.count,{Value=left})
 end
end
local deck,deckZoom=group("Deck",build)
deck.Visible=true
deck.Position=scale(.5,0)
local confirm,confirmScale=group("Confirmed",gui)
local badge=U.plate(confirm,"Ready",S.confirmed,5)
U.icon(badge.Face,I.tick,.21,.5,28)
local done=U.text(badge.Face,"State","READY!",.6,.47,.8,1,Z.ready,S.white,true)

local shortcut
task.defer(function()
 shortcut=user.PlayerGui:WaitForChild("MainMenu"):WaitForChild("Menu")
end)
local function deny(item)
 U.cue("deny")
 if impact.reduced then
  U.tween(item.price,T.fade,{TextColor3=S.red})
  task.delay(T.warn,function() if item.locked then U.tween(item.price,T.fade,{TextColor3=S.grey}) end end)
  return
 end
 U.pop(credits,1.24)
 local price=item.price
 price.TextColor3=S.red
 U.pop(price,1.35)
 task.delay(T.warn,function() if item.locked then price.TextColor3=S.grey end end)
 local cap=item.hit.Cap
 cap.Rotation=-5
 Tween:Create(cap,TweenInfo.new(T.shake,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,1,true),{Rotation=5}):Play()
 task.delay(T.warn,function() cap.Rotation=0 end)
end

return function(send,move)
 local buttons={}
 -- Ordered requests can reach the server before the refund snapshot. Never render this input buffer.
 local confirmed,refund,ruleset,untilTime,refundAt
 local function sendEdit(key)
  -- Reset and the following tap can otherwise hit the server's 45 ms input limit together.
  local waitFor=(refundAt or 0)-os.clock()
  if waitFor>0 then
   local id=round
   task.delay(waitFor,function() if id==round and build.Visible then send(key) end end)
  else send(key) end
 end
 local function edit(key)
  if key~="Ready" and confirmed then
   if not refund or os.clock()>untilTime then refund=table.clone(confirmed) end
   tower.edit(refund,key,ruleset)
   untilTime=os.clock()+1
  end
  send(key)
  if key~="Ready" then refundAt=os.clock()+.065 end
 end
 local function place(key)
  local item=buttons[key]
  if item.locked and not (refund and os.clock()<=untilTime and tower.edit(refund,key,ruleset)) then deny(item) return end
  if not item.locked and refund and os.clock()<=untilTime then tower.edit(refund,key,ruleset) end
  sendEdit(key)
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
  local b,face=U.button(deck,key,function() edit(key) end,i==3)
  buttons[key]={hit=b}
  if i==3 then
   local label=U.text(face,"Label","READY!",.5,.47,1,1,Z.ready,S.white,true)
   label.UIStroke.Thickness=2.5
  else
   U.icon(face,if i==1 then I.undo else I.bin,.5,.5,31)
  end
 end
 local names={"PREV","ARENA","NEXT"}
 local centre
 for i,label in names do
  local b,face=U.button(nav,label,function() move(i-2) end)
  b.Position=scale((i-1)*.25+(if i==3 then .25 else 0),0)
  b.Size=scale(if i==2 then .5 else .25,1)
  if i==2 then
   U.text(face,"Action",label,.5,.26,1,.5,15,S.yellow)
   centre=U.caption(face,"Target","",.5,.72,.85,.5,16)
  else
   U.text(face,"Title",label,.5,.48,1,1,Z.label)
  end
 end
 local opening=U.plate(gui,"Opening",S.dark,4)
 opening.AnchorPoint=Vector2.new(.5,0)
 at(opening,0,2,208,45)
 opening.Position=UDim2.new(.5,0,0,2)
 local nextUp=U.text(opening.Face,"Title","GET READY",.5,.47,1,1,30,S.yellow,true)
 build.Visible=false
 local function draw(s,target)
  local w,h=gui.AbsoluteSize.X,gui.AbsoluteSize.Y
  if w<1 or h<1 then return end

  local phase=s.phase
  if shortcut and gui.Enabled and not user:GetAttribute("MenuOpen") then shortcut.Visible=phase=="BUILDING" and not gui.Collection.Visible end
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
   done.Text="REVEAL  "..math.max(0,math.ceil(s.deadline-workspace:GetServerTimeNow()))
  end
  strip.Visible=building
  local secs=math.max(0,math.ceil((s.deadline or 0)-workspace:GetServerTimeNow()))
  collection(s,mine)
  local waiting=phase=="BUILDING" and not mine
  opening.Visible=waiting or phase=="WAITING" or phase=="RESET"
  nextUp.Text=(if waiting then "REVEAL" else "GET READY")..(if secs>0 then "   "..secs else "")
  nav.Visible=(waiting or ready==true) and #s.rows>0
  nav.Size=offset(math.min(w-220,388),46)
  nav.Position=UDim2.new(.5,0,1,-8)
  centre.Text=if not watch then "Arena overview" elseif watch==mine then "Your tower" else watch.name
  nav.ARENA.Cap.Face.Action.Text=if not watch and mine then "MY BAY" else "ARENA"
  scores(s,mine,secs)
  if gui.Collection.Visible then return end
  if building then
   local stack=mine.stack
   if entering or (confirmed and #stack<#confirmed) then refund=nil end
   confirmed,ruleset=stack,mine
   local left=mine.budget-tower.cost(stack)
   zoom.Scale=math.min(factor,math.max(.9,(w-2*game.GuiService.TopbarInset.Min.X-8)/334))
   strip.Position=UDim2.new(.5,0,0,3-game.GuiService:GetGuiInset().Y)
   mode.Visible=s.rules.id~="standard"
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
    balance(mine,left,entering,round~=s.round)
    for _,key in M.Order do
     local item=buttons[key]
     item.locked=left<M[key].cost or #stack>=s.rules.limit
     item.paint(stack[#stack]==key,item.locked)
    end
    amount,round=left,s.round
   end
   deckZoom.Scale=factor
   local bw=math.min(w/factor-10,Z.deck)
   build.Size=offset(bw*factor,Z.card*factor)
   deck.Size=offset(bw,Z.card)
   local tools=math.max(48,bw*.068)
   local main=math.max(138,bw*.231)
   local width=(bw-tools*2-main)/6
   local x=0
   for j,key in {"Undo","Reset",table.unpack(M.Order)} do
    local item=buttons[key]
    local unit=if j<=2 then tools else width
    if j>2 then item.hit.Cap.Face.NameTag.TextSize=if width<69 then 16 elseif width<79 then 18 else 20 end
    local hit=at(item.hit,x,if j<=2 then Z.card-Z.tool else 0,unit-3,if j<=2 then Z.tool else Z.card)
    if entering then U.enter(hit.Cap.Face,j*T.stagger) end
    x+=unit
   end
   local r=at(buttons.Ready.hit,x,0,main-2,Z.card)
   if entering then U.enter(r.Cap.Face,9*T.stagger) end
   return
  end
 end
 return draw,gui
end
