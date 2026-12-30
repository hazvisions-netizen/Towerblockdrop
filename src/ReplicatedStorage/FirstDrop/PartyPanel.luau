-- Client-only party panel (DA-075). Returns function(body, style, signal, getState).
-- Requests go on Signal; replies arrive on FirstDrop.MenuReply so Ben's state handler never sees them.
local SocialService=game:GetService("SocialService")
local HttpService=game:GetService("HttpService")
local Players=game:GetService("Players")
local PINK,YELLOW,BLUE,INK=Color3.fromHex("FF91CB"),Color3.fromHex("FFC83D"),Color3.fromHex("3867B5"),Color3.fromHex("20344B")
local INVITE_MESSAGE_ID="" -- set to an InviteMessageId from Creator Hub before launch

local function corner(o) local c=Instance.new("UICorner") c.CornerRadius=UDim.new(0,16) c.Parent=o end
local function btn(parent,name,text,color,textColor,order)
 local b=Instance.new("TextButton")
 b.Name=name b.Text=text b.Font=Enum.Font.FredokaOne b.TextScaled=true
 b.TextColor3=textColor b.BackgroundColor3=color
 b.Size=UDim2.new(1,0,0,60) b.LayoutOrder=order b.Parent=parent corner(b)
 local s=Instance.new("UIStroke") s.Color=INK s.Thickness=3 s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border s.Parent=b
 local cap=Instance.new("UITextSizeConstraint") cap.MaxTextSize=28 cap.Parent=b
 return b
end

return function(body,style,signal,getState)
 local reply=script.Parent:WaitForChild("MenuReply")
 local conns={}
 local frame=Instance.new("Frame")
 frame.Name="PartyPanel" frame.BackgroundTransparency=1
 frame.Size=UDim2.new(1,-24,0,0) frame.AutomaticSize=Enum.AutomaticSize.Y frame.Parent=body
 local layout=Instance.new("UIListLayout")
 layout.SortOrder=Enum.SortOrder.LayoutOrder layout.Padding=UDim.new(0,10) layout.HorizontalAlignment=Enum.HorizontalAlignment.Center layout.Parent=frame

 local code=Instance.new("TextLabel")
 code.Name="PartyCode" code.LayoutOrder=0 code.BackgroundTransparency=1
 code.Size=UDim2.new(1,0,0,44) code.Font=Enum.Font.FredokaOne code.TextScaled=true
 code.TextColor3=YELLOW code.Text="" code.Parent=frame

 local invite=btn(frame,"Invite","INVITE FRIENDS",PINK,INK,1)
 local create=btn(frame,"Create","CREATE PARTY",YELLOW,INK,2)
 local box=Instance.new("TextBox")
 box.Name="CodeBox" box.LayoutOrder=3 box.PlaceholderText="PARTY CODE" box.Text=""
 box.ClearTextOnFocus=false box.TextScaled=true box.Font=Enum.Font.FredokaOne
 box.Size=UDim2.new(1,0,0,56) box.BackgroundColor3=Color3.new(1,1,1)
 box.TextColor3=INK box.Parent=frame corner(box)
 conns[#conns+1]=box:GetPropertyChangedSignal("Text"):Connect(function()
  local s=box.Text:upper():gsub("[^A-Z0-9]","")
  if s:sub(1,6)~=box.Text then box.Text=s:sub(1,6) end
 end)
 local join=btn(frame,"Join","JOIN WITH CODE",BLUE,Color3.new(1,1,1),4)
 local msg=Instance.new("TextLabel")
 msg.Name="Status" msg.LayoutOrder=5 msg.BackgroundTransparency=1
 msg.Size=UDim2.new(1,0,0,36) msg.Font=Enum.Font.FredokaOne msg.TextScaled=true
 msg.TextColor3=Color3.new(1,1,1) msg.Text="Play with your friends!" msg.Parent=frame

 local function say(t) msg.Text=t or "" end
 local function currentCode() local st=getState and getState() return st and type(st.party)=="table" and st.party.code end
 local function refresh() local c=currentCode() code.Text=if c then "PARTY CODE  "..c else "" end
 conns[#conns+1]=create.Activated:Connect(function() signal:FireServer("Party:create",0) say("Making your party...") end)
 conns[#conns+1]=join.Activated:Connect(function()
  if #box.Text~=6 then return say("Party codes have 6 letters or numbers") end
  signal:FireServer("PJ:"..box.Text,0) say("Joining...")
 end)
 conns[#conns+1]=invite.Activated:Connect(function()
  local okC,can=pcall(SocialService.CanSendGameInviteAsync,SocialService,Players.LocalPlayer)
  if not okC or not can then return say("Invites work in the published game") end
  local opts=Instance.new("ExperienceInviteOptions")
  opts.PromptMessage="Join my Drop Anything! party!"
  if INVITE_MESSAGE_ID~="" then opts.InviteMessageId=INVITE_MESSAGE_ID end
  local c=currentCode()
  if c then opts.LaunchData=HttpService:JSONEncode({party=c}) end
  local okP,err=pcall(SocialService.PromptGameInvite,SocialService,Players.LocalPlayer,opts)
  if not okP then say("Invite failed: "..tostring(err)) end
 end)
 conns[#conns+1]=reply.OnClientEvent:Connect(function(t)
  if type(t)~="table" or type(t.party)~="table" then return end
  say(t.party.msg)
  if t.party.code then code.Text="PARTY CODE  "..t.party.code else refresh() end
 end)
 conns[#conns+1]=body.Destroying:Connect(function() for _,c in conns do c:Disconnect() end end)
 refresh()
 return frame
end
