# V0.2 · The Big Impact Update

**Isolated client prototype · Ben · 30 December 2026**

[Watch the 55-second replay with audio](ben-impacts.mp4) · [Evidence and limits](testing.md) · [Two-client log](../v0.1.1/ben-two-client.md)

The camera follows the falling object down the stack. Wood splinters, masonry throws dust, rubber rebounds and steel sparks. Contact and break cues follow the supplied hit states. Sound focuses on one bay. The candidate HUD adds volume and reduced motion, names the winner and distinguishes a collapsed stack from a standing one. The building controls, scoring and server clock are unchanged.

The video is a **Studio client replay on a disposable platform**. The towers, payload shells and labels are stand-ins. They use five recorded outputs of the existing Damage module and the new presentation code. This is not a multiplayer recording or an integrated arena build. Early takes precede small framing and text adjustments. No new music.

## Same six floors and bowling ball

| Reference framing | Prototype framing |
| --- | --- |
| ![Reference camera](screenshots/ben-reference.jpg) | ![Follow camera](screenshots/ben-ball.jpg) |
| Original distance formula on the test stand. | The camera advances at contact. Both inputs leave three floors. |

## Impacts

| Sofa · mixed stack | Anvil · steel |
| --- | --- |
| ![Sofa on wood](screenshots/ben-sofa.jpg) | ![Steel sparks](screenshots/ben-anvil.jpg) |
| ![Five floors standing](screenshots/ben-survival.jpg) | ![Rubber compression](screenshots/ben-rubber.jpg) |
| Five floors survive the wide sofa. | A separate sofa drop compresses the rubber cap. |
| ![Wood collapse](screenshots/ben-collapse.jpg) | ![No survivors](screenshots/ben-defeat.jpg) |
| Anvil penetrates eight wood floors. | No rank or win appears for a wipeout. |

## Handoff

Prototype commits d76711e and 37b80e6 on `ben/DA-028-impact-prototype`, based on main through 343ce7d. See [Impact](https://github.com/hazvisions-netizen/Towerblockdrop/blob/9d11e08d3e48f4013fe6f50c5ab1e953c1717a62/src/ReplicatedStorage/FirstDrop/Impact.luau), [ImpactFX](https://github.com/hazvisions-netizen/Towerblockdrop/blob/9d11e08d3e48f4013fe6f50c5ab1e953c1717a62/src/ReplicatedStorage/FirstDrop/ImpactFX.luau), [View](https://github.com/hazvisions-netizen/Towerblockdrop/blob/9d11e08d3e48f4013fe6f50c5ab1e953c1717a62/src/ReplicatedStorage/FirstDrop/View.luau), [HUD](https://github.com/hazvisions-netizen/Towerblockdrop/blob/9d11e08d3e48f4013fe6f50c5ab1e953c1717a62/src/ReplicatedStorage/FirstDrop/HUD.luau) and [DropClient](https://github.com/hazvisions-netizen/Towerblockdrop/blob/9d11e08d3e48f4013fe6f50c5ab1e953c1717a62/src/StarterPlayer/StarterPlayerScripts/DropClient.client.luau) on that branch. DA-024 still gates DA-025 and DA-028 integration. No shared place update.
