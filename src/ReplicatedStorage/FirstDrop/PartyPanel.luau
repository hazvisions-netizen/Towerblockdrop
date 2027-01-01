local U,S=require(script.Parent.UIKit),require(script.Parent.Style)
local SocialService=game:GetService("SocialService")
local HttpService=game:GetService("HttpService")
local Players=game:GetService("Players")

local INVITE_MESSAGE_ID=""
return function(body,M,signal,getState)
 local reply=script.Parent.MenuReply
 local conns={}
 M.icon(body,"PARTY",.104,.2,64)
 local code=U.text(body,"PartyCode","",.372,.216,.42,.32,26,S.yellow)
 local invite=M.button(body,"Invite","INVITE FRIENDS",.785,.21,.405,.288)
 local create=M.button(body,"Create","CREATE PARTY",.18,.593,.36,.279)
 local input=U.plate(body,"Code",S.selected,4)
 input.Position=UDim2.fromScale(.385,.456)
 input.Size=UDim2.fromScale(.273,.245)
 local box=U.new("TextBox",input.Face,"CodeBox")
 box.PlaceholderText="PARTY CODE"
 box.PlaceholderColor3=S.top
 box.ClearTextOnFocus=false
 box.Text=""
 box.TextSize=21
 box.FontFace=S.body
 box.TextColor3=S.black
 local join=M.button(body,"Join","JOIN CODE",.835,.593,.313,.279)
 local msg=U.caption(body,"Status","Play with your friends!",.465,.881,.946,.208,20)
 conns[#conns+1]=box:GetPropertyChangedSignal("Text"):Connect(function()
  local s=box.Text:upper():gsub("[^A-Z0-9]","")
  if s:sub(1,6)~=box.Text then box.Text=s:sub(1,6) end
 end)

 local function say(t) msg.Text=t or "" end
 local function currentCode() local st=getState and getState() return st and type(st.party)=="table" and st.party.code end
 local function refresh() local c=currentCode() code.Text=if c then "PARTY CODE  "..c else "YOUR PARTY" end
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

end
