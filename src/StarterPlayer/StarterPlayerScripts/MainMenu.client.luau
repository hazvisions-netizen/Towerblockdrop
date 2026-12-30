-- DA-073 main menu (client). Shows on join; PLAY queues you for the next round. Works before any Signal state arrives.
-- Panels: Profile, Settings and Shop are built here; Party and Daily Spin load FirstDrop.PartyPanel and SpinPanel.
local Players=game:GetService("Players")
local TweenService=game:GetService("TweenService")
local GuiService=game:GetService("GuiService")
local UIS=game:GetService("UserInputService")
local player=Players.LocalPlayer
local F=game:GetService("ReplicatedStorage"):WaitForChild("FirstDrop")
local signal=F:WaitForChild("Signal")
local impact=require(F:WaitForChild("Impact"))

local S={
 ink=Color3.fromHex("20344B"),signal=Color3.fromHex("FFC83D"),paper=Color3.fromHex("F5F0E6"),
 action=Color3.fromHex("3867B5"),danger=Color3.fromHex("E45C42"),mint=Color3.fromHex("48E6CE"),
 pink=Color3.fromHex("FF91CB"),sky=Color3.fromHex("6EC6FF"),grey=Color3.fromHex("AEB8C0"),
 font=Enum.Font.FredokaOne,radius=10,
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
local function label(parent,text,col,max,size)
 local l=new("TextLabel",{BackgroundTransparency=1,Font=S.font,Text=text,TextColor3=col,TextScaled=true,Size=size or UDim2.new(1,0,0,30)},parent)
 cap(l,max or 20)
 return l
end
local function button(parent,text,bg,fg,max)
 local b=new("TextButton",{BackgroundColor3=bg,TextColor3=fg,Font=S.font,Text=text,TextScaled=true,AutoButtonColor=false,Selectable=true,Size=UDim2.new(1,0,0,52)},parent)
 corner(b,16) stroke(b) cap(b,max or 28)
 local sc=new("UIScale",{},b)
 b.MouseButton1Down:Connect(function() tween(sc,.08,{Scale=.95}) end)
 b.MouseButton1Up:Connect(function() tween(sc,.12,{Scale=1}) end)
 b.MouseLeave:Connect(function() tween(sc,.12,{Scale=1}) end)
 return b
end
local function clear(f)
 for _,c in f:GetChildren() do if not c:IsA("UIListLayout") then c:Destroy() end end
end
local function row(parent,text,bg,alpha)
 local f=new("Frame",{Size=UDim2.new(1,0,0,44),BackgroundColor3=bg,BackgroundTransparency=alpha or 0,BorderSizePixel=0},parent)
 corner(f)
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
 end
 latest=s
end)
local function getState() return latest end

local gui=new("ScreenGui",{Name="MainMenu",ResetOnSpawn=false,IgnoreGuiInset=true,ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets,DisplayOrder=20,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},player:WaitForChild("PlayerGui"))
local hub=new("CanvasGroup",{Name="Hub",Size=UDim2.fromScale(1,1),BackgroundTransparency=1},gui)
local backdrop=new("Frame",{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=.04,BorderSizePixel=0},hub)
new("UIGradient",{Rotation=90,Color=ColorSequence.new(S.sky,S.mint)},backdrop)

-- Looping tweens pause while ReducedMotion is on
local loops={}
local function loop(o,t,goal)
 local tw=TweenService:Create(o,TweenInfo.new(t,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),goal)
 tw:Play()
 table.insert(loops,tw)
end
local function applyMotion()
 local still=player:GetAttribute("ReducedMotion")==true
 for _,tw in loops do if still then tw:Pause() else tw:Play() end end
end
player:GetAttributeChangedSignal("ReducedMotion"):Connect(applyMotion)

