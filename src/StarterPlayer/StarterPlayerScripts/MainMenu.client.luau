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
  U.text(dot,"Mark","1",.5,.45,1,1,16)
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
overlay.BackgroundTransparency=.13
overlay.Active=true
local shade=Instance.new("UIGradient",overlay)
shade.Rotation=90
shade.Transparency=NumberSequence.new(.95,.23)
local card=U.new("Frame",overlay,"Card")
card.AnchorPoint=Vector2.one*.5
card.Size=px(696,320)
local cardScale=Instance.new("UIScale",card)
local rail=place(U.plate(card,"Tape",S.selected,3),1,316,693,9)
U.tape(rail.Face,true,6)
local border=rail.Face.Tape
border.Position=at(.005,.05)
border.Size=at(.99,.9)
local title=place(U.plate(card,"Sign",{S.top,S.black,S.hot[1]},5),0,-14,205,49)
title.ZIndex=3
local stripe=place(U.plate(title,"Stripes",S.selected,0),201,1,66,29)
stripe.Face.Plate.UIGradient.Color=ColorSequence.new(points)
stripe.Face.Plate.UIGradient.Rotation=39
local heading=U.text(title.Face,"Heading","",.5,.47,.97,1,46,S.white,true)
local close,_,closeFace=M.button(card,"Close","",.957,.084,.076,.17)
close.ZIndex=4
M.icon(closeFace,"Close",.5,.5,30)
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
 cardScale.Scale=math.min((size.X-12)/696,(size.Y-10)/326)
 card.Position=px(left.X+size.X*.5,left.Y+size.Y*.486)
 overlay.Position=px(-left.X,-left.Y)
 overlay.Size=UDim2.new(1,left.X+br.X,1,left.Y+br.Y)
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
layout()

local function update()
 local p=latest and latest.profile
 if not p and refresh and panel:FindFirstChild("Buy") then refresh() end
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
 local changed=not latest or latest.profile~=s.profile or latest.boosts~=s.boosts or (panel and panel:FindFirstChild("Buy"))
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

local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local models=require(F.Models)
local function plate(body,key,x,y,w,h,palette)
 local b=U.plate(body,key,palette or {S.top,S.black,S.selected[2]},3)
 b.Position=at(x,y)
 b.Size=at(w,h)
 return b.Face
end
local function profile(body)
 M.portrait(body,false)
 local hero=plate(body,"Level",.393,.012,.505,.29)
 local lvText=U.text(hero,"Level","LEVEL –",.5,.29,.88,.62,53,S.yellow,true)
 local bar=U.progress(hero,.071,.612,.858,.295)
 bar.ImageColor3=S.hot[1]
 local detail=U.text(hero,"XP","Loading…",.5,.739,.8,.34,20)
 Instance.new("UIStroke",detail).Color=S.black
 local name=plate(body,"Owner",.008,.806,.355,.129,S.selected)
 U.caption(name,"Name",player.DisplayName,.5,.46,.87,1,23,S.black)
 local fields,gearText={},{}
 for i,label in {"WINS","BEST","STREAK","ROUNDS","BEST STREAK","TOTAL XP"} do
  local x=.387+(i-1)%3*.203
  local tile=plate(body,label,x,if i<=3 then .343 else .695,.19,if i<=3 then .312 else .144)
  if i<=3 then
   U.icon(tile,({S.icon.crown,S.icon.floors,S.icon.firstObject})[i],.27,.26,45)
   U.text(tile,"Label",label,.687,.232,.67,.46,21)
   fields[i]=U.text(tile,"Value","–",.49,.666,.94,.59,55,S.yellow,true)
  else
   U.text(tile,"Label",label,.5,.18,.92,.45,19,S.grey)
   fields[i]=U.text(tile,"Value","–",.5,.65,.94,.64,21)
  end
  if i<=3 then
   gearText[i]=U.text(body,"Gear","",x+.093,.919,.21,.107,18)
   Instance.new("UIStroke",gearText[i]).Color=S.black
  end
 end
 return function(p)
  lvText.Text="LEVEL "..p.level
  detail.Text=p.into.." / "..p.needed.." XP"
  bar.Size=at(math.clamp(p.into/p.needed,0,1),1)
  for i,v in {p.wins,p.best,p.streak,p.rounds,p.bestStreak,p.xp} do fields[i].Text=tostring(v) end
  for i,u in unlocks do gearText[i].Text=u[2]..(if p.owned[u[1]] then " ✓" else "  LV "..u[3]) end
 end
