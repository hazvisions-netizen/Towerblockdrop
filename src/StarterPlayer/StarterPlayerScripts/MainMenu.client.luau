-- DA-144. Menu state is local. PLAY still joins the queue exactly once.
local player=game.Players.LocalPlayer
local F=game.ReplicatedStorage:WaitForChild("FirstDrop")
local signal=F:WaitForChild("Signal")
local U,S=require(F.UIKit),require(F.Style)
local M=require(F.MenuLogo)
local impact,UISounds=require(F.Impact),require(F.UISounds)
local backdrop=require(F.MenuBackdrop)
local pad,selection=game.UserInputService,game.GuiService
local at,px=UDim2.fromScale,UDim2.fromOffset
local latest,queued,panel,refresh,launcher
local unlocks={{"Badge","NAMEPLATE",2},{"Trim","MINT BAY",3},{"Burst","CANDY BURST",4}}
local gui=Instance.new("ScreenGui")
gui.Name="MainMenu"
gui.ResetOnSpawn=false
gui.DisplayOrder=20
gui.ClipToDeviceSafeArea=false
gui.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.Parent=player:WaitForChild("PlayerGui")

local menu,shortcut=U.button(gui,"Menu",function() end)
menu.Size=px(80,50)
menu.Position=px(5,4)
menu.Visible=false
U.text(shortcut,"Title","MENU",.5,.5,1,1,S.size.label)
local hub=U.new("Frame",gui,"Hub")
local side=U.new("Frame",hub,"Side")
local sideScale=Instance.new("UIScale",side)
local function place(obj,x,y,w,h)
 obj.Position=px(x,y)
 obj.Size=px(w,h)
 return obj
end
local tape=U.plate(side,"Tape",S.selected,0)
local wall=U.plate(side,"Wall",S.dark,0)
for _,p in {tape,wall} do
 p.Edge.Visible=false p.Shadow.Visible=false p.Face.Shine.Visible=false
end
local grad=tape.Face.Plate.UIGradient
local points={}
for i=0,8 do
 local c=if i%2==0 then S.yellow else S.black
 table.insert(points,ColorSequenceKeypoint.new(i/9,c))
 table.insert(points,ColorSequenceKeypoint.new(if i==8 then 1 else (i+1)/9-.001,c))
end
grad.Color=ColorSequence.new(points)
grad.Rotation=66
wall.Face.Plate.UIGradient.Color=ColorSequence.new(S.black,S.dark[3])
local brand=place(U.new("Frame",side,"Brand"),24,45,300,136)
local logo=M.logo(brand)
local play,playLabel=M.button(side,"Play","PLAY",.5,.596,.933,.218,nil,true)
play.MouseButton1Down:Connect(backdrop.clunk)
play.InputBegan:Connect(function(input) if input.KeyCode==Enum.KeyCode.ButtonA then backdrop.clunk() end end)
playLabel.TextSize=83
playLabel.UIStroke.Thickness=1
playLabel.Position=at(.5,.49)
local dot
local buttons={}
for i,key in {"PARTY","SPIN","SHOP","ME"} do
 local b,l,f=M.button(side,key,key,.143+(i-1)*.229,.848,.212,.194)
 l.Position=at(.47,.755)
 l.TextColor3=S.white
 l.TextSize=21
 M.icon(f,key,.547,.34,34)
 b.Cap.Edge.ImageColor3=S.yellow
 b.Cap.Edge.Position=px(-1,4)
 buttons[key]=b
 if key=="SPIN" then
  dot=U.new("Frame",f,"Ready")
  dot.Size=px(14,14)
  dot.Position=at(.707,.045)
  dot.BackgroundColor3=S.red
  dot.BackgroundTransparency=0
  Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0)
  Instance.new("UIStroke",dot).Color=S.white
  U.text(dot,"Mark","1",.5,.45,1,1,13)
  dot.Visible=false
 end
