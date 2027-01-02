# Demolition Show menu and tutorial

V0.10 · Ben · DA-144, DA-155 and DA-151 · 2 January 2027 · [source 3e6065e](https://github.com/hazvisions-netizen/Towerblockdrop/commit/3e6065e2991b834cf0eb03fcc5f36efa344e1fdf)

Local Studio review for Ben and Claude. The shared place and published v86 are unchanged. All phone images are Studio simulations.

![Approved menu on the left and the running Harbour menu on the right](comparison.jpg)

The menu uses the current map and the player's own avatar, so clothing and progress differ from the reference. The local show opens with the sofa. The winner crown stays out of the menu. The orange PLAY button dismisses the show immediately. The other controls open the five panels below.

## Recordings

- [Live menu, 15 seconds](menu.mp4) · Harbour with game effects audible. Background music paused for capture.
- [Button presses and panels](buttons.mp4) · navigation in landscape.
- [First tutorial](tutorial.mp4) · from material selection through the result.
- [New narrow loss](narrow-loss.mp4) · Moon, three floors held against four. [Result](narrow.jpg).

## Screens

[Countdown](home.jpg) · [First hit](crash.jpg) · [Reaction](burst.jpg) · [Rooftop](rooftop.jpg) · [Moon with reduced motion](moon.jpg) · [Everest](everest.jpg) · [Underwater](underwater.jpg)

| Panel | What to check |
| --- | --- |
| [Party](party.jpg) | [Empty code](invalid.jpg) and [Studio create response](create.jpg) |
| [Spin](spin.jpg) | [Result](spun.jpg) and [ready dot cleared](postspin.jpg) |
| [Shop](shop.jpg) | Shield Floor art, purchases off, no placeholder cosmetics |
| [Me](me.jpg) | Player progression and [long name](long.jpg) |
| [Settings](settings.jpg) | [Controls](options.jpg), volume, reduced motion, tips and replay |

### Tutorial

[Approved reference](../../../art/reference/ui-styles/tutorial-approved.jpg) · [WOOD](wood.jpg) · [READY](ready.jpg) · [Stats](stats.jpg) · [Resume at countdown](resume.jpg) · [Unobstructed hit](hit.jpg) · [Survival](win.jpg) · [Wipeout](wipeout.jpg)

![Real tutorial steps in the simulated landscape viewport](steps.jpg)

## Local checks

| Expected | Observed | Result |
| --- | --- | --- |
| PLAY works throughout the show and cleans up | Initial close plus ten reopens at different times from 0.91 to 4.85 seconds, including impact. No remaining demo, stuck camera, blur or continuing menu track after fade. | Pass |
| Menu remains usable while loading | In a Play-only fixture we held back the character and profile. SHOP and PLAY worked before either arrived. In a separate run the presenter appeared and XP updated to 135 / 350 on delivery. | Pass, simulated delay |
| Menu hides gameplay on arrival | Replayed WAITING, BUILDING, OBJECT_REVEAL, COUNTDOWN, DROP, RESOLUTION, RESULTS and RESET snapshots. PLAY stayed available, gameplay stayed behind the menu. | Pass, phase fixtures |
| Spin readiness and daily limit | Awarded XP and removed dot. A second call in isolated server testing returned already spent without another award. No changes to prices, products or purchase switches. | Pass in Studio |
| Tutorial follows the real targets | First play showed 0/8 then 1/8, READY and stats. SKIP dismissed all five simulated states. Live menu interruption resumed on countdown. Replay and show tips worked. No automatic repeat next round. | Pass |
| Both endings keep results visible | Harbour win with three floors and 26 XP, separate single Wood floor wiped out by the safe. Moon narrow loss kept the standings visible. | Pass |
| Three complete bot rounds on different maps | One Studio client and three bots, normal speed with map and sofa selected in DevMode. Rooftop, Moon and Everest each finished 3/3 against 4/4, 0/2 and 0/3. | Pass |
| Calm mode and settings | Volume set to zero. Reduced motion held the camera still through a sampled 2.6 seconds, without the flying wreckage. Music paused for clips, no calibrated audio test. | Visual pass |
| Local world and console | CheckYard before and after, 1,050 yard parts, six pads and hooks, all five map counts matched. No new game-script errors in final runs. DevMode reset, Play stopped and simulator returned to default. | Pass |

### Layout evidence

- 667×375 · [Menu](smallmenu.jpg), [tip](smalltip.jpg), [wheel and odds](smallspin.jpg), [four-digit wins and no remaining unlock](wins.jpg).
- 844×390 · [Left notch](menu.jpg), [right notch](right.jpg), [right tip](rightTip.jpg).
- 932×430 · [Menu](large.jpg), [READY](large-ready.jpg).
- 1080×810 · [Tablet](tablet.jpg), [tip](tabletTip.jpg).
- 1920×1080 · [Desktop](desktop.jpg), [tip](desktopTip.jpg).

Harbour menu at simulated 844×390, 319 unrecorded PreRender samples on the Studio host, median 16.67 ms and p95 17.33 ms. An earlier run during an Everest results transition and map change measured 27.94 ms median and 32.17 ms p95 across 109 frames. The scenes and background load differ. These figures do not predict phone performance.

### Scope and remaining checks

MainMenu, MenuLogo, MenuBackdrop, SpinPanel and PartyPanel use the existing UI kit. HUD, Tutorial and TutorialTips bind cues to the live controls. Progression adds a private UTC spin-ready day to the existing snapshot. No new reward rules or save format, solo practice, map or lighting edits.

Awaiting Ben and Claude's review. Studio pointer input and device emulation do not cover physical touch, gamepad navigation or phone frame time (DA-149). No genuine multiplayer late joins, live party travel or invites (DA-075), throttled network, separate R6 run or live cross-session persistence test. No purchases attempted.