end
local function options(body)
 local function setting(key,label,x,y)
  local b,t,f=M.button(body,key,label,x,y,.454,.313)
  t.Position=at(.571,.289)
  t.TextSize=24
  if key=="Replay" or key=="Tips" then
   U.icon(f,if key=="Replay" then S.icon.undo else S.icon.tick,.18,.49,58)
  else M.icon(f,key,.176,.491,53) end
  return b,f
 end
 local volume,v=setting("Volume","VOLUME",.258,.389)
 local bar=U.progress(v,.301,.535,.477,.298)
 bar.ImageColor3=S.green
 local pct=U.text(v,"Percent","",.854,.66,.25,.4,23)
 local function showVolume()
  bar.Size=at(impact.volume,1)
  pct.Text=math.round(impact.volume*100).."%"
 end
 volume.Activated:Connect(function()
  impact.volumeStep() UISounds.refresh() backdrop.volume() showVolume()
 end)
 showVolume()
 local motion,m=setting("Motion","REDUCED MOTION",.747,.389)
 local track=M.box(m,.558,.695,.456,.369,S.top,.5)
 local toggle=M.box(track,.15,.5,.22,.88,S.white,.5)
 local state=U.text(track,"State","",.5,.45,.5,1,20)
 local function showMotion()
  local on=player:GetAttribute("ReducedMotion")
  track.BackgroundColor3=if on then S.green else S.grey
  toggle.Position=at(if on then .866 else .134,.5)
  state.Text=if on then "ON" else "OFF"
  state.TextColor3=S.black
 end
 motion.Activated:Connect(function() player:SetAttribute("ReducedMotion",not impact.reduced) showMotion() end)
 showMotion()
 for i,item in {{"Replay","REPLAY TUTORIAL","TutorialReplay","NEXT ROUND!"},{"Tips","SHOW TIPS AGAIN","ResetHints","TIPS RESTORED!"}} do
  local b,f=setting(item[1],item[2],if i==1 then .258 else .747,.767)
  local t=U.text(f,"Action","TAP TO RESTORE",.57,.682,.7,.41,19)
  if i==1 then t.Text="ON YOUR NEXT PLAY" end
  b.Activated:Connect(function() player:SetAttribute(item[3],true) t.Text=item[4] t.TextColor3=S.green end)
 end
end
local BUSY={BUILDING=true,OBJECT_REVEAL=true,COUNTDOWN=true,DROP=true}
local Market=game:GetService("MarketplaceService")
local prices={}
local function playing()
 if not latest or not BUSY[latest.phase] then return false end
 for _,r in latest.rows or {} do if r.id==player.UserId then return true end end
 return false
end
Market.PromptProductPurchaseFinished:Connect(function(id,_,bought) if id==player.UserId and bought then task.delay(1,function() signal:FireServer("Sync",0) end) end end)

local function shield(body)
 M.rays(body,.355,.28,174)
 local stage=M.stage(body,-.012,.067,.577,.493,V(9,11,31),V(1,6.7,0))
 models.floor(V(-3,0,0),1,"Wood").Parent=stage
 local sofa=models.payload(2)
 sofa:PivotTo(C(10,8,0)*A(.14,-.38,.58))
 sofa.Parent=stage
 local blue=Color3.fromHex(require(F.Materials).Steel.color)
 local cf=C(1,7,6)*A(0,-.21,.21)
 for i,c in {S.selected[3],S.yellow,blue:Lerp(S.black,.48),blue} do
  local w=6.6-i*.54
  local z=i*.27
  M.prop(stage,cf*C(0,.86,z),V(w,w*.74,.53),c)
  M.prop(stage,cf*C(0,-.47,z)*A(0,0,.785),V(w*.707,w*.707,.51),c)
 end
 for i=-2,2 do
  M.prop(stage,cf*C(3.58,1,1)*A(0,0,i*.64)*C(1.33,0,0),V(2,.24,.3),S.yellow)
 end
 for i=1,2 do
  M.prop(stage,cf*C(if i==1 then -.62 else .43,.2+(i-1)*.4,1.47)*A(0,0,if i==1 then -.7 else .88),V(i*.98+.48,.56,.27),S.white)
 end
