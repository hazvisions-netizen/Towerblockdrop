local Purchases=require(game.ServerScriptService.Purchases)
assert(not Purchases.config.ENABLED)
local ledger={}
local grants=0
local function make(grant)
 return Purchases.test({
  GetAsync=function(_,k) return ledger[k] end,
  UpdateAsync=function(_,k,f) ledger[k]=f(ledger[k]) or ledger[k] end,
 },grant,function() return true end,{catalog={[9]="fixture"},findPlayer=function() return {} end,pause=function() end})
end
local info={PurchaseId="mock",PlayerId=8,ProductId=9}
assert(make(function() error("offline") end).processReceipt(info)=="NotProcessedYet")
local function grant() grants+=1 return true end
assert(make(grant).processReceipt(info)=="PurchaseGranted")
assert(make(grant).processReceipt(info)=="PurchaseGranted" and grants==1)
info.PurchaseId="nil-response"
return "duplicate and thrown failure PASS, nil result: "..make(function() return nil,"unavailable" end).processReceipt(info)
