-- Server-only party mode (DA-075): invite-only party servers. The host reserves a server and a 6-char code
-- maps to its access code in MemoryStore for 2 hours. Teleports only work in a published game.
local TeleportService=game:GetService("TeleportService")
local MemoryStoreService=game:GetService("MemoryStoreService")
local RunService=game:GetService("RunService")
local HttpService=game:GetService("HttpService")
local Party={}
local ALPHA="ABCDEFGHJKLMNPQRSTUVWXYZ23456789" -- no 0, O, 1 or I
local TTL,COOLDOWN=7200,5
local STUDIO_MSG="Party mode works in the published game"
local lastAct,current,map={},nil,nil
local function store()
 if not map then map=MemoryStoreService:GetHashMap("DropParties") end
 return map
end
local function newCode()
 local t={}
 for i=1,6 do local k=math.random(#ALPHA) t[i]=ALPHA:sub(k,k) end
 return table.concat(t)
end
local function validCode(c) return type(c)=="string" and #c==6 and c:match("^[A-HJ-NP-Z2-9]+$")~=nil end
local function limited(p)
 local t=os.clock()
 if lastAct[p.UserId] and t-lastAct[p.UserId]<COOLDOWN then return true end
 lastAct[p.UserId]=t
 return false
end
local function teleport(p,access,code)
 local opts=Instance.new("TeleportOptions")
 opts.ReservedServerAccessCode=access
 opts:SetTeleportData({partyCode=code})
 return pcall(TeleportService.TeleportAsync,TeleportService,game.PlaceId,{p},opts)
end
function Party.isParty() return game.PrivateServerId~="" and game.PrivateServerOwnerId==0 end
function Party.code() return current end
function Party.create(p)
 if limited(p) then return false,"Wait a few seconds" end
 if RunService:IsStudio() then return false,STUDIO_MSG end
 if Party.isParty() then return false,"You are already in a party" end
 local access
 for _=1,2 do
  local ok,a=pcall(TeleportService.ReserveServer,TeleportService,game.PlaceId)
  if ok and a then access=a break end
  task.wait(1)
 end
 if not access then return false,"Could not make a party server, try again" end
 local code=newCode()
 if not pcall(function() store():SetAsync(code,access,TTL) end) then return false,"Could not save the party code, try again" end
 local ok,err=teleport(p,access,code)
 if not ok then return false,"Teleport failed: "..tostring(err) end
 return true,"Party created",code
end
function Party.join(p,code)
 if limited(p) then return false,"Wait a few seconds" end
 code=if type(code)=="string" then code:upper() else ""
 if not validCode(code) then return false,"Party codes have 6 letters or numbers" end
 if RunService:IsStudio() then return false,STUDIO_MSG end
 if Party.isParty() then return false,"You are already in a party" end
 local ok,access=pcall(function() return store():GetAsync(code) end)
 if not ok then return false,"Could not check that code, try again" end
 if not access then return false,"That party code was not found or has expired" end
 local tok,err=teleport(p,access,code)
 if not tok then return false,"Teleport failed: "..tostring(err) end
 return true,"Joining party "..code
end
-- On join: remember the party code in a party server, or follow an invite's launch data into the party.
function Party.fromLaunchData(p)
 local ok,data=pcall(p.GetJoinData,p)
 if not ok or type(data)~="table" then return false end
 if Party.isParty() then
  local td=data.TeleportData
  if not current and type(td)=="table" and validCode(td.partyCode) then current=td.partyCode end
  return false
 end
 local okj,d=pcall(HttpService.JSONDecode,HttpService,if type(data.LaunchData)=="string" then data.LaunchData else "")
 if not okj or type(d)~="table" or not validCode(d.party) then return false end
 return Party.join(p,d.party)
end
Party._newCode,Party._validCode=newCode,validCode
return Party
