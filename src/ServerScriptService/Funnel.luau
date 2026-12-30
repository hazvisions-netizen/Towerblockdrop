-- DA-030 prototype: server-only round funnel. One GUID session per real player per round; bots are skipped.
local A=game:GetService("AnalyticsService")
local H=game:GetService("HttpService")
local P=game.Players
local FUNNEL="DropRoundFunnel"
local NAMES={"Joined round","First floor","Ready","Saw results"}
local sessions={}
local Funnel={}
local function log(p,id,n)
 pcall(function() A:LogFunnelStepEvent(p,FUNNEL,id,n,NAMES[n]) end)
end
function Funnel.start(rows)
 table.clear(sessions)
 for _,row in rows do
  local p=P:GetPlayerByUserId(row.id)
  if p then
   local s={id=H:GenerateGUID(false),done={[1]=true}}
   sessions[p]=s
   log(p,s.id,1)
  end
 end
end
function Funnel.step(p,n)
 local s=p and sessions[p]
 if not s or s.done[n] then return end
 s.done[n]=true
 log(p,s.id,n)
end
-- DA-063: round outcome by mode and payload, and level-ups. Real players only (callers pass Player instances).
local F1,F2,F3=Enum.AnalyticsCustomFieldKeys.CustomField01.Name,Enum.AnalyticsCustomFieldKeys.CustomField02.Name,Enum.AnalyticsCustomFieldKeys.CustomField03.Name
local levels={}
function Funnel.result(p,rulesId,payload,surviving,won)
 if typeof(p)~="Instance" then return end
 pcall(function() A:LogCustomEvent(p,"RoundResult",surviving,{[F1]=rulesId,[F2]=payload,[F3]=if won then "won" else "lost"}) end)
end
function Funnel.level(p,level)
 if typeof(p)~="Instance" or type(level)~="number" then return end
 local was=levels[p]
 levels[p]=level
 if was and level>was then
  pcall(function() A:LogProgressionCompleteEvent(p,"PlayerLevel",was,"Level "..was) end)
 end
end
P.PlayerRemoving:Connect(function(p) levels[p]=nil sessions[p]=nil end)
return Funnel
