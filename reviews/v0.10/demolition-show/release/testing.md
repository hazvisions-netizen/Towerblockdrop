# Release checks · 1 January 2027

One developer, Studio Play with five DevMode bots. The seven rounds below ran consecutively in the disconnected copy. All six towers started with eight floors. Stacks, objects, upcoming maps and pacing used DevMode. Builds were extended, rounds 4–5 used regular drop and results speed, 6–10 ran at double speed. No simulated character for any bot.

| Round | Map | Local floors / health / rank | Expected and observed |
| --- | --- | --- | --- |
| 4 | Harbour | 6 / 545 / 1 | Gold YOU WIN!, +32 |
| 5 | Rooftop | 5 / 427 / 2 | One floor behind 6 |
| 6 | Moon | 6 / 545 / 1 | Shared first, YOU TIED! |
| 7 | Everest | 6 / 545 / 2 | Health behind 564, level up |
| 8 | Underwater | 0 / 0 / 1 | All six destroyed, no winner despite raw rank |
| 9 | Harbour | 4 / 309 / 3 | Two others tied for first |
| 10 | Rooftop | 4 / 309 / 5 | Four others tied, own fifth row retained |

## Functional checks

- PASS. Previous server code moved sets before announcing them. MapPreview now uses the existing 0.4 s reset gap. No acknowledgement or new wait. The client covers immediately and waits for the set, lighting and render steps before fading. Existing 2.65 s cover escape remains. The small label disappears before fade. Frame sheets from the win and delayed map clips show Harbour to Rooftop and Rooftop to Moon without an exposed yard. A client render probe recorded nine covered changes in 19,021 sampled frames, zero uncovered changes and zero uncovered empty sets. This does not guarantee every network condition.
- PASS. Simulated 150 ms each way. Six bricks used 120 credits, Reset then Steel (28 ms holds, 5 ms requested gap) showed 0 pending then 76 with Steel confirmed. During results a drag outside the stick stayed still. Starting inside the overlapping panel restored the stick, knob displacement 30 px and MoveDirection 1,0,0. Release restored the outline.
- PASS for sampled layouts. Simulated 667×375, 844×390, 932×430, tenth-generation iPad both ways and 1080p desktop. The safe viewport differs from preset size. Long-name fifth-place fixtures kept both outer bay bounds and rail ends on the free side of the results panel. Checked five map results on simulated 844×390. Reduced-motion cut and character at both platform ends in Harbour. This was not every map × device combination. Local ownership in bay one was not exercised. Shared build joined bay six. Bots occupied the other outer positions.
- PASS for navigation. Mouse opened and closed party, spin, shop and gear, returned to Play and dismissed tutorial. No purchase, invitation or spin claim. Equal scores omitted ranks. Desktop and tablet fixtures used the results camera over a build state. Old tutorial may still obscure the first result under DA-151.
- Shared Studio Play passed spectator results with no personal XP and switched Moon to Harbour. Output included StudioAccessToApisNotAllowed for Tutorial_v1 and Boosts_v1. No new UI or map script errors observed. No security settings changed. Real data access, hardware, live multiplayer and published behavior unverified.
- DevMode reset, Play stopped, device simulation off and six network values zero. CheckYard OK before and after each shared change, after Stop and save. Yard 1050, Harbour 249, Crowd 40, six pads and hooks. Moon temporarily stores Harbor water, so 1049 during Moon, 1050 on return. All five map counts matched. Source and editor parity on 17 scripts. Restore points are published v78 and a local pre-change source archive. No full-place replacement.
