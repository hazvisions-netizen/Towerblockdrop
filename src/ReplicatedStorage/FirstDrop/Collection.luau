-- Private collection. Only the server can confirm changes.
local remote=script.Parent:WaitForChild("Equip")
return function(gui,tile,style)
 local panel=Instance.new("Frame",gui)
 panel.Name="Collection"
 panel.AnchorPoint=Vector2.new(.5,.5)
 panel.Position=UDim2.fromScale(.5,.5)
 panel.Size=UDim2.new(.92,0,0,250)
 Instance.new("UISizeConstraint",panel).MaxSize=Vector2.new(355,250)
 panel.BackgroundColor3=Color3.fromHex(style.ink)
 Instance.new("UICorner",panel)
 panel.Visible=false
 panel.ZIndex=10
 local profile,buttons,last=nil,{},0
 local function row(text,i,action)
  local b=tile(panel,text,style.paper,style.ink,17,action)
  b.ZIndex=11
  b.Size=UDim2.new(1,-12,0,44)
  b.Position=UDim2.fromOffset(6,5+i*49)
  return b
 end
 local title=row("MY GEAR    ×",0,function() panel.Visible=false end)
 title.BackgroundColor3=Color3.fromHex(style.signal)
 local daily,index,challenge,selected=nil,1,nil,nil
 local function refresh()
  local entry=daily and daily[index]
  selected=entry and entry.id
  if not entry then challenge.Text="Earn gear by levelling up" return end
  local label=if entry.claimed then "Done" elseif entry.done then "Claim +"..entry.rewardXP.." XP" else entry.progress.."/"..entry.goal
  challenge.Text=entry.text.." • "..label
 end
 challenge=row("Earn gear by levelling up",4,function()
  local entry=daily and daily[index]
  if not entry then return end
  if entry.done and not entry.claimed and os.clock()>=last then
   last=os.clock()+1.1
   script.Parent.Signal:FireServer("Claim:"..entry.id,0)
  end
 end)
 challenge.Size=UDim2.new(1,-64,0,44)
 local nextButton=row("›",4,function()
  if not daily or #daily==0 then return end
  index=index%#daily+1
  refresh()
 end)
 nextButton.Size=UDim2.fromOffset(46,44)
 nextButton.Position=UDim2.new(1,-52,0,201)
 local function paint()
  for key,item in buttons do
   local active=profile.equipped[key]
   item.button.Text=item.label.."   •   "..(if not profile.owned[key] then "LV "..item.level.." LOCKED" elseif active then "ON / REMOVE" else "EQUIP")
   item.button.BackgroundColor3=Color3.fromHex(if active then style.mint else style.paper)
  end
 end
 for i,key in {"Badge","Trim","Burst"} do
  local b=row(key,i,function()
   if not profile.owned[key] or os.clock()<last then return end
   last=os.clock()+1.1
   remote:FireServer(key,not profile.equipped[key])
  end)
  buttons[key]={button=b,level=i+1,label=({"◆ Nameplate","▰ Mint bay","✦ Candy burst"})[i]}
 end
 local open=tile(gui,"GEAR",style.signal,style.ink,17,function()
  panel.Visible=not panel.Visible
  if panel.Visible then require(script.Parent.Hints).dismiss() end
 end)
 open.Size=UDim2.fromOffset(102,50)
 open.UICorner.CornerRadius=UDim.new(.5,0)
 open.Text="◆ GEAR"
 local edge=Instance.new("UIStroke",open)
 edge.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
 edge.Thickness=3
 edge.Color=Color3.fromHex(style.ink)
 open.Visible=false
 remote.OnClientEvent:Connect(function(p)
  if p then profile=p paint() else challenge.Text="Could not equip • Try again" end
 end)
 return function(s,compact)
  open.Visible=s.phase=="BUILDING" and (gui.Build.Visible or panel.Visible) and s.profile~=nil and s.profile.owned~=nil
  if not open.Visible then panel.Visible=false return end
  open.Position=UDim2.new(1,-114,0,12)
  local list=s.challenges and s.challenges.list
  if list~=daily then
   daily=list
   index=1
   for i,entry in daily or {} do
    if entry.id==selected then index=i break end
   end
   refresh()
  end
  if profile~=s.profile then
   profile=s.profile
   paint()
   refresh()
  end
 end
end
