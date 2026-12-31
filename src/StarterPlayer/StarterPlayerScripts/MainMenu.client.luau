-- DA-073 main menu (client). Shows on join; PLAY queues you for the next round. Works before any Signal state arrives.
-- Panels: Profile, Settings and Shop are built here; Party and Daily Spin load FirstDrop.PartyPanel and SpinPanel.
-- DA-085 polish: depth shadows, reactive buttons, panel pop-in. DA-086/087: hover and click sounds, menu music.
local Players=game:GetService("Players")
local TweenService=game:GetService("TweenService")
local GuiService=game:GetService("GuiService")
local UIS=game:GetService("UserInputService")
local player=Players.LocalPlayer
local F=game:GetService("ReplicatedStorage"):WaitForChild("FirstDrop")
local signal=F:WaitForChild("Signal")
local impact=require(F:WaitForChild("Impact"))
local UISounds=require(F:WaitForChild("UISounds"))
local backdropLive=require(F:WaitForChild("MenuBackdrop"))

local S={
 ink=Color3.fromHex("20344B"),signal=Color3.fromHex("FFC83D"),paper=Color3.fromHex("F5F0E6"),
 action=Color3.fromHex("3867B5"),danger=Color3.fromHex("E45C42"),mint=Color3.fromHex("48E6CE"),
 pink=Color3.fromHex("FF91CB"),sky=Color3.fromHex("6EC6FF"),grey=Color3.fromHex("AEB8C0"),
 shadow=Color3.fromHex("0E1E2E"),font=Enum.Font.FredokaOne,radius=10,
}
local UNLOCKS={
 {key="Badge",name="Name Badge",level=2},
 {key="Trim",name="Plot Trim",level=3},
 {key="Burst",name="Victory Burst",level=4},
}
local PLACEHOLDERS={"Tower skin pack","Floor trim set","Payload trail"}

local function new(class,props,parent)
 local o=Instance.new(class)
 for k,v in props do o[k]=v end
 if parent then o.Parent=parent end
 return o
end
local function corner(p,r) return new("UICorner",{CornerRadius=UDim.new(0,r or S.radius)},p) end
local function stroke(p,th) return new("UIStroke",{Color=S.ink,Thickness=th or 3,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},p) end
local function textStroke(p,th) return new("UIStroke",{Color=S.ink,Thickness=th or 3},p) end
local function cap(p,max) new("UITextSizeConstraint",{MaxTextSize=max,MinTextSize=10},p) end
local function tween(o,t,goal)
 local tw=TweenService:Create(o,TweenInfo.new(t,Enum.EasingStyle.Quad),goal)
 tw:Play()
 return tw
end
local function reduced() return player:GetAttribute("ReducedMotion")==true end
local function label(parent,text,col,max,size)
 local l=new("TextLabel",{BackgroundTransparency=1,Font=S.font,Text=text,TextColor3=col,TextScaled=true,Size=size or UDim2.new(1,0,0,30)},parent)
 cap(l,max or 20)
 return l
end
-- White sheen overlay on the top half (a child Frame: a UIGradient on the control itself would make it see-through)
local function sheen(p,r)
 local s=new("Frame",{Name="Sheen",Size=UDim2.fromScale(1,.5),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Active=false,ZIndex=p.ZIndex},p)
 new("UICorner",{CornerRadius=UDim.new(0,r or 16)},s)
 new("UIGradient",{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,.62),NumberSequenceKeypoint.new(1,1)})},s)
 return s
end
-- Dark rounded frame behind a control, offset down so it reads as depth
local function shadowOf(parent,r)
 local sh=new("Frame",{Name="Shadow",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,0,.5,6),Size=UDim2.fromScale(1,1),BackgroundColor3=S.shadow,BackgroundTransparency=.55,BorderSizePixel=0,ZIndex=1},parent)
 corner(sh,r)
 return sh
end
-- Each control lives in a transparent wrapper so its shadow sits beside it without joining layouts
local function wrap(b) return b.Parent end
local function radius(b,u)
 b:FindFirstChildOfClass("UICorner").CornerRadius=u
 for _,n in {"Shadow","Base"} do b.Parent:FindFirstChild(n):FindFirstChildOfClass("UICorner").CornerRadius=u end
 local s=b:FindFirstChild("Sheen")
 if s then s:FindFirstChildOfClass("UICorner").CornerRadius=u end
