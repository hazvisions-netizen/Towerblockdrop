# V0.4 · Build. Break. Repeat.

Ben · 30 December 2026 · DA-037 · [Combined candidate](https://github.com/hazvisions-netizen/Towerblockdrop/tree/315e45ce8238032a5504108f18a2a82bad7629ec)

**[Watch the 25-second round with audio](ben-round.mp4)** · [Before and after](comparison.md) · [Test results](testing.md)

Build eight floors in bay 03, then watch the safe break through the top four. The wood tower next door falls completely. The gold plate marks your four-floor win as the next build opens. Recorded with one Studio player and four bots. [Two real Studio clients were tested separately](ben-clients.json).

![Safe impact on adjacent towers](screenshots/ben-02-safe.jpg)

| Moment | Evidence |
| --- | --- |
| Competition | [Five occupied bays](screenshots/ben-arena4.jpg) · [Local build](screenshots/ben-01-build.jpg) · [Victory](screenshots/ben-03-celebration.jpg) |
| Anvil | [Reveal](screenshots/ben-anvil4.jpg) · [Deck failure](screenshots/ben-break4.jpg) · [Zero floors](screenshots/ben-end4.jpg) · [Watching the winning bot](screenshots/ben-spectate4.jpg) |
| Ball | [Focused contact](screenshots/ben-ball4.jpg) · [Three floors left](screenshots/ben-partial4.jpg) |
| Phone simulation | [Portrait build](screenshots/ben-08-portrait-build.jpg) · [Landscape build](screenshots/ben-07-landscape.jpg) · [Sofa](screenshots/ben-portraitsofa.jpg) · [Broad breakup](screenshots/ben-portraitbreak.jpg) · [Five standing](screenshots/ben-portraitresult.jpg) |

## Combined source

[315e45ce8238032a5504108f18a2a82bad7629ec](https://github.com/hazvisions-netizen/Towerblockdrop/tree/315e45ce8238032a5504108f18a2a82bad7629ec) combines main b172d46 with V0.3 d2e6d8a reconciled in 7896612. Haz's spawn, DevMode, sync batching, onboarding (72993e1), safe and bamboo (cdb6698), and analytics (e4b8d80) remain in place. [FirstDrop](https://github.com/hazvisions-netizen/Towerblockdrop/tree/315e45ce8238032a5504108f18a2a82bad7629ec/src/ReplicatedStorage/FirstDrop) contains Models, YardDetail, Effects, Impact, ImpactFX, View and HUD. [DropClient](https://github.com/hazvisions-netizen/Towerblockdrop/tree/315e45ce8238032a5504108f18a2a82bad7629ec/src/StarterPlayer/StarterPlayerScripts/DropClient.client.luau) connects them. No server, economy or balance edits.

DA-024 is closed. DA-037 awaits reviewed integration. Use this candidate instead of merging the older presentation branches separately. Shared Studio and live Roblox are unchanged. YardDetail reuses the crate and barrier geometry and colours from Haz's [DA-029 Blender recipe](https://github.com/hazvisions-netizen/Towerblockdrop/blob/0bc6de3e13671b4c282b6ad1ef51958c7e129892/assets/blender/da-029/props.py) as native parts. Haz retains the FBX import. Bamboo balance was flagged to Haz in the register.