-- Floating chunky shapes {x, y, size, colour, circle}
for i,d in {{.12,.18,44,S.pink,true},{.86,.2,56,S.signal,false},{.18,.8,64,S.mint,false},{.88,.72,36,S.action,true},{.5,.92,48,S.danger,false},{.06,.5,28,S.signal,true}} do
 local f=new("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(d[1],d[2]),Size=UDim2.fromOffset(d[3],d[3]),BackgroundColor3=d[4],BackgroundTransparency=.3,BorderSizePixel=0,Rotation=i*13},backdrop)
 new("UICorner",{CornerRadius=if d[5] then UDim.new(.5,0) else UDim.new(0,8)},f)
 loop(f,5+i,{Position=UDim2.fromScale(d[1]+.03,d[2]-.04)})
end

local title=new("TextLabel",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.15),Size=UDim2.new(.92,0,0,96),BackgroundTransparency=1,Font=S.font,Text="DROP ANYTHING!",TextColor3=S.signal,TextScaled=true,Rotation=-4},hub)
textStroke(title,4)
cap(title,64)
loop(title,1.6,{Position=UDim2.new(.5,0,.15,-12)})

local column=new("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.62),Size=UDim2.new(.92,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1},hub)
new("UISizeConstraint",{MaxSize=Vector2.new(560,math.huge)},column)
new("UIListLayout",{Padding=UDim.new(0,14),HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder},column)

local play=button(column,"▶  PLAY",S.signal,S.ink,44)
play.Size=UDim2.new(.7,0,0,76)
play.LayoutOrder=1
new("UISizeConstraint",{MinSize=Vector2.new(0,72),MaxSize=Vector2.new(440,100)},play)

-- Tile grid: 3 columns landscape, 2 portrait
local grid=new("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=2},column)
local gl=new("UIGridLayout",{CellSize=UDim2.fromOffset(100,100),CellPadding=UDim2.fromOffset(12,12),FillDirectionMaxCells=3,HorizontalAlignment=Enum.HorizontalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder},grid)
local function layoutGrid()
 local w=grid.AbsoluteSize.X
 if w<=0 then return end
 local cols=if gui.AbsoluteSize.X>gui.AbsoluteSize.Y then 3 else 2
 local cw=math.floor((w-12*(cols-1))/cols)
 gl.FillDirectionMaxCells=cols
 gl.CellSize=UDim2.fromOffset(cw,math.max(64,math.floor(cw/1.6)))
end
grid:GetPropertyChangedSignal("AbsoluteSize"):Connect(layoutGrid)
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layoutGrid)

-- MENU pill to come back, top-left inside the safe area
local menuBtn=button(gui,"☰ MENU",S.signal,S.ink,24)
menuBtn.Size=UDim2.fromOffset(120,56)
menuBtn.Position=UDim2.fromOffset(12,12)
menuBtn.Visible=false
menuBtn:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(0,28)

local fade
local function fadeHub(goal,t)
 if fade then fade:Cancel() end
 fade=tween(hub,t,{GroupTransparency=goal})
 return fade
end
local function showMenu()
 menuBtn.Visible=false
 hub.Visible=true
 hub.Interactable=true
 hub.GroupTransparency=1
 fadeHub(0,.25)
 if UIS.GamepadEnabled then GuiService.SelectedObject=play end
end
local function hideMenu()
 hub.Interactable=false
 menuBtn.Visible=true
 fadeHub(1,.2).Completed:Connect(function() if not hub.Interactable then hub.Visible=false end end)
end

-- Modal panel
local overlay=new("Frame",{Name="Panel",Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=.45,Visible=false,Active=true,BorderSizePixel=0},gui)
local card=new("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),Size=UDim2.fromScale(.9,.86),BackgroundColor3=S.ink,BorderSizePixel=0},overlay)
new("UISizeConstraint",{MaxSize=Vector2.new(420,520)},card)
corner(card,18) stroke(card)
local header=new("Frame",{Size=UDim2.new(1,0,0,56),BackgroundColor3=S.signal,BorderSizePixel=0},card)
corner(header,18)
local ptitle=label(header,"",S.ink,28,UDim2.new(1,-84,1,-12))
ptitle.Position=UDim2.fromOffset(16,6)
ptitle.TextXAlignment=Enum.TextXAlignment.Left
local closeBtn=button(header,"X",S.danger,S.paper)
closeBtn.Size=UDim2.fromOffset(48,48)
closeBtn.AnchorPoint=Vector2.new(1,.5)
closeBtn.Position=UDim2.new(1,-4,.5,0)
local body=new("ScrollingFrame",{Position=UDim2.fromOffset(12,68),Size=UDim2.new(1,-24,1,-80),BackgroundTransparency=1,BorderSizePixel=0,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),ScrollBarThickness=6},card)
new("UIListLayout",{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder,HorizontalAlignment=Enum.HorizontalAlignment.Center},body)

local function openPanel(name,build)
 ptitle.Text=name
 clear(body)
 build(body)
 overlay.Visible=true
 if UIS.GamepadEnabled then GuiService.SelectedObject=closeBtn end
end
local function closePanel()
 overlay.Visible=false
 clear(body)
 if UIS.GamepadEnabled then GuiService.SelectedObject=play end
end
closeBtn.Activated:Connect(closePanel)

local function buildProfile(b)
 local p=latest and latest.profile
 if not p then label(b,"Loading your profile...",S.paper,20,UDim2.new(1,0,0,32)) return end
 label(b,"Level "..p.level,S.signal,32,UDim2.new(1,0,0,40))
 local bar=new("Frame",{Size=UDim2.new(1,0,0,22),BackgroundColor3=S.paper,BackgroundTransparency=.6,BorderSizePixel=0},b)
 corner(bar,11)
 corner(new("Frame",{Size=UDim2.fromScale(math.clamp(p.into/p.needed,0,1),1),BackgroundColor3=S.mint,BorderSizePixel=0},bar),11)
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
 vol.Activated:Connect(function() impact.volumeStep() showVol() end)
 local motion=button(b,"",S.action,S.paper)
 local function showMotion() motion.Text="Reduced motion: "..(if player:GetAttribute("ReducedMotion")==true then "On" else "Off") end
 showMotion()
 motion.Activated:Connect(function() player:SetAttribute("ReducedMotion",player:GetAttribute("ReducedMotion")~=true) showMotion() end)
 local tips=button(b,"Show tips again",S.action,S.paper)
 tips.Activated:Connect(function() player:SetAttribute("ResetHints",true) tips.Text="Tips will show again" end)
end

local function buildShop(b)
 label(b,"Cosmetics only. Earn them by playing!",S.paper,20,UDim2.new(1,0,0,30))
 local p=latest and latest.profile
 for _,u in UNLOCKS do
  local owned=p~=nil and (p.owned or {})[u.key]==true
  row(b,u.name.."  -  "..(if owned then "✓ Owned" else "Earn at level "..u.level),if owned then S.mint else S.grey,if owned then 0 else .25)
 end
 for _,name in PLACEHOLDERS do
  row(b,name,S.paper,0)
  local soon=button(b,"Coming soon",S.grey,S.ink,22)
  soon.Size=UDim2.new(1,0,0,40)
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
 {"PARTY","★",S.pink,S.ink,function() openPanel("PARTY",function(b) hook("PartyPanel",b) end) end},
 {"DAILY SPIN","●",S.mint,S.ink,function() openPanel("DAILY SPIN",function(b) hook("SpinPanel",b) end) end},
 {"SHOP","◆",S.danger,S.paper,function() openPanel("SHOP",buildShop) end},
 {"PROFILE","♥",S.action,S.paper,function() openPanel("PROFILE",buildProfile) end},
 {"SETTINGS","⚙",S.ink,S.paper,function() openPanel("SETTINGS",buildSettings) end},
}
for i,t in tiles do
 local b=button(grid,"",t[3],t[4],28)
 b.Name=t[1]
 b.LayoutOrder=i
 local g=label(b,t[2],t[4],40,UDim2.new(1,0,.5,0))
 g.Position=UDim2.fromScale(0,.06)
 local n=label(b,t[1],t[4],22,UDim2.new(.92,0,.26,0))
 n.Position=UDim2.fromScale(.04,.64)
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
if UIS.GamepadEnabled then GuiService.SelectedObject=play end
