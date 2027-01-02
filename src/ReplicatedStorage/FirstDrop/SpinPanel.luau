-- The server owns the daily claim and picks the segment. Match Spin.SEGMENTS.
local U,S=require(script.Parent.UIKit),require(script.Parent.Style)
local impact=require(script.Parent.Impact)
local xp,weight={10,15,20,25,30,50},{30,25,20,13,8,4}
local hex=Color3.fromHex
local palette={S.yellow,hex("26D86C"),hex("159AFF"),hex("9348FC"),hex("FC3259"),S.hot[1]}
local at=UDim2.fromScale
local function disc(p,x,y,d,c)
 local a=U.new("Frame",p,"Disc")
 a.AnchorPoint=Vector2.one*.5
 a.Position=at(x,y)
 a.Size=at(d,d)
 a.BackgroundColor3=c
 a.BackgroundTransparency=0
 Instance.new("UICorner",a).CornerRadius=UDim.new(1,0)
 return a
end
return function(body,M,signal,getState)
 local cx,cy=.266,.582
 M.rays(body,cx,cy,321)
 local rim=disc(body,cx,cy,1,S.hot[3])
 rim.Size=UDim2.fromOffset(254,254)
 local wheel=disc(rim,.5,.5,.963,S.yellow)
 Instance.new("UIStroke",rim).Thickness=3
 disc(wheel,.5,.5,.917,S.black)
 for deg=0,357,3 do
  local a=math.rad(deg)
  local ray=U.new("Frame",wheel,"Wedge")
  ray.AnchorPoint=Vector2.one*.5
  ray.Rotation=deg
  ray.Position=at(.5+.216*math.sin(a),.5-.216*math.cos(a))
  ray.Size=at(.029,.432)
  ray.BackgroundTransparency=0
  ray.BackgroundColor3=palette[((deg+30)%360)//60+1]
 end
 local odds=U.plate(body,"Odds",S.dark,4)
 odds.Position=at(.511,.198)
 odds.Size=at(.47,.3)
 local bulbs,labels={},{}
 for i,value in xp do
  local a=math.rad((i-1)*60)
  local label=U.text(wheel,"XP","+"..value,.5+.287*math.sin(a),.5-.287*math.cos(a),.29,.23,38,S.white,true)
  labels[i]=label
  for j=0,3 do
   local t=a+math.rad(j*15)
   table.insert(bulbs,disc(rim,.5+.45*math.sin(t),.5-.45*math.cos(t),.049,S.white))
  end
  local x=.203+(i-1)%3*.291
  local y=.491+(i-1)//3*.29
  U.text(odds.Face,"Odds",value.." XP  "..weight[i].."%",x,y,.285,.29,21,S.white)
 end
 local hub=disc(rim,.5,.5,.205,S.black)
 disc(hub,.5,.5,.84,S.yellow)
 U.text(hub,"XP","XP",.5,.46,1,1,24,S.black)
 local pointer=U.text(rim,"Pointer","▼",.5,.058,.24,.2,49,S.red)
 Instance.new("UIStroke",pointer).Thickness=3
 U.text(odds.Face,"OddsTitle","DAILY ODDS",.5,.171,.93,.39,24,S.yellow)
 local status=U.text(body,"Status","",.735,.895,.49,.129,24,S.yellow,true)
 local button,title=M.button(body,"Spin","",.742,.676,.441,.284,nil,true)
 title.TextSize=64
 local previous=-1
 local chase=game.RunService.Heartbeat:Connect(function()
  local n=if impact.reduced then 0 else math.floor(os.clock()*11)%6
  if n==previous then return end
  previous=n
  for i,v in bulbs do v.BackgroundColor3=if i%6==n then S.hot[1] else S.white end
 end)
 local last=0
 wheel:GetPropertyChangedSignal("Rotation"):Connect(function()
  for _,label in labels do label.Rotation=-wheel.Rotation end
  local tick=math.floor((wheel.Rotation+30)/60)
  if last==tick or impact.reduced then return end
  last=tick
  U.cue("press")
  U.pop(pointer,1.16)
 end)
 local pending,tween,won=false,nil,false
 local function update(p)
  if pending or (won and p and not p.spinReadyDay) then return end
  won=false
  button.Interactable=p and p.spinReadyDay==workspace:GetServerTimeNow()//86400 or false
  title.Text=if button.Interactable then "SPIN!" elseif p then "SPUN TODAY" else "LOADING…"
  title.TextSize=if button.Interactable then 67 else 42
  U.paint(button.Cap,if button.Interactable then S.hot else S.dark)
  status.Text=if button.Interactable then "One free spin each day" elseif p then "Come back tomorrow!" else ""
 end
 update(getState() and getState().profile)
 button.Activated:Connect(function()
  if pending or not button.Interactable then return end
  pending=true
  button.Interactable=false
  title.TextSize=44
  title.Text="SPINNING…"
  signal:FireServer("Spin",0)
  task.delay(10,function()
   if pending and body.Parent and not tween then pending=false update(getState().profile) end
  end)
 end)
 local reply=script.Parent.MenuReply.OnClientEvent:Connect(function(msg)
  if not pending or msg.spin==nil then return end
  local r=msg.spin
  if not r then
   pending=false
   update(getState().profile)
   status.Text="Unavailable. Try again."
   return
  end
  local goal=1080+(-(r.segment-1)*60)%360
  local function finish()
   if not body.Parent then return end
   tween=nil
   pending=false
   won=true
   title.Text="SPUN TODAY"
   U.paint(button.Cap,S.dark)
   if not r.already then
    U.cue("ready")
    if not impact.reduced then
     U.burst(button.Cap.Face)
     for i=1,32 do
      local a=math.pi*i/16
      local v=M.box(rim,.5,.5,.031,.066,palette[i%6+1])
      U.tween(v,.74,{Position=at(.5+.75*math.cos(a),.5+.69*math.sin(a)),Rotation=360+i*31,BackgroundTransparency=1})
      game.Debris:AddItem(v,.8)
     end
    end
   end
   status.Text=if r.already then "Come back tomorrow!" else "+"..r.xp.." XP!"
   status.TextColor3=S.yellow
   status.TextSize=if r.already then 24 else 38
   U.pop(status,1.24)
  end
  if impact.reduced then wheel.Rotation=goal finish() else
   tween=U.tween(wheel,3,{Rotation=goal},Enum.EasingStyle.Quart)
   tween.Completed:Once(function(state) if state==Enum.PlaybackState.Completed then finish() end end)
  end
 end)
 body.Destroying:Connect(function()
  chase:Disconnect()
  reply:Disconnect()
  if tween then tween:Cancel() end
 end)
 return update
end
