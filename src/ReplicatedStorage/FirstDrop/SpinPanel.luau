-- The server owns the daily claim and picks the segment. Match Spin.SEGMENTS.
local U,S=require(script.Parent.UIKit),require(script.Parent.Style)
local impact=require(script.Parent.Impact)
local xp,weight={10,15,20,25,30,50},{30,25,20,13,8,4}
local palette={S.yellow,S.red,S.white,S.green,S.grey,S.hot[1]}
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
 local wheel=disc(body,.217,.488,1,S.yellow)
 wheel.Size=UDim2.fromOffset(199,199)
 Instance.new("UIStroke",wheel).Color=S.black
 disc(wheel,.5,.5,.94,S.black)
 for deg=0,357,3 do
  local a=math.rad(deg)
  local ray=U.new("Frame",wheel,"Wedge")
  ray.AnchorPoint=Vector2.one*.5
  ray.Rotation=deg
  ray.Position=at(.5+.22*math.sin(a),.5-.22*math.cos(a))
  ray.Size=at(.03,.44)
  ray.BackgroundTransparency=0
  ray.BackgroundColor3=palette[((deg+30)%360)//60+1]
 end
 for i,value in xp do
  local a=math.rad((i-1)*60)
  local label=U.text(wheel,"XP","+"..value,.5+.289*math.sin(a),.5-.289*math.cos(a),.25,.16,21,S.black)
  label.Rotation=(i-1)*60
  for j=0,1 do
   local t=a+math.rad(j*30)
   disc(wheel,.5+.471*math.sin(t),.5-.471*math.cos(t),.035,S.white)
  end
  local x=.544+(i-1)%3*.165
  local y=.241+(i-1)//3*.173
  U.text(body,"Odds",value.." XP  "..weight[i].."%",x,y,.167,.144,15,S.white)
 end
 local hub=disc(body,.217,.488,1,S.black)
 hub.Size=UDim2.fromOffset(55,55)
 U.text(hub,"XP","XP",.5,.46,1,1,23,S.yellow)
 local pointer=U.text(body,"Pointer","▼",.217,.016,.13,.2,35,S.red)
 Instance.new("UIStroke",pointer).Color=S.black
 U.text(body,"OddsTitle","DAILY ODDS",.706,.068,.53,.22,26,S.yellow)
 local status=U.text(body,"Status","",.706,.568,.56,.163,18)
 local button,title=M.button(body,"Spin","",.697,.807,.411,.267)
 local pending,tween,won=false,nil,false
 local function update(p)
  if pending or (won and p and not p.spinReadyDay) then return end
  won=false
  button.Interactable=p and p.spinReadyDay==workspace:GetServerTimeNow()//86400 or false
  title.Text=if button.Interactable then "SPIN!" elseif p then "SPUN TODAY" else "LOADING…"
  title.TextColor3=if button.Interactable then S.yellow else S.grey
  status.Text=if button.Interactable then "One free spin each day" elseif p then "Come back tomorrow!" else ""
 end
 update(getState() and getState().profile)
 button.Activated:Connect(function()
  if pending or not button.Interactable then return end
  pending=true
  button.Interactable=false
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
   title.TextColor3=S.grey
   status.Text=if r.already then "Come back tomorrow!" else "+"..r.xp.." XP!"
   status.TextColor3=S.yellow
   U.pop(status,1.24)
  end
  if impact.reduced then wheel.Rotation=goal finish() else
   tween=U.tween(wheel,3,{Rotation=goal},Enum.EasingStyle.Quart)
   tween.Completed:Once(finish)
  end
 end)
 body.Destroying:Connect(function()
  reply:Disconnect()
  if tween then tween:Cancel() end
 end)
 return update
end
