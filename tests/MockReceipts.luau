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
for _,f in {function() return nil,"unavailable" end,function() return false end} do
 assert(make(f).processReceipt(info)=="NotProcessedYet")
 assert(not ledger["receipt_"..info.PurchaseId])
end
assert(make(grant).processReceipt(info)=="PurchaseGranted" and grants==2)
return "PASS disabled, duplicate, thrown, nil, false and recovery"
