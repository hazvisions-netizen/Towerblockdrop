-- DA-122 boost stock (server). Saved per player in DataStore Boosts_v1 as {version,stock={Shield=n},receipts,freeDay}.
-- Every change is one UpdateAsync, so a purchase adds stock and records its receipt together: exactly once per
-- PurchaseId, including Roblox retries and rejoins. A boost is spent only when the drop starts and refunded if
-- that round fails. One free Shield per UTC day from playing. Purchases stay off (Purchases.config.ENABLED).
-- In Studio without DataStore access the stock lives in memory for the session.
local DSS=game:GetService("DataStoreService")
local B={}
-- Developer product ids per boost: nil until created in Creator Hub and both developers approve (DA-122)
B.PRODUCTS={Shield=nil}
B.KINDS={Shield=true}
local MAX_RECEIPTS=64
local IS_STUDIO=game:GetService("RunService"):IsStudio()
local okStore,store=pcall(function() return DSS:GetDataStore("Boosts_v1") end)
local memory={}
local cache={}
local function blank() return {version=1,stock={Shield=0},receipts={},order={},freeDay=nil} end
local function fix(d)
 d=type(d)=="table" and d or blank()
 d.stock=type(d.stock)=="table" and d.stock or {}
 for k in B.KINDS do d.stock[k]=math.max(0,math.floor(tonumber(d.stock[k]) or 0)) end
 d.receipts=type(d.receipts)=="table" and d.receipts or {}
 d.order=type(d.order)=="table" and d.order or {}
 return d
end
-- change(data) edits data in place and returns true to save, false to leave it untouched
local function update(p,change)
 local key="u"..p.UserId
 local result,applied
 local function run(old)
  local d=fix(old)
  applied=change(d)
  if not applied then return nil end
  result=d
  return d
 end
 local ok=false
 if okStore then
  for i=1,3 do
   local err
   ok,err=pcall(function() store:UpdateAsync(key,run) end)
   if ok then break end
   if IS_STUDIO then okStore=false break end -- Studio (usually no API access): memory only, never in live servers
   task.wait(i)
  end
 end
 if not okStore then
  ok=true
  run(memory[key])
  memory[key]=result or memory[key]
 end
 if ok and result then cache[p]=result end
 return ok,applied
end
function B.load(p)
 local d
 if okStore then
  local ok,v=pcall(function() return store:GetAsync("u"..p.UserId) end)
  if not ok and IS_STUDIO then okStore=false end
  d=ok and v or memory["u"..p.UserId]
 else
  d=memory["u"..p.UserId]
 end
 if p.Parent then cache[p]=fix(d) end
end
function B.leave(p) cache[p]=nil end
function B.count(p,kind) local d=cache[p] return d and d.stock[kind] or 0 end
function B.snapshot(p)
 local d=cache[p]
 if not d then return nil end
 local s={stock=table.clone(d.stock),products={}}
 for k,id in B.PRODUCTS do s.products[k]=id end
 return s
end
-- Purchase grant: true once the stock and receipt are saved (or the receipt was already applied)
function B.grant(p,kind,amount,purchaseId)
 if not B.KINDS[kind] or type(purchaseId)~="string" or purchaseId=="" then return false end
 local ok=update(p,function(d)
  if d.receipts[purchaseId] then return false end
  d.receipts[purchaseId]=true
  table.insert(d.order,purchaseId)
  while #d.order>MAX_RECEIPTS do d.receipts[table.remove(d.order,1)]=nil end
  d.stock[kind]+=amount
  return true
 end)
 return ok
end
-- One free Shield per UTC day, given after a played round
function B.daily(p)
 local day=os.date("!%Y-%m-%d")
 local _,given=update(p,function(d)
  if d.freeDay==day then return false end
  d.freeDay=day
  d.stock.Shield+=1
  return true
 end)
 return given==true
end
-- Spend one boost; false when there is none or saving failed
function B.spend(p,kind)
 if B.count(p,kind)<1 then return false end
 local ok,applied=update(p,function(d)
  if d.stock[kind]<1 then return false end
  d.stock[kind]-=1
  return true
 end)
 return ok and applied==true
end
function B.refund(p,kind)
 local ok=update(p,function(d) d.stock[kind]+=1 return true end)
 return ok
end
return B
