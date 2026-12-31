-- Server-only developer-product fulfilment (DA-056). OFF by default; no live products exist.
-- Enable only after developer approval (docs/MONETISATION.md).
local RunService=game:GetService("RunService")
local CONFIG={ENABLED=false}
-- Product ids stay nil until created in Creator Hub and approved. Values are cosmetic ids.
local CATALOG={}
-- DA-122: repeat boost products map to "boost:<kind>" (ids stay nil in Boosts.PRODUCTS until approved)
for kind,id in require(script.Parent.Boosts).PRODUCTS do CATALOG[id]="boost:"..kind end
-- DA-125: chaos moments map to "chaos:<kind>" (ids nil in Chaos.PRODUCTS until approved)
for kind,id in require(script.Parent.Chaos).PRODUCTS do CATALOG[id]="chaos:"..kind end
local RETRIES=3

local function retry(fn,pause)
 for i=1,RETRIES do
  local ok,value=pcall(fn)
  if ok then return true,value end
  if i<RETRIES then pause(i) end
 end
 return false
end

local function service(store,grant,isEnabled,opts)
 opts=opts or {}
 local catalog=opts.catalog or CATALOG
 local pause=opts.pause or task.wait
 local findPlayer=opts.findPlayer or function(id) return game:GetService("Players"):GetPlayerByUserId(id) end
 local marketplace=opts.marketplace
 local owned,api={},{}
 isEnabled=isEnabled or function() return CONFIG.ENABLED end

 function api.processReceipt(info)
  if not isEnabled() or type(info)~="table" then return "NotProcessedYet" end
  if type(info.PurchaseId)~="string" or info.PurchaseId=="" or type(info.PlayerId)~="number" then return "NotProcessedYet" end
  local cosmetic=catalog[info.ProductId]
  local okP,player=pcall(findPlayer,info.PlayerId)
  if type(cosmetic)~="string" or not okP or not player then return "NotProcessedYet" end
  local key="receipt_"..info.PurchaseId
  local okG,rec=retry(function() return store:GetAsync(key) end,pause)
  if not okG then return "NotProcessedYet" end
  if type(rec)=="table" and rec.granted then return "PurchaseGranted" end
  -- Grant before recording: if the grant fails nothing is recorded and Roblox retries.
  -- The entitlement grant must itself be idempotent per PurchaseId (passed as the third argument).
  -- DA-072 contract: grant must return true on success; nil, false or a throw all mean failure (stays retryable).
  local granted=retry(function()
   local ok,why=grant(player,cosmetic,info.PurchaseId)
   if ok~=true then error(why or "grant did not confirm") end
  end,pause)
  if not granted then return "NotProcessedYet" end
  local recorded=retry(function()
   return store:UpdateAsync(key,function(old)
    if type(old)=="table" and old.granted then return nil end
    return {granted=true,player=info.PlayerId,product=info.ProductId,at=os.time()}
   end)
  end,pause)
  return if recorded then "PurchaseGranted" else "NotProcessedYet"
 end

 -- Game-pass ownership, cached per session only.
 function api.ownsPass(player,passId)
  local key=player.UserId..":"..passId
  if owned[key]==nil then
   local ok,result=pcall(function() return marketplace:UserOwnsGamePassAsync(player.UserId,passId) end)
   if not ok then return false end
   owned[key]=result==true
  end
  return owned[key]
 end

 return api
end

local live
if CONFIG.ENABLED and RunService:IsRunning() then
 local market=game:GetService("MarketplaceService")
 local store=game:GetService("DataStoreService"):GetDataStore("DropPurchases")
 -- Ben's Progression.grant(player,key) is idempotent (owned[key]=true) and returns a snapshot on success.
 local prog=require(script.Parent.Progression)
 -- purchaseId is passed through so Ben's grant can be idempotent per receipt (note 191)
 local boosts=require(script.Parent.Boosts)
 local function grant(player,cosmetic,purchaseId)
  local kind=cosmetic:match("^boost:(.+)$")
  if kind then return boosts.grant(player,kind,1,purchaseId) end -- DA-122: stock and receipt saved together
  local moment=cosmetic:match("^chaos:(.+)$")
  if moment then return require(script.Parent.Chaos).grant(player,moment,purchaseId) end -- DA-125
  return prog.grant(player,cosmetic,purchaseId)~=nil
 end
 live=service(store,grant,nil,{marketplace=market})
 market.ProcessReceipt=function(info) return Enum.ProductPurchaseDecision[live.processReceipt(info)] end
end
return {test=service,live=live,config=CONFIG}
