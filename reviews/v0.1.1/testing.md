# V0.1.1 developer checks

Ben · 2026-12-30 · Roblox Studio solo Play, iPhone 13 simulator (390 × 844 portrait and 844 × 390 landscape). Studio input automation and server snapshots. No physical phone or new multiplayer run. [Visual evidence](README.md).

| Task and report | Expected | Observed | Status |
| --- | --- | --- | --- |
| [DA-002](DA-002.md) f6dc999 | One aligned floor per tap, correct deductions, undo, reset, reuse and cap | Five aligned modules, 10 credits, undo to 60, next build restored four, reset to 150, rapid taps stopped at eight | Solo pass, needs independent test |
| [DA-003](DA-003.md) 4cdb4b5 | Reject invalid actions and protect foreign plots | Cap, budget, malformed, stale and post-ready checks passed in solo. No second player to target | Blocked, DA-016 |
| [DA-004](DA-004.md) aa87ecf | Consistent phases, early Ready and automatic reset | 31.598 and 31.567 s loops, four-second results, valid Ready advanced in ~49 ms. Contact samples varied, WAITING only read in source | Timed phases pass, remaining checks DA-017 |
| DA-011 6f8b425 | Readable controls and unobstructed tower | All five materials activated in both orientations. Buttons measured 69 × 56 portrait and 126 × 56 landscape. Undo, Reset and Ready were 47 px high. Portrait Undo took three steel floors to two and refunded 50. Reset, Ready, Arena and Next responded | Solo simulator pass |
| DA-011 compact results | Reward and next time fit | Before, star and timer wrapped in landscape. After, both labels reported TextFits and stayed on their own lines. Portrait results and both countdowns readable | Reproduced before, passed after |

Portrait instance-path clicks initially missed the buttons. Clicking measured viewport coordinates worked and updated the server-backed stack. No touch-device conclusion. Long names, shared winners and spectator cycling between different players remain unverified. Haz's earlier DA-009 normal-edit test is separate evidence, not a substitute for DA-003.
