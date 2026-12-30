# V0.6 · Visual integration review

Haz · 2026-12-30 · Gameplay baseline [f0910ea](https://github.com/hazvisions-netizen/Towerblockdrop/tree/f0910ea3d56d1237faba5f0cbdf8279101093f9d) (last source change b877cb2, DA-104) · Team Create place 133893526452208, version 39

DA-051 reviews environment and payload presentation together, on the current yard (DA-046, DA-029, DA-079, DA-104) with the current payloads (DA-047, DA-080) and tower materials (DA-081). Ben's DA-048 to DA-050 work is cited from [V0.7](../v0.7/README.md). Solo Studio Play with DevMode bots only. No multiplayer or real-device coverage is claimed.

## Features reviewed

- Six bays on a toy-industrial yard: pads, colour bay rings, cranes centred behind each tower (DA-104), three-layer skyline, walkways, hazard edging and edge props (DA-079), arena props (DA-029).
- Six payloads hanging on crane cables (one lifting eye, or a two-point sling on Sofa and Mattress), released on DROP with the cables reeling up (DA-080).
- Six tower materials with one bold signature each (DA-081).

## Differences from the previous visuals

- Cranes were 6 studs lower and stood 9 studs to the left of each bay; payloads could clip the hook on tall towers. Now raised, centred and with a hang capped 0.8 studs under the hook.
- The skyline was flat slate boxes; it is now layered warehouses, container stacks and water towers.
- Floors differed only by colour and support shape; each now has a readable signature.

## Captures

| File | Caption |
| --- | --- |
| [haz-01](screenshots/haz-01-bowling-ball-hang.jpg) / [haz-02](screenshots/haz-02-bowling-ball-impact.jpg) | Bowling Ball hanging on its cable over bays 3 and 4, then at impact |
| [haz-03](screenshots/haz-03-sofa-hang.jpg) / [haz-04](screenshots/haz-04-sofa-impact.jpg) | Sofa on a two-point sling, then at impact |
| [haz-05](screenshots/haz-05-anvil-hang.jpg) / [haz-06](screenshots/haz-06-anvil-impact.jpg) | Anvil hanging, then at impact |
| [haz-07](screenshots/haz-07-safe-hang.jpg) / [haz-08](screenshots/haz-08-safe-impact.jpg) | Safe hanging, then at impact |
| [haz-09](screenshots/haz-09-mattress-hang.jpg) / [haz-10](screenshots/haz-10-mattress-impact.jpg) | Mattress on a two-point sling, then at impact |
| [haz-11](screenshots/haz-11-kettlebell-hang.jpg) / [haz-12](screenshots/haz-12-kettlebell-impact.jpg) | Kettlebell hooked through its handle, then at impact |
| [haz-13](screenshots/haz-13-yard-before-wide.jpg) / [haz-15](screenshots/haz-15-yard-after-wide.jpg) | Yard before DA-079 and after DA-079 plus DA-104 (wide) |
| [haz-14](screenshots/haz-14-yard-before-game.jpg) / [haz-16](screenshots/haz-16-yard-after-game.jpg) | Same, from the gameplay angle (haz-16 predates the DA-104 crane centring) |
| [haz-17](screenshots/haz-17-materials-before.jpg) / [haz-18](screenshots/haz-18-materials-after.jpg) | Six materials before and after DA-081 (before/after taken before DA-104) |
| [haz-19](screenshots/haz-19-rubber-steel-closeup.jpg) | Rubber bumpers and Steel hazard edge close up |

Missing: multiplayer spectating and real phone captures (need a second human client and a device). Results and menu screens are covered in V0.7 and DA-085 to DA-100 evidence.

## Original assets

| Asset | Source | How made |
| --- | --- | --- |
| Traffic cone, crate stack, jersey barrier | [assets/blender/da-029](../../assets/blender/da-029/README.md) (`props.py`, `.blend`, `.fbx`) | Original, built by Haz in Blender from a script |
| Yard, pads, cranes | `studio/BuildYard.luau`, `studio/CenterCranes.luau` | Code-built primitives |
| Playground and bay totems | `studio/BuildPlayground.luau` | Code-built primitives |
| Skyline, walkways, bay rings, edge props | `studio/RefineYard.luau` | Code-built primitives |
| Payloads 1 to 6, tower floors | `src/ReplicatedStorage/FirstDrop/Models.luau` | Code-built primitives |
| Menu icons | uploaded image assets 139272952691611, 127392022150487, 73178258437264, 100484131653578, 100736707386041 | Original, drawn by Haz with PIL (DA-089) |

No third-party models are used in the yard, payloads or floors.

## Known issues and open tasks

- DA-103 (Ben): YardDetail crane trim still uses the old crane positions, so the orange pulley cap and the navy counterweight sit off the centred cranes.
- Real phone readability and frame time: not tested.
- Multiplayer spectating of other bays: not tested in this pack (bots only).
- DA-082 and DA-084 (Ben) build impact and lighting on top of this geometry.

## Source paths

`studio/BuildYard.luau`, `studio/CenterCranes.luau`, `studio/RefineYard.luau`, `studio/BuildPlayground.luau`, `studio/PlaceArenaProps.luau`, `src/ReplicatedStorage/FirstDrop/Models.luau`, `Effects.luau`, `Objects.luau`.

See [testing.md](testing.md).
