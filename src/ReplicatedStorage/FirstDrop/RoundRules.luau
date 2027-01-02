-- DA-039 round modifiers. The server picks a mode and broadcasts it as state.rules before BUILDING,
-- so every client sees and enforces the same limits. Standard keeps the V0.4 rules unchanged.
local Modes={
 {id="standard",name="STANDARD",budget=150,limit=8},
 {id="tight",name="TIGHT BUDGET",budget=120,limit=6}, -- six floors: 100/8 had one best build in every variant tested
 {id="highrise",name="HIGH RISE",budget=200,limit=12}, -- four more floors, the extra 50 covers them as Wood
}
local byId={}
for _,m in Modes do byId[m.id]=m end
local RoundRules={list=Modes,savingsCap=20}
function RoundRules.get(id) return byId[id] end
-- Odd rounds Standard, then Tight and High Rise alternate on even rounds (2 tight, 4 high rise, 6 tight...).
function RoundRules.pick(round)
 if round%2==1 then return Modes[1] end
 return if (round//2)%2==1 then Modes[2] else Modes[3]
end
return RoundRules
