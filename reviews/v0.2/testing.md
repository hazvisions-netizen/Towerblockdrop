# V0.2 prototype test log

Ben · Studio Play Client, unpublished disposable baseplate, simulated iPhone 13 landscape and portrait. Captured 2026-12-30. No physical device test.

## Presentation replays

Each row uses a fixed result from the existing server Damage module. The rig supplies these outcomes directly. It does not calculate or award a score. [Exact inputs and outputs](fixtures.json), bottom floor first.

| Payload | Input | Outcome supplied | Visual check |
| --- | --- | --- | --- |
| Ball | Steel, rubber, wood, brick, wood ×2 | 3 standing, 201 HP | Matched reference and tracking replay, same design and result. Closer framing visible. |
| Sofa | Concrete, wood, brick, rubber, concrete, wood ×2 | 5 standing, 357 HP | Wide landing, partial break and survival label visible. |
| Anvil | Steel ×3 | 2 standing, 98 HP | Steel sparks visible in portrait. |
| Anvil | Wood ×8 | 0, 0 HP | Entire stack collapsed. NO SURVIVORS and no rank. |
| Sofa | Wood, brick, wood, rubber | 2 standing, 169 HP | Rubber cap and rebound visible. |

- Full wood collapse peaked at 39 added cosmetic parts. Reduced motion peaked at 7. Both had zero remaining at 8 seconds. The new cap of 48 excludes existing Effects chips. No full arena or device frame-time comparison.
- Six built-in Roblox sound samples loaded. Volume stepping reached mute and returned to 65%. Final MP4 decoded with audio, 54.63 seconds, peak −5.5 dB. No external music. Custom mix uses locally played engine assets, not redistributed source audio files.
- The rig used simplified labels, a stand-in camera driver and fixed outcomes. The full game install and later bulk module load were rejected by automatic review. Full HUD, touch targets, camera obstruction near cranes, six-bay effects and multi-client audio remain untested. Test those after the gate clears.

## Separate multiplayer check on the baseline

[DA-016 / DA-017 trace](../v0.1.1/ben-two-client.md) at 3dd9d1c. Two Studio clients saw separate budgets (130 and 100), only sender edits, Ready lock and a single synchronized anvil reveal. Both payloads were in each overview camera’s frustum. No multiplayer video was captured. No bot substitution. Empty-server WAITING was not directly timed.

## Pacing

The baseline was 31.6 seconds. An intact tower reaches first contact after about 1.17 seconds, leaving much of the five-second drop window for settling. An eight-layer collapse takes about 3.9 seconds to reach bottom. Propose testing a shared end time based on the longest confirmed collapse plus a short settling interval with Haz. Even removing the entire six-second drop and resolution would leave about 25.6 seconds. Keep the build window until multiplayer evidence supports a change. No authoritative timing edits.
