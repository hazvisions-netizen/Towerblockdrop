# V0.1.1 · Gameplay foundations and acceptance

Ben · 30 December 2026 · [Test results](testing.md) · [Portrait playback, 16 seconds](ben-portrait.mp4) · [Review index](../README.md)

The V0.1 gameplay baseline (02977a7) is unchanged. The only runtime diff is [HUD.luau at 6f8b4257654f9a5fa88c80490dd7515b0a4ae279](https://github.com/hazvisions-netizen/Towerblockdrop/commit/6f8b4257654f9a5fa88c80490dd7515b0a4ae279) on ben/DA-011-mobile-layout. Studio version 5 contains that candidate, unpublished. This review on main is evidence for the candidate, not approval to integrate it. DA-014 closed after the independent ChatGPT review of the V0.1 workflow, screenshots, tests and recording reported by Ben. That approval covers the workflow only.

## DA-011 · Compact results

The compact header uses slightly more horizontal space and removes excess spaces between labels. The reward and next-round timer now fit on their respective lines for the tested solo account. The captures show separate drops with different HP totals.

| Before · isolated star and wrapped timer | After · single-line labels |
| --- | --- |
| ![Before](screenshots/ben-landscape-before.jpg) | ![After](screenshots/ben-landscape-after.jpg) |
| ![Steel build](screenshots/ben-landscape-build.jpg) | ![Countdown](screenshots/ben-landscape-countdown.jpg) |
| Three steel floors use all credits. | The countdown leaves the sofa visible. |

| Portrait build | Countdown | Results | Solo overview |
| --- | --- | --- | --- |
| ![Five floors](screenshots/ben-portrait-build.jpg) | ![Ball release](screenshots/ben-portrait-countdown.jpg) | ![Three survived](screenshots/ben-portrait-results.jpg) | ![One occupied plot](screenshots/ben-portrait-arena.jpg) |
| One of each material, 10 credits left | Two seconds to release | Three steel floors and 177 HP | Arena button shows all six bays |

## Outstanding

DA-003 is blocked on two-client tests (DA-016). DA-002, DA-004 and DA-011 await independent testing. See DA-017 for timing gaps, DA-021 for physical phones and DA-012 / DA-018 for the zero-survivor #1 defect. No scoring, damage, camera or round changes. See [live register](../../docs/TASKS.md).

## V0.2 proposals for review only

The independent review requested more satisfying destruction, a closer impact camera, material-specific debris and effects, clearer anticipation before release, more competitive results and a distinctive destruction testing facility. No V0.2 work started.
