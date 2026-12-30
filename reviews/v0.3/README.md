# V0.3 · The Multiplayer Spectacle

Ben · 30 December 2026 · DA-035 · [d2e6d8a95c8077127e297718c58d2a0459dbb78c](https://github.com/hazvisions-netizen/Towerblockdrop/tree/d2e6d8a95c8077127e297718c58d2a0459dbb78c)

**[Watch the round with sound](ben-01-round.mp4)** · [Test results](testing.md) · [All screenshots](screenshots/)

One Studio player rebuilds with eight wooden floors against three bots. At 0:06 everyone gets an anvil. At 0:13 the wooden towers buckle. Watch the player switch to Bot1's surviving steel tower, see the zero-floor result and return to building. The separate [two-client run](ben-two-client.json) used two actual Studio clients.

![Anvils break the upper decks of two competing wooden towers](screenshots/ben-17-break.jpg)

## What changed since V0.2

The presentation now runs against the actual server, six-bay yard, HUD, payloads and floor models restored from main. The shared reveal leads into a timed countdown. The camera follows the selected roof through failure, with manual rival, overview and home views. Ball fragments stay close, the sofa spreads debris sideways and the anvil throws larger pieces. Short material sounds, settling, a win cue and a quieter motion option accompany the server result. No music, new content or server changes.

| Before on main | DA-035 |
| --- | --- |
| ![Header hides the anvil above the eight-floor tower](screenshots/ben-01-before.jpg) | ![Closer reveal frames the anvil below the shared message](screenshots/ben-04-reveal.jpg) |

| Moment | Evidence |
| --- | --- |
| Build | [Second floor](screenshots/ben-02-build.jpg) · [Eight-floor limit](screenshots/ben-03-full.jpg) · [Final second](screenshots/ben-05-countdown.jpg) |
| Bowling ball | [Mixed stack](screenshots/ben-07-mixed.jpg) · [Ball in flight](screenshots/ben-08-ball.jpg) |
| Portrait simulator | [Shared sofa](screenshots/ben-09-portrait.jpg) · [Breaking wood](screenshots/ben-10-sofa.jpg) · [Five-floor win](screenshots/ben-11-win.jpg) |
| Landscape simulator | [Budget and build controls](screenshots/ben-12-landscape.jpg) · [Countdown](screenshots/ben-13-countdown.jpg) |
| Reduced motion | [Arena overview](screenshots/ben-14-arena.jpg) · [Simultaneous drops](screenshots/ben-15-wide.jpg) · [Two steel floors left](screenshots/ben-16-reinforced.jpg) |
| Elimination | [Empty bay](screenshots/ben-06-collapse.jpg) · [Watching the winning bot](screenshots/ben-18-spectate.jpg) · [Rematch](screenshots/ben-19-rematch.jpg) |

## Integration

Evidence only on main. The [client modules](https://github.com/hazvisions-netizen/Towerblockdrop/tree/d2e6d8a95c8077127e297718c58d2a0459dbb78c/src/ReplicatedStorage/FirstDrop) are Impact, ImpactFX, HUD and View, wired by [DropClient](https://github.com/hazvisions-netizen/Towerblockdrop/tree/d2e6d8a95c8077127e297718c58d2a0459dbb78c/src/StarterPlayer/StarterPlayerScripts/DropClient.client.luau). This branch includes the DA-025/028 client work. Review it as a unit after DA-024. Reconcile Haz's DA-026 HUD and DA-027 object/material extensions before combining branches. The current cues cover only the three main payloads and five materials. No changes to shared Studio or live Roblox.

Outstanding checks include physical phone performance, touch input and long tied names. The simulator shows limited clearance between settings and the sofa. See [testing](testing.md) for limits.
