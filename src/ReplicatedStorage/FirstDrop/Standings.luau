-- Copy before sorting. The original order drives bay navigation.
local F=script.Parent
local U,S=require(F.UIKit),require(F.Style)
local impact=require(F.Impact)
local offset,scale=UDim2.fromOffset,UDim2.fromScale
local function row(p,i,small)
 local bar=U.plate(p,"Place"..i,S.dark,2)
 local f=bar.Face
 local rank=U.text(f,"Rank","",.105,.46,.16,1,if small then 16 else 26,S.yellow)
 local crown=U.icon(f,S.icon.crown,.108,.46,24)
 local name=U.caption(f,"Player","",.405,.46,.43,1,if small then 16 else 20)
 name.TextXAlignment=Enum.TextXAlignment.Left
 local floors=U.text(f,"Floors","",.797,.46,.39,1,if small then 16 else 19)
 if small then rank.Position=scale(.16,.46) name.Position=scale(.49,.46) floors.Position=scale(.85,.46) end
 return bar,function(r,mine,place)
  local out=not small and r.hit.alive==0
  local leader=not small and r.rank==1 and r.hit.alive>0
  U.paint(bar,if mine and not out then S.selected elseif leader then S.hot else S.dark)
  rank.Visible=not leader and place~=nil
  if small then name.Position=scale(if place then .49 else .38,.46) name.Size=scale(if place then .46 else .64,1) end
  crown.Visible=leader
  rank.Text=if small then "#"..(place or "") elseif r.hit.alive==0 then "–" else place
  name.Text=if mine and out then "YOU • OUT" elseif mine then "YOU" else r.name
  local n=if small then #r.stack else r.hit.alive
  floors.Text=if small then tostring(n) else n..(if n==1 then " FLOOR" else " FLOORS")
  rank.TextColor3=if out then S.white elseif mine then S.black else S.yellow
  name.TextColor3=if (mine and not out) or leader then S.black else S.white
  floors.TextColor3=name.TextColor3
 end
end