end
local right=U.new("Frame",hub,"Player")
right.AnchorPoint=Vector2.xAxis
local rightScale=Instance.new("UIScale",right)
local crown=place(U.plate(right,"Wins",S.dark,3),2,0,107,44)
U.icon(crown.Face,S.icon.crown,.26,.5,30)
local wins=U.text(crown.Face,"Total","–",.625,.45,.54,1,29,S.yellow)
local settings,_,gear=M.button(right,"SETTINGS","",0,0,1,1)
settings.AnchorPoint=Vector2.zero
place(settings,117,0,52,52)
M.icon(gear,"SETTINGS",.5,.5,26)
buttons.SETTINGS=settings
local level=U.plate(right,"Level",{S.top,S.black,S.yellow},4)
level.AnchorPoint=Vector2.new(1,1)
level.Position=at(1,1)
local lv=U.text(level.Face,"Level","",.312,.201,.56,.4,23)
local xp=U.text(level.Face,"XP","",.746,.20,.44,.4,16,S.yellow)
local fill=U.progress(level.Face,.086,.396,.828,.204)
fill.ImageColor3=S.hot[1]
local unlock=U.text(level.Face,"Unlock","",.466,.77,.91,.31,17)
level.Visible=false

local overlay=U.new("Frame",gui,"Panel")
overlay.Visible=false
overlay.BackgroundColor3=S.black
overlay.BackgroundTransparency=.28
overlay.Active=true
local card=U.plate(overlay,"Card",S.dark,6)
card.AnchorPoint=Vector2.one*.5
card.Size=px(624,300)
local cardScale=Instance.new("UIScale",card)
local heading=U.text(card.Face,"Heading","",.5,.099,.72,.2,44,S.yellow,true)
local close=M.button(card.Face,"Close","X",.922,.107,.084,.177)
local function layout()
 local size=gui.AbsoluteSize
 if size.X<10 or size.Y<10 then return end
 local left,br=selection:GetGuiInset()
 local h=size.Y+left.Y
 local k=math.min(h/390,size.X/685)
 local w=math.clamp(size.X*.435/k,301,378)
 sideScale.Scale=k
 side.Size=px(w,390)
 side.Position=px(0,-left.Y+(h-390*k)*.5)
 local extra=left.X/k+140
 place(tape,-extra,-5-(h/k-390)*.5,extra+w+82,h/k+10+br.Y/k)
 place(wall,-extra,-5-(h/k-390)*.5,extra+w+64,h/k+10+br.Y/k)
 place(brand,w*.034,math.max(18,left.Y/k-16),w*.961,176-math.max(18,left.Y/k-16))
 playLabel.TextSize=math.floor(math.min(78,w*.25))
 rightScale.Scale=k*.946
 right.Position=UDim2.new(1,-8,0,7-left.Y)
 right.Size=px(170,(h-17)/rightScale.Scale)
 cardScale.Scale=math.min((size.X-16)/624,(size.Y-14)/300)
 card.Position=at(.5,.49)
 overlay.Position=px(-left.X,-left.Y)
 overlay.Size=UDim2.new(1,left.X+br.X,1,left.Y+br.Y)
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
layout()

local function update()
 local p=latest and latest.profile
 dot.Visible=p~=nil and p.spinReadyDay==workspace:GetServerTimeNow()//86400
 level.Visible=p~=nil
 if p then
  wins.Text=tostring(p.wins)
  lv.Text="LV "..p.level
  xp.Text=p.into.." / "..p.needed.." XP"
  fill.Size=at(math.clamp(p.into/p.needed,0,1),1)
  local nextName
  for _,u in unlocks do if not p.owned[u[1]] then nextName=u[2] break end end
  unlock.Text=if nextName then "NEXT: "..nextName else ""
  level.Size=px(176,if nextName then 83 else 61)
  fill.Parent.Position=at(.086,if nextName then .396 else .59)
  lv.Position=at(.305,if nextName then .194 else .28)
  xp.Position=at(.728,lv.Position.Y.Scale)
  if refresh then refresh(p) end
 end
