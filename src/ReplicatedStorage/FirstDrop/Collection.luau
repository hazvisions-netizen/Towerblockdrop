-- Private collection. Only the server can confirm changes.
local F=script.Parent
local remote=F:WaitForChild("Equip")
local U,S=require(F.UIKit),require(F.Style)
local offset=UDim2.fromOffset
return function(gui)
 local panel=U.plate(gui,"Collection",S.dark,5)
 panel.AnchorPoint=Vector2.one*.5
 panel.Position=UDim2.fromScale(.5,.5)
 panel.Size=offset(434,260)
 panel.Visible=false
 panel.ZIndex=10
 local zoom=Instance.new("UIScale",panel)
 local profile,buttons,last=nil,{},0
 local function row(text,i,action)
  local b,face=U.button(panel.Face,text,action)
  b.Position=offset(69-i*10,4+i*50)
  b.Size=offset(345,46)
  return b,face
 end
 U.text(panel.Face,"Title","MY GEAR",.33,.096,.38,.16,32,S.yellow,true)
 local close,cap=row("Close",0,function() panel.Visible=false end)
 close.Size=offset(52,44)
 close.Position=offset(362,4)
 U.text(cap,"Close","X",.5,.45,1,1,25,S.red)
 local daily,index,challenge,selected=nil,1,nil,nil
 local fill
 local function refresh()
  local entry=daily and daily[index]
  selected=entry and entry.id
  if not entry then challenge.Text="Earn gear by levelling up" fill.Size=UDim2.new() return end
  local label=if entry.claimed then "DONE" elseif entry.done then "CLAIM +"..entry.rewardXP.." XP" else entry.progress.."/"..entry.goal
  challenge.Text=entry.text.."   •   "..label
  challenge.TextColor3=if entry.done then S.green else S.white
  fill.Size=UDim2.fromScale(math.clamp(entry.progress/entry.goal,0,1),1)
 end
 local claim,taskFace=row("Daily",4,function()
  local entry=daily and daily[index]
  if not entry then return end
  if entry.done and not entry.claimed and os.clock()>=last then
   last=os.clock()+1.1
   script.Parent.Signal:FireServer("Claim:"..entry.id,0)
  end
 end)
 claim.Size=offset(290,46)
 challenge=U.caption(taskFace,"Challenge","",.5,.35,.9,.64,16)
 fill=U.progress(taskFace,.06,.68,.86,.16)
 local nextButton,more=row("Next",4,function()
  if not daily or #daily==0 then return end
  index=index%#daily+1
  refresh()
 end)
 nextButton.Size=offset(46,46)
 nextButton.Position=offset(328,204)
 U.text(more,"Arrow","›",.5,.4,1,1,34,S.yellow)
 local function paint()
  for key,item in buttons do
   local active=profile.equipped[key]
   item.lock.Visible=not profile.owned[key]
   item.status.Text=if not profile.owned[key] then "LV "..item.level elseif active then "ON" else "EQUIP"
   item.status.TextColor3=if active then S.green elseif profile.owned[key] then S.yellow else S.grey
  end
 end
 for i,key in {"Badge","Trim","Burst"} do
  local _,face=row(key,i,function()
   if not profile.owned[key] or os.clock()<last then return end
   last=os.clock()+1.1
   remote:FireServer(key,not profile.equipped[key])
  end)
  U.gearIcon(face,i)
  U.text(face,"NameTag",({"Nameplate","Mint bay","Candy burst"})[i],.426,.455,.46,1,21).TextXAlignment=Enum.TextXAlignment.Left
  buttons[key]={level=i+1,lock=U.icon(face,S.icon.lock,.726,.5,20),status=U.text(face,"State","",.836,.46,.24,1,18)}
 end
 local open,face=U.button(gui,"GEAR",function()
  panel.Visible=not panel.Visible
  if panel.Visible then U.enter(panel.Face) require(F.Hints).dismiss() end
 end)
 open.Size=UDim2.fromOffset(60,45)
 U.text(face,"Title","GEAR",.5,.5,1,1,S.size.label)
 open.Visible=false
 remote.OnClientEvent:Connect(function(p)
  if p then profile=p paint() else challenge.Text="Could not equip • Try again" end
 end)
 return function(s,mine)
  open.Visible=s.phase=="BUILDING" and mine~=nil and not mine.ready and s.profile~=nil and s.profile.owned~=nil
  if not open.Visible then panel.Visible=false return end
  open.Position=UDim2.new(1,-163,0,4)
  zoom.Scale=math.clamp(gui.AbsoluteSize.Y/322,1,1.55)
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
