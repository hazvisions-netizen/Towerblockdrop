-- Snapshot rows stay in bay order for spectator navigation.
local players=game:GetService("Players")
local color=Color3.fromHex
return function(gui,tile,style)
 local open
 local toggle=tile(gui,"Scores",style.ink,style.paper,16,function() open=not open end)
 local board=Instance.new("Frame",gui)
 board.Name="Standings"
 board.BackgroundColor3=color(style.ink)
 Instance.new("UICorner",board)
 local lines={}
 local widths={.11,.34,.18,.17,.20}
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
   label.TextWrapped=false
   label.TextScaled=true
   label.TextSize=15
   label.TextTruncate=Enum.TextTruncate.AtEnd
   if j==2 then label.TextXAlignment=Enum.TextXAlignment.Left end
   x+=w
  end
 end
 local previous,small,lastHeight,previousBeat
 local old={}
 local tween=game:GetService("TweenService")
 return function(s,compact,reveal)
  local width=gui.AbsoluteSize.X
  local portrait=width<640
  local phone=compact or width<990
  local final=s.confirmed
  local falling=not final and (s.phase=="DROP" or s.phase=="RESOLUTION")
  if phone~=small then open=not phone small=phone end
  toggle.Visible=#s.rows>0 and not gui.Collection.Visible and not reveal
  toggle.Text=(if final then "Final" elseif falling then "Live*" else "Scores")..(if open then "  −" else "  +")
  local build=s.phase=="BUILDING"
  local y=if build then 78 else 12
  toggle.Position=if portrait then (if build then UDim2.fromOffset(12,y) else UDim2.new(1,-110,0,y)) else UDim2.new(1,-112,0,y)
  toggle.Size=UDim2.fromOffset(98,44)
  board.Visible=toggle.Visible and open
  if not board.Visible then previous=nil return end
  local h=if compact then 16 elseif portrait then 19 elseif phone then 21 else 27
  local across=portrait
  local columns=if across then 2 else 1
  local rowsHigh=math.ceil(#s.rows/columns)+1
  local bw=if across then width-16 elseif compact then 145 elseif phone then 186 else 260
  board.Size=UDim2.fromOffset(bw,rowsHigh*h)
  board.Position=if across then (if build then UDim2.fromOffset(8,129) elseif falling then UDim2.new(0,8,1,-58-rowsHigh*h) else UDim2.fromOffset(8,158)) else UDim2.new(1,-bw-6,0,y+50)
  local beat=if falling and s.drop then math.max(0,math.floor((workspace:GetServerTimeNow()-s.drop-1.17)/.34)+1) else 0
  if previous==s and lastHeight==h and previousBeat==beat then return end
  previousBeat=beat
  if lastHeight~=h or not previous or previous.round~=s.round then old={} end
  lastHeight=h
  previous=s
  local rows=table.clone(s.rows)
  if final then table.sort(rows,function(a,b)
   if a.rank==b.rank then return a.plot<b.plot end
   return a.rank<b.rank
  end) end
  local nextPos={}
  for i,line in lines do
   local r=rows[i]
   line.Visible=i==0 or r~=nil
   if not line.Visible then continue end
   local pos=if i==0 then UDim2.new() else UDim2.new(((i-1)%columns)/columns,1,0,math.ceil(i/columns)*h)
   line.Size=UDim2.new(if i==0 then 1 else 1/columns,-2,0,h-1)
   local mine=r and r.id==players.LocalPlayer.UserId
   line.BackgroundColor3=color(if mine then style.signal else style.ink)
   local fields={"#",if falling then "* Estimate" else "Player","Built","Left","Wins"}
   if r then
    local n=#r.stack
    local alive=n
    if final then alive=r.hit.alive
    elseif falling and s.drop and r.hit then alive=math.max(r.hit.alive,n-beat) end
    fields={if final and alive>0 then tostring(r.rank) else "–",if mine then "YOU" else r.name,tostring(n),tostring(alive),tostring(r.wins)}
    nextPos[r.id]=pos
   end
   local from=r and old[r.id]
   if from and from~=pos and not players.LocalPlayer:GetAttribute("ReducedMotion") then
    line.Position=from
    tween:Create(line,TweenInfo.new(.24),{Position=pos}):Play()
   else line.Position=pos end
   for j,value in fields do
    local label=line["Col"..j]
    label.Text=value
    label.TextColor3=color(if mine then style.ink elseif i==0 or (final and r.rank<=3 and r.hit.alive>0 and j==1) then style.signal else style.paper)
   end
  end
  old=nextPos
 end
end