end
signal.OnClientEvent:Connect(function(s)
 if type(s)~="table" then return end
 if latest then
  s.profile=s.profile or latest.profile
  s.boosts=s.boosts or latest.boosts
 end
 local changed=not latest or latest.profile~=s.profile or latest.boosts~=s.boosts
 latest=s
 if changed then update() end
end)
F.Equip.OnClientEvent:Connect(function(p)
 if latest and p then latest.profile=p update() end
end)
-- Recheck on UTC rollover without inferring readiness from XP or a client timer.
task.spawn(function()
 while gui.Parent do
  task.wait(86401-workspace:GetServerTimeNow()%86400)
  update()
  signal:FireServer("Sync",0)
 end
end)
local function getState() return latest end

local function inventory(body,y)
 for i,u in unlocks do
  local b=place(U.plate(body,u[1],S.dark,3),(i-1)*171,y,167,60)
  U.gearIcon(b.Face,i)
  b.Face.Picture.Position=at(.174,.49)
  U.text(b.Face,"NameTag",u[2],.598,.265,.74,.5,18)
  local status=U.text(b.Face,"Status","",.588,.682,.71,.5,17,S.yellow)
  local previous=refresh
  refresh=function(p)
   if previous then previous(p) end
   status.Text=if p.owned[u[1]] then "OWNED" else "LEVEL "..u[3]
   status.TextColor3=if p.owned[u[1]] then S.green else S.yellow
  end
 end
end
local function profile(body)
 local name=U.caption(body,"Name",player.DisplayName,.232,.084,.45,.16,23,S.yellow)
 local bar=U.progress(body,.012,.218,.426,.093)
 local detail=U.text(body,"XP","Loading…",.228,.435,.45,.23,18)
 local fields={}
 for i,title in {"WINS","ROUNDS","FLOORS BEST","STREAK","BEST STREAK","TOTAL XP"} do
  local x=.545+(i-1)%3*.175
  local y=.058+(i-1)//3*.294
  U.text(body,"Label",title,x,y,.175,.11,15,S.grey)
  fields[i]=U.text(body,"Value","–",x,y+.135,.16,.17,22)
 end
 refresh=function(p)
  name.Text="LV "..p.level.."   "..player.DisplayName
  detail.Text=p.into.." / "..p.needed.." XP TO NEXT LEVEL"
  bar.Size=at(p.into/p.needed,1)
  for i,v in {p.wins,p.rounds,p.best,p.streak,p.bestStreak,p.xp} do fields[i].Text=tostring(v) end
 end
 inventory(body,135)
end
local function options(body)
 local function setting(key,x,y,action)
  local b,t=M.button(body,key,"",x,y,.458,.364)
  t.TextSize=21
  b.Activated:Connect(function() action(t,true) end)
  action(t,false)
 end
 setting("Volume",.25,.261,function(t,hit)
  if hit then impact.volumeStep() UISounds.refresh() backdrop.volume() end
  t.Text="VOLUME   "..math.round(impact.volume*100).."%"
 end)
 setting("Motion",.75,.261,function(t,hit)
  if hit then player:SetAttribute("ReducedMotion",not impact.reduced) end
  t.Text="REDUCED MOTION   "..(if player:GetAttribute("ReducedMotion") then "ON" else "OFF")
 end)
 setting("Replay",.25,.704,function(t,hit)
  if hit then player:SetAttribute("TutorialReplay",true) end
  t.Text=if hit then "NEXT ROUND!" else "REPLAY TUTORIAL"
 end)
 setting("Tips",.75,.704,function(t,hit)
  if hit then player:SetAttribute("ResetHints",true) end
  t.Text=if hit then "TIPS RESTORED!" else "SHOW TIPS AGAIN"
 end)
end
local BUSY={BUILDING=true,OBJECT_REVEAL=true,COUNTDOWN=true,DROP=true}
local Market=game:GetService("MarketplaceService")
local prices={}
local function price(id,done)
 if prices[id] then done(prices[id]) return end
 task.spawn(function()
  local ok,info=pcall(function() return Market:GetProductInfo(id,Enum.InfoType.Product) end)
  if ok and info and info.PriceInRobux then prices[id]=info.PriceInRobux done(info.PriceInRobux) end
 end)