end
-- Raised 3D key: soft shadow, a darker same-colour base (the lip) and the face on top.
-- Hover lifts the face, press pushes it down onto the base.
local LIP=6
local function button(parent,text,bg,fg,max)
 local w=new("Frame",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,52)},parent)
 local sh=shadowOf(w,16)
 sh.AnchorPoint=Vector2.new(.5,0)
 sh.Size=UDim2.new(1,2,1,-LIP)
 sh.Position=UDim2.new(.5,0,0,LIP+5)
 sh.BackgroundTransparency=.65
 local base=new("Frame",{Name="Base",AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,LIP),Size=UDim2.new(1,0,1,-LIP),BackgroundColor3=bg:Lerp(Color3.new(0,0,0),.38),BorderSizePixel=0,ZIndex=1},w)
 corner(base,16) stroke(base)
 local b=new("TextButton",{AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,0),Size=UDim2.new(1,0,1,-LIP),BackgroundColor3=bg,TextColor3=fg,Font=S.font,Text=text,TextScaled=true,AutoButtonColor=false,Selectable=true,ZIndex=2},w)
 corner(b,16) stroke(b) cap(b,max or 28) sheen(b)
 new("UIPadding",{PaddingTop=UDim.new(0,4),PaddingBottom=UDim.new(0,4),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)},b)
 local sc=new("UIScale",{},b)
 local hovered,pressed=false,false
 local running={}
 local function anim(key,obj,goal,t)
  if running[key] then running[key]:Cancel() end
  local tw=TweenService:Create(obj,TweenInfo.new(t or .14,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),goal)
  running[key]=tw
  tw:Play()
 end
 local function render()
  anim("color",b,{BackgroundColor3=if hovered then bg:Lerp(Color3.new(1,1,1),.12) else bg},.12)
  if reduced() then return end
  local t=if pressed then .07 else .16
  anim("scale",sc,{Scale=if pressed then .98 elseif hovered then 1.03 else 1},t)
  anim("lift",b,{Position=UDim2.new(.5,0,0,if pressed then LIP-1 elseif hovered then -2 else 0)},t)
  anim("shadow",sh,{BackgroundTransparency=if pressed then .8 elseif hovered then .55 else .65},t)
 end
 b.MouseEnter:Connect(function() if b.Active then hovered=true UISounds.hover() render() end end)
 b.SelectionGained:Connect(function() hovered=true UISounds.hover() render() end)
 b.MouseLeave:Connect(function() hovered=false pressed=false render() end)
 b.SelectionLost:Connect(function() hovered=false pressed=false render() end)
 b.MouseButton1Down:Connect(function() if b.Active then pressed=true render() end end)
 b.MouseButton1Up:Connect(function() pressed=false render() end)
 b.Activated:Connect(function() UISounds.click() end)
 return b
end
local function clear(f)
 for _,c in f:GetChildren() do if not c:IsA("UIListLayout") then c:Destroy() end end
end
local function row(parent,text,bg,alpha)
 local f=new("Frame",{Size=UDim2.new(1,0,0,44),BackgroundColor3=bg,BackgroundTransparency=alpha or 0,BorderSizePixel=0},parent)
 corner(f,12) sheen(f,12)
 label(f,text,S.ink,20,UDim2.new(1,-16,1,-8)).Position=UDim2.fromOffset(8,4)
 return f
end

-- Latest Signal state. The profile only arrives in private copies, so keep the last one.
local latest
signal.OnClientEvent:Connect(function(s)
 if type(s)~="table" then return end
 if latest then
  s.profile=s.profile or latest.profile
  s.challenges=s.challenges or latest.challenges
  s.boosts=s.boosts or latest.boosts -- DA-135
 end
 latest=s
end)
local function getState() return latest end

