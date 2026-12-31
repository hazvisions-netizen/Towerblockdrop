# DA-117 checks · Ben · Studio · 31 December 2026

Shared place 133893526452208. Client candidate daea54a on Haz’s DA-127 platform.

| Check | Expected | Observed |
| --- | --- | --- |
| World safety | Keep the verified yard intact | Started at 1,080. Before the first client write, a guard caught 1,050. Haz recorded the move of 30 old skyline pieces in DA-116 v55. Industrial held 146, up from 116. Every scoped edit and subsequent Play/Stop check held at 1,050 with 249 Harbour, 40 Crowd, six pads and six hooks. |
| Two Studio clients | See the other character move and pose | Passed across two runs. Both clients measured the other moving over three studs and raising a shoulder at reveal and confirmed results. Studio probes drove movement and simulated leaving the menu and tutorial. |
| Late queue and disconnect | One active row, then two next round, then one | Passed in the second run. Delayed PLAY on a connected client. A test kick left one player and one row. Joining a live server over the internet remains untested. |
| Recovery | Return promptly and restore controls on respawn | Passed. Forced outside at (45,6,38), returned to (-28,8,27) in 0.15 s. Fresh character at the same spot with controls visible. |
| Character support | Gestures on both rigs | Observed R15 pointing and an R6 test avatar cheering. Original local joint poses use no external animation IDs. |
| Six-bay Safe drop | Compare RenderStepped intervals with the same stacks | 1452×812 desktop, one Studio player and five bots, Highrise. Before 17.41 ms p95 over 303 frames. After 17.46 ms over 300 frames with tutorial dismissed. Haz stored 30 skyline parts between measurements. A single run per build cannot establish a small performance difference. |
| Console | No new game errors | Studio denied Tutorial_v1 GetAsync and SetAsync with API access off. The deliberate test disconnect logged a kick. Access settings unchanged. |
| Camera and controls | Keep the rail clear of the impact view and keep touch controls off build cards | Inspected desktop, 390×844 and 844×390. Moved landscape Jump clear of StatCard and lowered portrait crowd in frame. Reduced motion went straight to the close view. Stick drag moved X from 4.26 to 17.41 without camera displacement. Keyboard D moved the character in building. |
| Touch jump after Ready | Lift off once on a grounded tap | Initial tap reached Jump but stayed at Y 8. Fixed in 369283a. Retested with simulated touch at 844×390, hidden in build, visible after Ready, Y 8 to 12.67. |

Still needs a physical phone, physical gamepad, a full server of avatars and live network play. Bots have towers but no character bodies.