local function results(gui)
 local body=U.new("Frame",gui,"Results")
 body.Visible=false
 local zoom=Instance.new("UIScale",body)
 local hero=U.plate(body,"Headline",S.hot,4)
 local f=hero.Face
 U.tape(f,false,4)
 U.tape(f,true,4)
 local headline=U.text(f,"Verdict","",.51,.34,.9,.6,44,S.white,true)
 headline.UIStroke.Thickness=3
 local badge=U.icon(f,S.icon.crown,.153,.36,47)
 local winner=U.caption(f,"Names","",.49,.741,.85,.353,24,S.black)
 local lines={}
 for i=1,4 do lines[i]={row(body,i,false)} end
 local close=U.plate(body,"Close",S.dark,1)
 local note=U.text(close.Face,"Reason","",.5,.46,1,1,15,S.yellow)
 local xp=U.plate(body,"Progress",S.dark,2)
 local level=U.text(xp.Face,"Level","",.255,.32,.48,.6,22)
 local gain=U.text(xp.Face,"Gain","",.76,.32,.45,.6,23,S.green)
 local fill=U.progress(xp.Face,.06,.65,.86,.21)
 local nextUp=U.plate(body,"Next",S.dark,2)
 local nextText=U.text(nextUp.Face,"Timer","",.52,.46,1,1,17,S.yellow)
 local best=U.text(nextUp.Face,"Best","NEW BEST",.232,.46,.45,1,16,S.green)
 local last,ordered,why
 return function(s,mine,secs)
  local active=s.phase=="RESULTS" and s.confirmed==true
  body.Visible=active
  if not active then last=nil return end
  local age=math.max(0,workspace:GetServerTimeNow()-s.start)
  local fresh=last~=s.round
  if fresh then
   last=s.round
   ordered=table.clone(s.rows)
   table.sort(ordered,function(a,b)
    if a.rank~=b.rank then return a.rank<b.rank end
    return a.plot<b.plot
   end)
   local first=ordered[1]
   local won=first and first.hit.alive>0
   local names={}
   for _,r in ordered do if r.rank==1 and won then table.insert(names,r.name) end end
   local personal=won and mine and mine.rank==1
   U.paint(hero,if personal then S.selected elseif won then S.hot else S.dark)
   headline.Text=if not won then "NO SURVIVORS" elseif personal then (if #names>1 then "YOU TIED!" else "YOU WIN!") elseif #names>1 then #names.." WAY TIE!" else "WINNER!"
   badge.Visible=won and (personal or #names==1) or false
   headline.Position=scale(if badge.Visible then .58 else .505,.36)
   winner.TextColor3=if won then S.black else S.white
   winner.Text=if won then table.concat(names," + ") else "ALL TOWERS DOWN"
   if personal and age<.5 and not impact.reduced then
    U.pop(badge,1.65)
    for i=1,16 do
     local bit=U.new("Frame",f,"Confetti")
     bit.BackgroundColor3=({S.yellow,S.white,S.hot[1]})[1+i%3]
     bit.BackgroundTransparency=0
     bit.Size=offset(5,10)
     bit.Position=scale(.15,.35)
     U.tween(bit,.55,{Position=scale(i/14,(i%5)*.32-.18),Rotation=i*75,BackgroundTransparency=1})
     game.Debris:AddItem(bit,.56)
    end
   end
   why=""
   if mine and mine.rank>1 and won and #mine.stack>0 then
    local a,b=first.hit,mine.hit
    if b.alive==a.alive-1 then why="SO CLOSE! 1 FLOOR BEHIND"
    elseif b.alive==a.alive and b.hp<a.hp then why="SO CLOSE! SAME FLOORS, LESS HEALTH" end
   end
   note.Text=why
   if mine and (table.find(ordered,mine) or 0)>3 then ordered[4]=mine else ordered[4]=nil end
   if age<.5 then U.enter(f) U.pop(headline,1.13) end
   for _,r in lines do r[1].Visible=false end
   xp.Visible=false
  end
  local screen=gui.AbsoluteSize
  local k=math.clamp(math.min(screen.Y/319,screen.X/750),1,2.35)
  zoom.Scale=k
  local w,h=math.min(310,screen.X*.392/k),math.min(310,(screen.Y-9)/k)
  body.Position=offset(4,1)
  body.Size=offset(w,h)
  local function place(p,y,height)
   p.Position=offset(0,y)
   p.Size=offset(w,height)
  end
  local head=math.floor(h*.269)
  place(hero,0,head)
  headline.TextSize=math.floor(math.min(head*.65,w*(if headline.Text=="NO SURVIVORS" then .163 elseif badge.Visible then .209 else .215)))
  local y=head+7
  local count=if ordered[4] then 4 else math.min(3,#ordered)
  close.Visible=why~="" and age>=.82
  if why~="" then
   place(close,y,24)
   note.TextSize=if #why>27 then 17 else 21
   y+=28
  end
  local rh=math.min(46,math.floor((h-y-78)/math.max(count,1))-4)
  for i,line in lines do
   local bar,paint=line[1],line[2]
   local r=ordered[i]
   if not r or age<.52+.055*i then continue end
   place(bar,y,rh)
   if not bar.Visible then
    paint(r,r==mine,tostring(r.rank))
    bar.Visible=true
    U.enter(bar.Face,0,12)
   end
   bar.Face.Player.TextSize=math.min(26,rh)
   bar.Face.Floors.TextSize=math.min(23,rh)
   bar.Face.Rank.TextSize=math.min(27,rh)
   y+=rh+4
  end
  local profile=s.profile
  local reward=mine and profile and profile.lastRound==s.round and profile.lastResult
  local show=age>=.93 and mine~=nil and profile~=nil
  if show then
   place(xp,y,38)
   local t=if impact.reduced then 1 else math.clamp((age-.93)/.43,0,1)
   local amount=if reward then profile.lastXP else 0
   local before=profile.into-amount
   local up=reward and reward.levelUp and t>=.7
   local value=before+amount*t
   if reward and reward.levelUp then
    value=if t<.7 then profile.needed+before*(1-t/.7) else profile.into*(t-.7)/.3
   end
   fill.Size=scale(math.clamp(value/math.max(profile.needed,1),0,1),1)
   level.Text=if up and age<2.66 then "LEVEL UP!" else "LV "..(profile.level-(if reward and reward.levelUp and not up then 1 else 0))
   level.TextColor3=if up then S.yellow else S.white
   gain.Text=if reward then "+"..math.round(amount*t).." XP" else "XP"
   if not xp.Visible then U.enter(xp.Face,0,12) end
   if up and not level:GetAttribute("Up") then U.pop(level,1.2) end
   level:SetAttribute("Up",up==true)
   y+=43
  end
  xp.Visible=show
  nextUp.Visible=age>=.96
  if nextUp.Visible then
   place(nextUp,y,30)
   nextText.TextSize=22
   best.TextSize=19
   best.Visible=reward and reward.record or false
   nextText.Position=scale(if best.Visible then .713 else .5,.46)
   nextText.Text="NEXT ROUND  "..secs
  end
 end
end

return function(gui)
 local result=results(gui)
 local open,phase
 local toggle,face=U.button(gui,"Scores",function() open=not open end)
 U.icon(face,S.icon.crown,.215,.48,21)
 U.text(face,"Title","SCORES",.61,.47,.72,1,17)
 toggle.Size=offset(88,45)
 toggle.Position=UDim2.new(1,-93,0,4)
 local board=U.new("Frame",gui,"Standings")
 board.Visible=false
 local rows={}
 for i=1,6 do rows[i]={row(board,i,true)} end
 local old,size
 return function(s,mine,secs)
  result(s,mine,secs)
  toggle.Visible=s.phase=="BUILDING" and #s.rows>0 and not gui.Collection.Visible
  if phase~=s.phase or not toggle.Visible then open=false phase=s.phase end
  board.Visible=open==true
  if not open then old=nil return end
  if old==s and size==gui.AbsoluteSize then return end
  old,size=s,gui.AbsoluteSize
  local list=table.clone(s.rows)
  table.sort(list,function(a,b)
   if #a.stack==#b.stack then return a.plot<b.plot end
   return #a.stack>#b.stack
  end)
  local building=gui.Build.Visible
  local width=math.min(900,gui.AbsoluteSize.X-(if building then 12 else 212))
  board.AnchorPoint=Vector2.new(.5,1)
  board.Position=UDim2.new(.5,0,1,if building then -gui.Build.AbsoluteSize.Y-18 else -61)
  board.Size=offset(width,25)
  local place=1
  for i,pair in rows do
   local r=list[i]
   local bar,paint=pair[1],pair[2]
   bar.Visible=r~=nil
   if not r then continue end
   if i>1 and #list[i-1].stack~=#r.stack then place=i end
   bar.Position=scale((i-1)/#list,0)
   bar.Size=UDim2.new(1/#list,-1,1,0)
   paint(r,r==mine,if #list[1].stack==#list[#list].stack then nil else tostring(place))
  end
 end
end
