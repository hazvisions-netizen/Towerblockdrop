-- Server-only free daily spin (DA-074): XP only, one claim per player per UTC day, the server picks the result.
local Spin={}
local SEGMENTS={
 {xp=10,weight=30},{xp=15,weight=25},{xp=20,weight=20},
 {xp=25,weight=13},{xp=30,weight=8},{xp=50,weight=4},
}
local TOTAL=0
for _,s in SEGMENTS do TOTAL+=s.weight end
assert(TOTAL==100,"spin weights must total 100")
Spin.SEGMENTS=SEGMENTS

function Spin.odds()
 local out={}
 for i,s in SEGMENTS do out[i]={xp=s.xp,percent=math.floor(s.weight*1000/TOTAL+0.5)/10} end
 return out
end

-- Deterministic roll from userId and UTC day, so rejoining cannot reroll.
local function roll(userId,day)
 return ((userId*48271+day*16807+12345)%2147483647)%TOTAL
end

function Spin.pick(userId,day)
 local r,acc=roll(userId,day),0
 for i,s in SEGMENTS do
  acc+=s.weight
  if r<acc then return i end
 end
 return #SEGMENTS
end

-- prog.bonus is idempotent per day and id, so XP is granted at most once per UTC day.
-- shortcut: "already" is inferred from an XP delta; a round award saved at the same moment could mislabel it.
function Spin.spin(prog,player)
 local day=os.time()//86400
 local before=prog.snapshot(player)
 if not before then return nil,"not loaded" end
 local index=Spin.pick(player.UserId,day)
 local xp=SEGMENTS[index].xp
 local ok,err=prog.bonus(player,day,"spin",xp)
 if not ok then return nil,err end
 local after=prog.snapshot(player)
 if not after then return nil,"not loaded" end
 return {segment=index,xp=xp,day=day,already=after.xp==before.xp}
end

return Spin
