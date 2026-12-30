-- DA-106 tutorial flag (server): shown once per profile. One small DataStore key per player; if DataStores are
-- unavailable (Studio without API access) the flag lives in memory for the session, so the tutorial can repeat.
local DSS=game:GetService("DataStoreService")
local ok,store=pcall(function() return DSS:GetDataStore("Tutorial_v1") end)
local O={}
local done={}
function O.load(p)
 local value=false
 if ok then
  local s,v=pcall(function() return store:GetAsync("u"..p.UserId) end)
  if s and v==true then value=true end
 end
 if p.Parent then done[p]=value end
end
function O.done(p) return done[p] end
function O.finish(p)
 if done[p] then return end
 done[p]=true
 if ok then task.spawn(function() pcall(function() store:SetAsync("u"..p.UserId,true) end) end) end
end
function O.leave(p) done[p]=nil end
return O
