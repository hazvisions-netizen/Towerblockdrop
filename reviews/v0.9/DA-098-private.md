# DA-098 + DA-078 · Private build check

Ben · 30 December 2026 · HUD source 60a18ad. The [earlier branch review](DA-098.md) predates integration.

[Portrait clip with button presses and full drop](DA-098-private.mp4) · [Build and mode](screenshots/ben-098-release-build.jpg) · [Rejected Steel tap](screenshots/ben-098-release-locked.jpg) · [XP and streak](screenshots/ben-098-release-results.jpg) · [Landscape build](screenshots/ben-098-release-landscape.jpg)

### Functional checks

- In High Rise, three Steel, two Wood and one Brick cost 172. With 28 credits left, Steel still read ¢ 44. Repeated taps flashed credits red and rocked the tile. Six floors remained until impact. The local guard returns before send. The Safe broke one floor, five stood, +30 XP.
- Large-number fixture passed. At 390×844 the two 16 px unwrapped result lines measured 232 and 239 px wide in 366 px, including 999k level, 999k wins and 123k streak. Earlier automatic sizing shrank text and the row backgrounds intersected by 2 px. Both fixed.
- Press feedback uses UISounds.click with existing menu volume. Impact no longer plays its own release, contact or break sounds. Kept countdown and results. No DropSounds changes. Human audio review pending.
- Studio Play, one client plus five bots, no genuine multiplayer or physical phones. Layout probe sampled visible controls for clipping, overlap and minimum 44 px hit areas after phase changes. No settled layout failures in build, reveal, countdown, drop or results at 390×844, 844×390, 360×640, iPad 10th generation and 1920×1080. Screen resizing can still show previous geometry for one frame. Haz's portrait StatCard can obscure the 3D view. No changes to that component.

### Landscape timing

DevMode, same Studio machine, 844×390 viewport, six bays, eight Wood in the watched bay, Safe, normal speed, no recording. RenderStepped p95 for the old HUD was 36.40 ms over 166 frames. The new HUD measured 32.26 ms over 174 frames. A recorded repeat measured 33.10 ms. At 844×392 the same HUD and drop measured 17.40 ms over 302 frames. These matched runs preceded the harbour swap. The new HUD did not introduce the slowdown. A two-pixel change with the same UI restored normal pacing. Studio's exact viewport size affects frame pacing here. The underlying engine or display cause and physical phone performance remain unverified.

Final harbour checks, drop p95 in ms for portrait 17.46, landscape 32.70, small phone 17.43, tablet 17.48 and desktop 17.43. No Studio console errors observed. The clip and screenshots use the approved harbour. DevMode bots are not separate clients.

Tight Budget retest with 36 credits. A temporary server listener counted zero Steel requests from two rejected taps. Reduced motion produced red without rotation. No test instrumentation persisted. Restored normal speed, random objects and rule rotation, cleared bots and stopped simulation.
