-- Snapshot rows stay in bay order for spectator navigation.
local players=game:GetService("Players")
local color=Color3.fromHex
return function(gui,tile,style)
 local open
 local toggle=tile(gui,"Scores",style.action,style.paper,16,function() open=not open end)
 local board=Instance.new("Frame",gui)
 board.Name="Standings"
 board.BackgroundColor3=color(style.ink)
 Instance.new("UICorner",board)
 local lines={}
 local widths={.14,.41,.15,.15,.15}
 for i=0,6 do
  local line=tile(board,"Row"..i,style.ink,style.paper,15)
  line.Text=""
  lines[i]=line
  local x=0
  for j,w in widths do
   local label=tile(line,"Col"..j,style.ink,style.paper,16)
   label.BackgroundTransparency=1
   label:FindFirstChildOfClass("UIPadding"):Destroy()
   label.Position=UDim2.fromScale(x,0)
   label.Size=UDim2.fromScale(w,1)
   label.TextScaled=false
   label.TextSize=15
   label.TextTruncate=Enum.TextTruncate.AtEnd
   if j==2 then label.TextXAlignment=Enum.TextXAlignment.Left end
   x+=w
  end
 end
 local previous,small,lastHeight,previousBeat
 return function(s,compact)
  local width=gui.AbsoluteSize.X
  local phone=compact or width<940
  local final=s.phase=="RESULTS"
  local falling=s.phase=="DROP" or s.phase=="RESOLUTION"
  if phone~=small then open=not phone small=phone end
  toggle.Visible=#s.rows>0 and not gui.Collection.Visible
  toggle.Text=(if final then "Final" elseif falling then "Live*" else "Scores")..(if open then "  −" else "  +")
  local y=if compact then 74 else 134
  toggle.Position=if phone then UDim2.fromOffset(6,y) else UDim2.new(1,-114,0,y)
  toggle.Size=UDim2.fromOffset(if phone then 100 else 108,44)
  board.Visible=toggle.Visible and open
  if not board.Visible then previous=nil return end
  local h=if compact then math.clamp(math.floor((gui.AbsoluteSize.Y-194)/7),16,24) else 28
  board.Size=UDim2.fromOffset(if compact then 226 else math.min(280,width-12),h*(#s.rows+1))
  board.AnchorPoint=Vector2.new(if phone then 0 else 1,0)
  board.Position=if compact then UDim2.fromOffset(110,y+6) else UDim2.new(if phone then 0 else 1,if phone then 6 else -6,0,y+46)
  local beat=if falling and s.drop then math.max(0,math.floor((workspace:GetServerTimeNow()-s.drop-1.17)/.34)+1) else 0
  if previous==s and lastHeight==h and previousBeat==beat and not final then return end
  previousBeat=beat
  lastHeight=h
  previous=s
  local rows=table.clone(s.rows)
  if final then table.sort(rows,function(a,b)
   if a.rank==b.rank then return a.plot<b.plot end
   return a.rank<b.rank
  end) end
  for i,line in lines do
   local r=rows[i]
   line.Visible=i==0 or r~=nil
   if not line.Visible then continue end
   line.Position=UDim2.fromOffset(2,i*h)
   line.Size=UDim2.new(1,-4,0,h-1)
   local mine=r and r.id==players.LocalPlayer.UserId
   line.BackgroundColor3=color(if mine then style.mint elseif i%2==0 then style.ink else "2B4562")
   local fields={"#",if falling then "* Estimate" else "Player","Built","Left","Wins"}
   if r then
    local n=#r.stack
    local alive=n
    if final then alive=r.hit.alive
    elseif falling and s.drop and r.hit then
     alive=math.max(r.hit.alive,n-beat)
    end
    local player=players:GetPlayerByUserId(r.id)
    local wins=r.sessionWins or (player and player:GetAttribute("DropWins"))
    local name=r.name
    fields={if final and alive>0 then tostring(r.rank) else "–",if mine then "YOU" else name,tostring(n),tostring(alive),tostring(wins or "–")}
   end
   for j,value in fields do
    local label=line["Col"..j]
    label.TextSize=if compact then 13 else 16
    label.Text=value
    label.TextColor3=color(if mine then style.ink elseif i==0 or (final and r.rank<=3 and r.hit.alive>0 and j==1) then style.signal else style.paper)
   end
  end
 end
end
