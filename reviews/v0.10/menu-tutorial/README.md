# Demolition Show menu and tutorial

V0.10 · Ben · DA-144, DA-155 and DA-151 · 2 January 2027 · [source 05d522c](https://github.com/hazvisions-netizen/Towerblockdrop/commit/05d522cb7689f720f4c37fb4db57a83b862070c4)

Part 1 is ready for Ben's GO. Local Studio only. The shared place and published v86 are unchanged. All phone images are Studio simulations.

![Approved menu on the left and the running Harbour menu on the right](comparison.jpg)

The menu uses the current map and the player's own avatar, so clothing and progress differ from the reference. The local show opens with the sofa. The winner crown stays out of the menu. The orange PLAY button dismisses the show immediately. The other controls open the five panels below.

## Recordings

- [Four consecutive smashes, 21.8 seconds](menu.mp4) · Harbour with game effects audible. Background music paused for capture.
- [All five panels, 26.6 seconds](buttons.mp4) · landscape navigation with game sounds. Both new clips have AAC stereo audio.
- [First tutorial](tutorial.mp4) · from material selection through the result.
- [New narrow loss](narrow-loss.mp4) · Moon, three floors held against four. [Result](narrow.jpg).

## Screens

[Countdown](home.jpg) · [First hit](crash.jpg) · [Cheer](burst.jpg) · [Settled rubble](rubble.jpg) · [Rooftop](rooftop.jpg) · [Moon](moon.jpg) · [Everest](everest.jpg) · [Underwater](underwater.jpg)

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

## Second visual round

![Impact, rubble, cheer and the five panels](review.jpg)

The approved tutorial and front composition stay in place. This pass changes MenuBackdrop, MenuLogo, MainMenu, SpinPanel and PartyPanel. The staged show is client-only. The spin and shop still rely on server data. No new product, reward, save or lighting changes.

- [First comparison](pass1.jpg) → [second comparison](pass2.jpg). Cleared the wheel pointer, reframed the shield, separated party feedback from its buttons, enlarged the stats and fixed the bottom hazard tape. Reframed all three cameras so the wreck clears the level card.
- [Second comparison](pass2.jpg) → [recheck](target.jpg). Kept wheel values upright, gave the presenter a brighter backdrop, detailed the two supporting party figures, reframed the bay and confetti previews and strengthened the volume and motion controls. Settings has no reference panel. [Enlarged icons](icons.jpg) show the final outline corrections after the comparisons.

| Local Studio check | Actual result |
| --- | --- |
| Panel fit and close buttons | Opened and closed all five at [667×375](layout667.jpg), [844×390 left](target.jpg) and [right](layout844right.jpg), [932×430](layout932.jpg), [1080×810](layoutTablet.jpg) and [1920×1080](layoutDesktop.jpg). No panel clipped. Smallest observed front text bounds at 844 were 15 px high. The layout sheets precede the final outline corrections. |
| Avatar and camera | Own R15 avatar and Studio-created [R6 with large hat](r6.jpg), [R6 profile](r6-me.jpg) and [tall R15 test rig](tall.jpg). An accessory covering the eyes still does so in the preview. Not an exhaustive bundle test. |
| PLAY during collapse and cleanup | Ten menu reopens, ten exits. First dismissal 2.967 s into the sequence with debris in flight, other exits 1.051–1.105 s. No remaining MenuDemo or visible hub, music stopped after fade. [Calm mode](menu.jpg) held the same camera without debris. |
| Shop unavailable and retry | Live switch stayed off. In an isolated copy of the offer function with a mock price reader, the first call failed, PRICE UNAVAILABLE appeared, retry succeeded after 15 seconds. BUILDING → RESET restored the fixture price from BETWEEN ROUNDS. No purchase attempt or live price test. |
| SPIN, PARTY, ME | Wheel, award and profile agreed on +25 XP. Empty code validation and Studio-only create response visible. Tested [9,999 wins](wins.jpg) and long name using temporary display data. |
| Maps and world | DevMode mapnow switched through all five maps while the menu was open. [Harbour](harbour.jpg) returned. No new game-script errors in final Play. CheckYard OK with 1,050 permanent parts and all five counts. DevMode reset, simulator back to default, Play stopped. Local file saved with five matching script sources and editor buffers. |

## Earlier tutorial and integration checks

The following results came from the [approved first review](https://github.com/hazvisions-netizen/Towerblockdrop/tree/0850d1899c707dff550d335e30bd47316ee15f1b/reviews/v0.10/menu-tutorial). Earlier performance samples are not measurements of this revision.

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

- 667×375 · [Menu](smallmenu.jpg), [tip](smalltip.jpg), [wheel and odds](smallspin.jpg), [four-digit wins in this revision at 844×390](wins.jpg).
- 844×390 · [Left notch](menu.jpg), [right notch](right.jpg), [right tip](rightTip.jpg).
- 932×430 · [Menu](large.jpg), [READY](large-ready.jpg).
- 1080×810 · [Tablet](tablet.jpg), [tip](tabletTip.jpg).
- 1920×1080 · [Desktop](desktop.jpg), [tip](desktopTip.jpg).

Harbour menu at simulated 844×390, 319 unrecorded PreRender samples on the Studio host, median 16.67 ms and p95 17.33 ms. An earlier run during an Everest results transition and map change measured 27.94 ms median and 32.17 ms p95 across 109 frames. The scenes and background load differ. These figures do not predict phone performance.

### Scope and remaining checks

MainMenu, MenuLogo, MenuBackdrop, SpinPanel and PartyPanel use the existing UI kit. HUD, Tutorial and TutorialTips bind cues to the live controls. Progression adds a private UTC spin-ready day to the existing snapshot. No new reward rules or save format, solo practice, map or lighting edits.

Awaiting Ben's GO before Team Create. Studio pointer input and device emulation do not cover physical touch, gamepad navigation or phone frame time (DA-149). No genuine multiplayer late joins, live party travel or invites (DA-075), throttled network or live cross-session persistence test. No purchases attempted.

## Approved menu icons · 2027-01-02

[Home](leftHome.jpg) · [Party](leftPARTY.jpg) · [Spin](leftSPIN.jpg) · [Shop](leftSHOP.jpg) · [Me](leftME.jpg) · [Settings](leftSETTINGS.jpg)

[All 36 screens](icon-layouts.jpg) in Studio, top to bottom 667×375, 844×390 right, 932×430, 1080×810, 1920×1080 and 844×390 left. Each panel opened and closed. Labels and red badge clear, no visible clipping or pink fringe. PARTY worked during the first image load. Roblox iPad action textures 97166756 and 97166444 timed out locally. Menu image loaded successfully. No physical device test.

Source 4982cee uses [Ben’s sheet](../../../art/da144/menu-icons.png), decal 113887235585090, image 132313062822458, same creator as the game sheet. Rewards stays reserved. Private spin availability only, same prize order and odds. Recheck real invitations in DA-075, devices in DA-149 and late joins in DA-159.