local gui=new("ScreenGui",{Name="MainMenu",ResetOnSpawn=false,IgnoreGuiInset=true,ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets,DisplayOrder=20,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},player:WaitForChild("PlayerGui"))
-- Plain Frames, not CanvasGroups: CanvasGroups render to a texture, which blurs text and re-renders every animated frame
local hub=new("Frame",{Name="Hub",Size=UDim2.fromScale(1,1),BackgroundTransparency=1},gui)
local hubScale=new("UIScale",{},hub)
-- DA-089: the live blurred arena (MenuBackdrop) shows through; a soft navy veil, darker at top and bottom, keeps text readable
-- The veil gets its own full-screen gui (no safe insets) so it also covers the top bar strip.
local veilGui=new("ScreenGui",{Name="MenuVeil",ResetOnSpawn=false,IgnoreGuiInset=true,ScreenInsets=Enum.ScreenInsets.None,DisplayOrder=19},player.PlayerGui)
local backdrop=new("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=S.ink,BackgroundTransparency=0,BorderSizePixel=0},veilGui)
new("UIGradient",{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,.35),NumberSequenceKeypoint.new(.45,.82),NumberSequenceKeypoint.new(1,.45)})},backdrop)

-- Looping tweens pause while ReducedMotion is on
local loops={}
local function loop(o,t,goal)
 local tw=TweenService:Create(o,TweenInfo.new(t,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),goal)
 tw:Play()
 table.insert(loops,tw)
end
local function applyMotion()
 local still=reduced()
 for _,tw in loops do if still then tw:Pause() else tw:Play() end end
end
player:GetAttributeChangedSignal("ReducedMotion"):Connect(applyMotion)