end
local function shop(body)
 shield(body)
 local sign=plate(body,"Shield",.52,.063,.38,.294)
 local stock=U.text(sign,"Stock","SHIELD FLOOR",.5,.263,.94,.46,37,S.yellow,true)
 U.text(sign,"Rule","Stops one fatal hit on one floor.\nOne per round. Visible to all.",.5,.709,.95,.48,19)
 local buy,text=M.button(body,"Buy","",.715,.451,.368,.168)
 text.TextSize=26
 local status={}
 for i,u in unlocks do
  local f=plate(body,u[1],.006+(i-1)*.333,.576,.317,.367,{S.yellow,S.hot[1],S.black})
  if i==1 then
   local tag=plate(f,"Nameplate",.119,.129,.766,.369,S.selected)
   U.caption(tag,"Name","◆ YOU",.5,.46,.9,1,29,S.black)
  else
   local v=M.stage(f,.06,.005,.88,.568,V(9,if i==2 then 10 else 8,if i==2 then 25 else 22),V(0,if i==2 then 0 else 4,0))
   if i==2 then
    M.prop(v,C(),V(18,.48,18),S.grey)
    M.prop(v,C(0,.25,9),V(18,.23,.53),Color3.fromHex("48E6CE"))
    for s=-1,1,2 do
     M.prop(v,C(s*9,.42,9),V(1.1,.86,1.1),S.top)
     M.prop(v,C(s*9,.92,9),V(.86,.22,.86),S.yellow)
    end
   else
    models.floor(V(0,-4,0),1,"Wood").Parent=v
    for side=-1,1,2 do for k=1,12 do
     local pos=V(side*(5+k%4),k*.71-.6,k%5)
     M.prop(v,C(pos)*A(k,1,k*.5),V(.46,.86,.16),Color3.fromHex(({"48E6CE","FF91CB","FFF4D6"})[k%3+1]))
    end end
   end
  end
  local caption=plate(f,"Label",.033,.565,.895,.427,S.dark)
  U.text(caption,"NameTag",u[2],.5,.22,.94,.6,22)
  status[i]=U.text(caption,"Status","",.5,.707,.94,.49,19,S.yellow)
 end
 local product,loading,retryAt=nil,false,0
 local function offer(p)
  if not body.Parent then return end
  if p then
   for i,u in unlocks do
    status[i].Text=if p.owned[u[1]] then "OWNED" else "LEVEL "..u[3]
    status[i].TextColor3=if p.owned[u[1]] then S.green else S.yellow
   end
  end
  local bs=latest and latest.boosts
  stock.Text="SHIELD FLOOR    × "..(bs and bs.stock.Shield or 0)
  local id=bs and bs.products and bs.products.Shield
  if product~=id then product=id retryAt=0 end
  local cost=prices[id]
  buy.Interactable=cost~=nil and not playing()
  text.TextColor3=if buy.Interactable then S.yellow else S.grey
  text.Text=if not id then "COMING SOON" elseif playing() then "BETWEEN ROUNDS"
   elseif cost then "BUY 1  R$ "..cost elseif retryAt>0 then "PRICE UNAVAILABLE" else "LOADING…"
  if not id or cost or loading or os.clock()<retryAt then return end
  loading=true
  task.spawn(function()
   local ok,info=pcall(Market.GetProductInfoAsync,Market,id,Enum.InfoType.Product)
   loading=false
   if ok and info and info.PriceInRobux then prices[id]=info.PriceInRobux
   elseif product==id then retryAt=os.clock()+15 task.delay(15,offer) end
   offer()
  end)
 end
 buy.Activated:Connect(function()
  if product and prices[product] and not playing() then Market:PromptProductPurchase(player,product) end
 end)
 offer()
 return offer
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
 backdrop.panel(false)
 hub.Visible=true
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
  panel=U.new("Frame",card,"Body")
  backdrop.panel(true)
  hub.Visible=false
  heading.Text=if key=="SPIN" then "DAILY SPIN" else key
  overlay.Visible=true
  local render=pages[key](panel,M,signal,getState)
  if render then refresh=render end
  update()
  U.enter(panel,0,28)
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
