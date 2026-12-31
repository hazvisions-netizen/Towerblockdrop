-- DA-125 chaos purchases (server). A bought moment for the whole server: choose the next object, or a Meteor Drop
-- (the round's payload hits 1.6x harder). It hits every tower including the buyer's and gives the buyer nothing
-- extra. One at a time from a small queue, at most every other round, announced in the public state before
-- building starts, and re-run if its round fails. Purchases stay off until both developers approve.
local C={}
C.PRODUCTS={Choose=nil,Meteor=nil} -- developer product ids: nil until created in Creator Hub and approved
C.KINDS={Choose=true,Meteor=true}
C.MAX_QUEUE=3
C.GAP=2 -- rounds between chaos rounds (1 = back to back)
C.METEOR=1.6
local queue,seen,picks={},{},{}
local last=-math.huge
-- The buyer picks the object before paying; the pick is held for their next Choose purchase
function C.pick(p,object) if type(object)=="number" and object>=1 and object<=6 and object%1==0 then picks[p]=object return true end return false end
function C.full() return #queue>=C.MAX_QUEUE end
function C.view() local v={} for i,e in queue do v[i]={kind=e.kind,by=e.by} end return v end
-- Purchase grant (and DevMode): true once queued, or if this receipt was already queued on this server
function C.grant(p,kind,purchaseId)
 if not C.KINDS[kind] or type(purchaseId)~="string" then return false end
 if seen[purchaseId] then return true end
 if C.full() then return false end -- stays retryable; the shop hides the button while the queue is full
 seen[purchaseId]=true
 -- never random: Choose with no pick means the Bowling Ball
 table.insert(queue,{kind=kind,by=p.Name,id=p.UserId,object=if kind=="Choose" then picks[p] or 1 else nil,receipt=purchaseId})
 picks[p]=nil
 return true
end
-- Called once at the start of each round; returns the chaos entry for this round or nil
function C.take(round)
 if #queue==0 or round-last<C.GAP then return nil end
 last=round
 return table.remove(queue,1)
end
-- A failed round puts its chaos back at the front so the buyer still gets it
function C.giveBack(e) if e then table.insert(queue,1,e) last=-math.huge end end
function C.leave(p) picks[p]=nil end
-- The payload as it hits in this round
function C.object(obj,e)
 if not e or e.kind~="Meteor" then return obj end
 local o=table.clone(obj)
 o.strength*=C.METEOR
 return o
end
return C