-- DA-089 animated toy-block logo (MenuLogo) with a gentle bob
-- Logo and buttons form one centred stack (fixed gap on any screen); it scales down if the screen is too short
local stack=new("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.new(.92,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1},hub)
new("UISizeConstraint",{MaxSize=Vector2.new(620,math.huge)},stack)
new("UIListLayout",{Padding=UDim.new(0,24),HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder},stack)
local fit=new("UIScale",{},stack)
local function fitStack()
 local h=stack.AbsoluteSize.Y/fit.Scale
 if h>0 then fit.Scale=math.clamp((gui.AbsoluteSize.Y-24)/h,.5,1) end
end
stack:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitStack)
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitStack)
local logoSlot=new("Frame",{Size=UDim2.new(1,0,0,170),BackgroundTransparency=1,LayoutOrder=1},stack)
new("UIAspectRatioConstraint",{AspectRatio=3.4,DominantAxis=Enum.DominantAxis.Width},logoSlot)
local logoBox=new("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1},logoSlot)
require(F:WaitForChild("MenuLogo"))(logoBox,S.font)
loop(logoBox,1.8,{Position=UDim2.fromOffset(0,-8)})

local column=new("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=2},stack)
new("UISizeConstraint",{MaxSize=Vector2.new(560,math.huge)},column)
new("UIListLayout",{Padding=UDim.new(0,16),HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder},column)

local play=button(column,"▶  PLAY",S.signal,S.ink,44)
wrap(play).Size=UDim2.new(.7,0,0,76)
wrap(play).LayoutOrder=1
new("UISizeConstraint",{MinSize=Vector2.new(0,72),MaxSize=Vector2.new(440,100)},wrap(play))
radius(play,UDim.new(0,22))

-- Tile grid: 3 columns landscape, 2 portrait
local grid=new("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=2},column)
local gl=new("UIGridLayout",{CellSize=UDim2.fromOffset(100,100),CellPadding=UDim2.fromOffset(14,16),FillDirectionMaxCells=3,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder},grid)
local function layoutGrid()
 local w=grid.AbsoluteSize.X
 if w<=0 then return end
 local cols=if gui.AbsoluteSize.X>gui.AbsoluteSize.Y then 3 else 2
 local cw=math.floor((w-14*(cols-1))/cols)
 gl.FillDirectionMaxCells=cols
 gl.CellSize=UDim2.fromOffset(cw,math.max(64,math.floor(cw/1.6)))
end
grid:GetPropertyChangedSignal("AbsoluteSize"):Connect(layoutGrid)
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layoutGrid)

-- MENU pill to come back, top-left inside the safe area
local menuBtn=button(gui,"☰ MENU",S.signal,S.ink,24)
wrap(menuBtn).Size=UDim2.fromOffset(120,56)
wrap(menuBtn).Position=UDim2.fromOffset(12,12)
wrap(menuBtn).Visible=false
radius(menuBtn,UDim.new(0,28))

local fade
local function fadeHub(show,t)
 if fade then fade:Cancel() end
 -- DA-099: the veil gui is switched off entirely once faded out, so nothing can dim gameplay after PLAY
 if show then veilGui.Enabled=true end
 fade=tween(backdrop,t,{BackgroundTransparency=if show then 0 else 1})
 if not show then fade.Completed:Connect(function(st) if st==Enum.PlaybackState.Completed then veilGui.Enabled=false end end) end
 if show and not reduced() then
  hubScale.Scale=.96
  tween(hubScale,t,{Scale=1})
 end
end
-- DA-089: Ben's HUD (PlayerGui.FirstDrop, which HUD never toggles itself) is hidden while the menu is open.
-- MenuOpen is a read-only player attribute other UI can use.
local function hud(on)
 player:SetAttribute("MenuOpen",not on)
 local h=player.PlayerGui:FindFirstChild("FirstDrop")
 if h and h:IsA("ScreenGui") then h.Enabled=on end
end
player.PlayerGui.ChildAdded:Connect(function(c)
 if c.Name=="FirstDrop" and c:IsA("ScreenGui") and player:GetAttribute("MenuOpen") then c.Enabled=false end
end)
local function showMenu()
 wrap(menuBtn).Visible=false
 hub.Visible=true
 hub.Interactable=true
 fadeHub(true,.28)
 UISounds.music(true)
 backdropLive.start()
 hud(false)
 if UIS.GamepadEnabled then GuiService.SelectedObject=play end
end
local function hideMenu()
 hub.Interactable=false
 wrap(menuBtn).Visible=true
 UISounds.music(false)
 backdropLive.stop()
 hud(true)
 hub.Visible=false
 fadeHub(false,.25)
end

-- Modal panel: card pops in with Back easing while the overlay fades; round close button
local overlay=new("Frame",{Name="Panel",Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=.45,Visible=false,Active=true,BorderSizePixel=0},gui)
local cardShadow=new("Frame",{Name="Shadow",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,0,.5,10),Size=UDim2.fromScale(.9,.86),BackgroundColor3=S.shadow,BackgroundTransparency=.5,BorderSizePixel=0,ZIndex=1},overlay)
new("UISizeConstraint",{MaxSize=Vector2.new(420,520)},cardShadow)
corner(cardShadow,20)
local shadowScale=new("UIScale",{},cardShadow)
local card=new("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(.9,.86),BackgroundColor3=S.ink,BorderSizePixel=0,ZIndex=2},overlay)
new("UISizeConstraint",{MaxSize=Vector2.new(420,520)},card)
corner(card,20) stroke(card)
new("UIGradient",{Rotation=90,Color=ColorSequence.new(Color3.fromHex("2C4866"),S.ink)},card)
local cardScale=new("UIScale",{},card)
local header=new("Frame",{Size=UDim2.new(1,0,0,56),BackgroundColor3=S.signal,BorderSizePixel=0},card)
corner(header,20)
new("UIGradient",{Rotation=90,Color=ColorSequence.new(Color3.fromHex("FFE07A"),S.signal)},header)
local ptitle=label(header,"",S.ink,28,UDim2.new(1,-84,1,-12))
ptitle.Position=UDim2.fromOffset(16,6)
ptitle.TextXAlignment=Enum.TextXAlignment.Left
local closeBtn=button(header,"X",S.danger,S.paper)
wrap(closeBtn).Size=UDim2.fromOffset(46,46)
wrap(closeBtn).AnchorPoint=Vector2.new(1,.5)
wrap(closeBtn).Position=UDim2.new(1,-6,.5,0)
radius(closeBtn,UDim.new(.5,0))
local body=new("ScrollingFrame",{Position=UDim2.fromOffset(12,68),Size=UDim2.new(1,-24,1,-80),BackgroundTransparency=1,BorderSizePixel=0,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),ScrollBarThickness=6},card)
new("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},body)

local panelTweens={}
local function stopPanel() for _,t in panelTweens do t:Cancel() end table.clear(panelTweens) end
local function ease(o,t,goal,style,dir)
 local tw=TweenService:Create(o,TweenInfo.new(t,style or Enum.EasingStyle.Quad,dir or Enum.EasingDirection.Out),goal)
 table.insert(panelTweens,tw)
 tw:Play()
 return tw
end
local function popIn()
 stopPanel()
 overlay.Visible=true
 if reduced() then overlay.BackgroundTransparency=.45 cardScale.Scale=1 shadowScale.Scale=1 return end
 overlay.BackgroundTransparency=1
 cardScale.Scale=.9
 shadowScale.Scale=.9
 ease(overlay,.2,{BackgroundTransparency=.45})
 ease(cardScale,.34,{Scale=1},Enum.EasingStyle.Back)
 ease(shadowScale,.34,{Scale=1},Enum.EasingStyle.Back)
end
local function popOut()
 stopPanel()
 if reduced() then overlay.Visible=false clear(body) return end
 ease(cardScale,.15,{Scale=.9},Enum.EasingStyle.Quad,Enum.EasingDirection.In)
 ease(shadowScale,.15,{Scale=.9},Enum.EasingStyle.Quad,Enum.EasingDirection.In)
 ease(overlay,.15,{BackgroundTransparency=1}).Completed:Connect(function(state)
  if state==Enum.PlaybackState.Completed then overlay.Visible=false clear(body) end
 end)
end
local function openPanel(name,build)
 ptitle.Text=name
 clear(body)
 build(body)
 popIn()
 if UIS.GamepadEnabled then GuiService.SelectedObject=closeBtn end
end
local function closePanel()
 popOut()
 if UIS.GamepadEnabled then GuiService.SelectedObject=play end
end
closeBtn.Activated:Connect(closePanel)

local function buildProfile(b)
 local p=latest and latest.profile
 if not p then label(b,"Loading your profile...",S.paper,20,UDim2.new(1,0,0,32)) return end
 label(b,"Level "..p.level,S.signal,32,UDim2.new(1,0,0,40))
 local bar=new("Frame",{Size=UDim2.new(1,0,0,22),BackgroundColor3=S.paper,BackgroundTransparency=.6,BorderSizePixel=0},b)
 corner(bar,11)
 local fill=new("Frame",{Size=UDim2.fromScale(math.clamp(p.into/p.needed,0,1),1),BackgroundColor3=S.mint,BorderSizePixel=0},bar)
 corner(fill,11) sheen(fill,11)
 label(b,p.into.." / "..p.needed.." XP to next level",S.paper,20,UDim2.new(1,0,0,28))
 label(b,"Total XP: "..p.xp,S.paper,20,UDim2.new(1,0,0,28))
 label(b,"Wins: "..p.wins.."   Rounds: "..p.rounds,S.paper,20,UDim2.new(1,0,0,28))
 label(b,"Best floors: "..p.best,S.paper,20,UDim2.new(1,0,0,28))
 label(b,"Streak: "..p.streak.."   Best streak: "..p.bestStreak,S.paper,20,UDim2.new(1,0,0,28))
 label(b,"INVENTORY",S.signal,22,UDim2.new(1,0,0,30))
 for _,u in UNLOCKS do
  local owned=(p.owned or {})[u.key]==true
  row(b,if owned then u.name.."  ✓ Owned" else u.name.."  -  Unlocks at level "..u.level,if owned then S.mint else S.grey,if owned then 0 else .25)
 end
end

local function buildSettings(b)
 local vol=button(b,"",S.action,S.paper)
 local function showVol() vol.Text="Volume: "..math.round(impact.volume*100).."%" end
 showVol()
 vol.Activated:Connect(function() impact.volumeStep() showVol() UISounds.refresh() end)
 local motion=button(b,"",S.action,S.paper)
 local function showMotion() motion.Text="Reduced motion: "..(if player:GetAttribute("ReducedMotion")==true then "On" else "Off") end
 showMotion()
 motion.Activated:Connect(function() player:SetAttribute("ReducedMotion",player:GetAttribute("ReducedMotion")~=true) showMotion() end)
 local tut=button(b,"Replay tutorial",S.action,S.paper) -- DA-106
 tut.Activated:Connect(function() player:SetAttribute("TutorialReplay",true) tut.Text="Tutorial on your next round" end)
 local tips=button(b,"Show tips again",S.action,S.paper)
 tips.Activated:Connect(function() player:SetAttribute("ResetHints",true) tips.Text="Tips will show again" end)
end

-- DA-135 boosts: plain words, live Roblox price, stock always shown; the prompt only opens from this panel and
-- never during a round the player is in. With no product id (purchases off) the button says Coming soon.
local BOOSTS={{key="Shield",name="Shield Floor",text="Pick one of your floors while building. It survives the first hit that would break it. One per round, and everyone sees it."}}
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
local function buildShop(b)
 label(b,"BOOSTS",S.signal,24,UDim2.new(1,0,0,30))
 local bs=latest and latest.boosts
 for _,k in BOOSTS do
  row(b,k.name.."  -  You have "..(bs and bs.stock[k.key] or 0),S.mint,0)
  local d=label(b,k.text,S.paper,16,UDim2.new(1,0,0,44))
  d.TextWrapped=true
  local id=bs and bs.products and bs.products[k.key]
  local buy=button(b,if id then "Loading price..." else "Coming soon",if id then S.signal else S.grey,S.ink,22)
  wrap(buy).Size=UDim2.new(1,0,0,44)
  if id then
   price(id,function(robux) if buy.Parent then buy.Text=("Buy 1 for R$ %d"):format(robux) end end)
   buy.Activated:Connect(function()
    if playing() then buy.Text="Buy between rounds" return end
    Market:PromptProductPurchase(player,id)
   end)
  else
   buy.Active=false
   buy.Selectable=false
  end
 end
 label(b,"COSMETICS  -  earn them by playing!",S.signal,22,UDim2.new(1,0,0,30))
 local p=latest and latest.profile
 for _,u in UNLOCKS do
  local owned=p~=nil and (p.owned or {})[u.key]==true
  row(b,u.name.."  -  "..(if owned then "✓ Owned" else "Earn at level "..u.level),if owned then S.mint else S.grey,if owned then 0 else .25)
 end
 for _,name in PLACEHOLDERS do
  row(b,name,S.paper,0)
  local soon=button(b,"Coming soon",S.grey,S.ink,22)
  wrap(soon).Size=UDim2.new(1,0,0,40)
  soon.Active=false
  soon.Selectable=false
 end
end

local style={ink="20344B",signal="FFC83D",paper="F5F0E6",action="3867B5",danger="E45C42",mint="48E6CE",pink="FF91CB",font=S.font,radius=S.radius}
local function hook(name,b)
 local mod=F:FindFirstChild(name)
 if mod and mod:IsA("ModuleScript") then
  local ok,err=pcall(function() require(mod)(b,style,signal,getState) end)
  if ok then return end
  warn("MainMenu "..name.." failed: "..tostring(err))
  clear(b)
 end
 label(b,"Coming soon",S.paper,28,UDim2.new(1,0,0,40))
end

-- Tiles {title, glyph, background, text colour, action}
local tiles={
 {"PARTY","139272952691611",S.pink,S.ink,function() openPanel("PARTY",function(b) hook("PartyPanel",b) end) end},
 {"DAILY SPIN","127392022150487",S.mint,S.ink,function() openPanel("DAILY SPIN",function(b) hook("SpinPanel",b) end) end},
 {"SHOP","73178258437264",S.danger,S.paper,function() openPanel("SHOP",buildShop) end},
 {"PROFILE","100484131653578",S.action,S.paper,function() openPanel("PROFILE",buildProfile) end},
 {"SETTINGS","100736707386041",S.ink,S.paper,function() openPanel("SETTINGS",buildSettings) end},
} -- DA-089 icon images (Haz-made set, uploaded for this game)
for i,t in tiles do
 local b=button(grid,"",t[3],t[4],28)
 b.Name=t[1]
 wrap(b).LayoutOrder=i
 radius(b,UDim.new(0,20))
 local icon=new("ImageLabel",{Name="Icon",AnchorPoint=Vector2.new(.5,0),Position=UDim2.fromScale(.5,.05),Size=UDim2.fromScale(.56,.56),BackgroundTransparency=1,Image="rbxassetid://"..t[2],ScaleType=Enum.ScaleType.Fit,ZIndex=3},b)
 new("UIAspectRatioConstraint",{AspectRatio=1,AspectType=Enum.AspectType.FitWithinMaxSize},icon)
 local n=label(b,t[1],t[4],22,UDim2.new(.92,0,.26,0))
 n.Position=UDim2.fromScale(.04,.64)
 n.ZIndex=3
 b.Activated:Connect(t[5])
end
task.defer(layoutGrid)

local queued=false
play.Name="Play"
play.Activated:Connect(function()
 if not queued then queued=true signal:FireServer("Play",0) end
 hideMenu()
end)
menuBtn.Activated:Connect(showMenu)

signal:FireServer("Sync",0) -- ask for the private profile copy right away
applyMotion()
UISounds.music(true) -- the menu is visible on join
backdropLive.start()
hud(false)
if UIS.GamepadEnabled then GuiService.SelectedObject=play end