end
local function playing()
 if not latest or not BUSY[latest.phase] then return false end
 for _,r in latest.rows or {} do if r.id==player.UserId then return true end end
 return false
end
Market.PromptProductPurchaseFinished:Connect(function(id,_,bought) if id==player.UserId and bought then task.delay(1,function() signal:FireServer("Sync",0) end) end end)

local function shop(body)
 M.icon(body,"Shield",.129,.31,110)
 local stock=U.text(body,"Stock","SHIELD FLOOR",.494,.101,.49,.2,23,S.yellow)
 U.text(body,"Rule","Protect one floor from its first fatal hit.\nOne per round. Everyone sees it.",.51,.387,.51,.29,17)
 local buy,text=M.button(body,"Buy","",.88,.282,.249,.337)
 text.TextSize=17
 local product
 local function offer()
  local bs=latest and latest.boosts
  stock.Text="SHIELD FLOOR    × "..(bs and bs.stock.Shield or 0)
  local id=bs and bs.products and bs.products.Shield
  if product==id and text.Text~="" then return end
  product=id
  buy.Interactable=not not id
  text.Text=if id then "LOADING…" else "COMING SOON"
  text.TextColor3=if id then S.yellow else S.grey
  if id then price(id,function(cost) if text.Parent and id==product then text.Text="BUY 1  R$ "..cost end end) end
 end
 buy.Activated:Connect(function()
  if not product then return end
  if playing() then text.Text="BETWEEN ROUNDS" return end
  Market:PromptProductPurchase(player,product)
 end)
 offer()
 refresh=offer
 inventory(body,135)
end
local pages={ME=profile,SHOP=shop,SETTINGS=options,SPIN=require(F.SpinPanel),PARTY=require(F.PartyPanel)}
local function selectButton(b)
 if pad.GamepadEnabled then selection.SelectedObject=b end
end
local function dismiss()
 if not panel then return end
 refresh=nil
 panel:Destroy()
 panel=nil
 overlay.Visible=false
 hub.Interactable=true
 selectButton(launcher)
end
close.Activated:Connect(dismiss)
pad.InputBegan:Connect(function(key) if key.KeyCode==Enum.KeyCode.ButtonB then dismiss() end end)
for key,b in buttons do
 b.Activated:Connect(function()
  if panel then return end
  hub.Interactable=false
  launcher=b
  panel=place(U.new("Frame",card.Face,"Body"),58,75,510,205)
  heading.Text=if key=="SPIN" then "DAILY SPIN" else key
  overlay.Visible=true
  local render=pages[key](panel,M,signal,getState)
  if render then refresh=render end
  update()
  U.enter(card.Face,0,28)
  selectButton(close)
 end)
end
local function hud(on)
 player:SetAttribute("MenuOpen",not on)
 for _,name in {"FirstDrop","ImpactWords"} do
  local h=player.PlayerGui:FindFirstChild(name)
  if h then h.Enabled=on end
 end
end
player.PlayerGui.ChildAdded:Connect(function(c)
 if (c.Name=="FirstDrop" or c.Name=="ImpactWords") and player:GetAttribute("MenuOpen") then c.Enabled=false end
end)
local function show()
 menu.Visible=false
 hub.Visible=true
 hub.Interactable=true
 layout()
 right.Visible=true
 hud(false)
 backdrop.start()
 UISounds.music(true)
 selectButton(play)
end
play.Activated:Connect(function()
 if not hub.Interactable or not hub.Visible then return end
 if not queued then queued=true signal:FireServer("Play",0) end
 hub.Interactable=false
 right.Visible=false
 if pad.GamepadEnabled then selection.SelectedObject=nil end
 UISounds.music(false)
 backdrop.stop()
 hud(true)
 if impact.reduced then hub.Visible=false return end
 U.tween(side,.148,{Position=side.Position+px(-side.AbsoluteSize.X-100,42)},Enum.EasingStyle.Quart).Completed:Once(function()
  if not hub.Interactable then hub.Visible=false end
 end)
end)
menu.Activated:Connect(show)
show()
U.pop(logo,1.45)
signal:FireServer("Sync",0)
