# Supplemental two-client test · 2026-12-30

Ben, StudioTestService, two simulated clients, shared version 5 at b10ceee. Temporary probes removed. No gameplay modifications. Round 2. DA-003, DA-016, DA-017.

- Both snapshots agreed on player -1 in bay 3 with wood twice (130 credits), -2 in bay 4 with steel (100). Passing the other ID to Wood still edited only the sender. A table targeting another player's Reset had no effect.
- After -1 readied, Reset, Steel and Undo left both designs unchanged during BUILDING. Client -2 remained unlocked. 37 ms after the last Ready, both received one reveal, identical anvil ID 3 and identical server phase timestamps.
- Reveal to countdown 3.034 s, countdown to drop 3.049 s. Both saw both payload pivots in the overview frustum 15 studs above their roofs at release. First sampled within 0.15 studs at 1.200 s and 1.230 s by client respectively, both towers destroyed. These are sampled positions, not a frame-perfect contact measurement or occlusion test.
- Initial player count zero. WAITING before join not directly observed. No real devices, latency sweep or six-player load test.

## Session output

```json
[["initialPlayers",0],[-2,["before","BUILDING",2,[-1,3,"Wood,Wood",false,130],[-2,4,"Steel",false,100]]],[-1,["before","BUILDING",2,[-1,3,"Wood,Wood",false,130],[-2,4,"Steel",false,100]]],[-1,["locked","BUILDING",2,[-1,3,"Wood,Wood",true,130],[-2,4,"Steel",false,100]]],[-2,["locked","BUILDING",2,[-1,3,"Wood,Wood",true,130],[-2,4,"Steel",false,100]]],[-2,["ready2",1798653133301]],[-2,["phase","OBJECT_REVEAL",1798653133338,3]],[-1,["phase","OBJECT_REVEAL",1798653133338,3]],[-1,["reveal","OBJECT_REVEAL",2,[-1,3,"Wood,Wood",true,130],[-2,4,"Steel",true,100]]],[-2,["reveal","OBJECT_REVEAL",2,[-1,3,"Wood,Wood",true,130],[-2,4,"Steel",true,100]]],[-2,["phase","COUNTDOWN",1798653136372,3]],[-1,["phase","COUNTDOWN",1798653136372,3]],[-2,["phase","DROP",1798653139421,3]],[-2,["height",3,15000,true]],[-2,["height",4,15000,true]],[-1,["phase","DROP",1798653139421,3]],[-1,["height",3,15000,true]],[-1,["height",4,15000,true]],[-1,["touch",3,1200,true,0]],[-1,["touch",4,1200,true,0]],[-2,["touch",3,1230,true,0]],[-2,["touch",4,1230,true,0]],[-2,["done",1,0]],[-1,["done",1,0]],["both"]]
```
