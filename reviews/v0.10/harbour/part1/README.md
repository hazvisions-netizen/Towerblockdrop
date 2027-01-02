# The lagoon · DA-134 part 1

Ben · 2 January 2027 · [Branch 3845a45](https://github.com/hazvisions-netizen/Towerblockdrop/tree/3845a45) · [Art and origins](https://github.com/hazvisions-netizen/Towerblockdrop/tree/3845a45/art/harbour)

[Watch one round with game audio](round.mp4) · 21.77 s · Studio phone simulation, one player and five bots. The player builds eight floors with scripted taps and readies early. All six towers face the anvil. The ship moves on the reveal signal so early READY still gets the pass. The clip includes the end of reset and the clear after results.

![The two art references above the old and new crowd views](compare.jpg)

Top two rows pair Ben's references on the left with the local arch study and real reveal on the right. Bottom row uses matching crowd framing without HUD. The real camera puts more tower in front of the ship than the reference. The three boats and their jets are easiest to see through the gaps. I would make the near cliffs and waterline read as one continuous coast before adding more village detail.

## Landscape gallery

| View | What to look for |
|---|---|
| [Old harbour](old.jpg) · [Lagoon](crowd.jpg) | Six eight-floor towers. Compare skyline, width of the arch and negative space above the cranes. |
| [Building](building.jpg) · [Left bay](bay1.jpg) · [Right bay](bay6.jpg) | Shallow shelf, fish silhouettes, tugs and the beach. Outer framing checks used the existing View function with eight-floor targets in Play. |
| [Ship at the arch](arch.jpg) · [Anchor and bow](ship.jpg) | Study camera. Railings, stack heights, vegetation and bow foam. |
| [Entry](pass1.jpg) · [Broadside](pass2.jpg) · [Bridge passing](pass3.jpg) | Same early-ready reveal, slowed in Studio for stills. All towers full. The hull spans about 62% of the phone width early in the pass. |
| [Countdown](countdown.jpg) · [Impact](drop.jpg) · [Results](results.jpg) | Stern moves left. Ship is hidden by drop. Check the front tyres and floats under the results. |
| [Tug](tug.jpg) · [Mooring](corner.jpg) | Water cannon, tyres, toolbox, coffee, gull, rope and crab. |
| [Left](left.jpg) · [Right](right.jpg) · [Open sea](reverse.jpg) | Shore and reverse-angle checks. The village and the cliff faces remain rough. |
| [Terrain](TerrainWater.jpg) · [Custom surface](CustomWater.jpg) | Early same-camera test before the coast and private textures. The surface kept its moving highlights where terrain flattened out. Terrain was confined to Play. |

## Checks

- Local Harbour134.rbxl only. Disabled HarbourNew in SceneryStore. CheckYard passed with 1,050 yard parts, 1,050 backup, 249 original Harbour and 22,197/22,197 new parts. All 61 sources and editor buffers matched the branch. Viewer storage label exists only in the test file. No shared map change.
- One client, five DevMode bots. Consecutive rounds 2–4 reached results and reset with six stacks of eight at reveal and all six materials represented. Additional desktop and reduced-motion rounds. Studio iPhone 13, 844 × 390 landscape, scaled capture with safe insets. Desktop 1452 × 812. Studied bow, sides, stern, arch and boats up close, plus a sweep of the shore and reverse view. No gameplay camera edits.
- Switched from the lagoon to Rooftop, Moon, Everest, Underwater and the original Harbour and back through MapSwitcher. The cover closed each time. Lagoon sky and 13.65 daylight returned. Original Harbour restored its 249 parts, 14:00 light, sea and baseplate. Five images reported Success, horn length 4.71 seconds. Studio reported temporary texture delivery warnings immediately after upload. They cleared on the final run. A diagnostic looked for LagoonFX on the old map and errored in AssistantCommand. No new game-script errors observed. Restored device and DevMode.
- Fixture passed 14 cold starts across seven phases with normal and reduced motion plus failed setup with a missing tide. Checked carrier visibility, position and sky cleanup. This does not prove genuine new-client timing, spectator network behaviour, every possible viewing angle or real phone performance.
- One paired 100-frame Studio sample during six-tower building. Old median / p95 16.6 / 17.9 ms, lagoon 35.7 / 40.3 ms. Studio total memory 3,272 / 3,384 MB. This exceeds the 8 ms allowance. Profile before release. No detail stripped. Studio used Soft lighting.

## Two visual reviews

1. Compared with the approved pictures and [Everest](../../everest/part2/crowd.jpg) and [Sunken Kingdom](../../underwater/part2/crowd.jpg). Split boxy cliff faces, brought the falls forward, raised submerged reef detail, deepened the short red bow and moved the toolbox away from existing cargo. Checked the revised arch, bow, deck and six-tower reveal.
2. Replaced the temporary sky and caustics with the five private images, brought tugs away from the beach, broke up the empty reverse horizon, added skiffs in empty side water and moved the front fenders to the actual outer slab at Z 51. Rechecked full rounds and both edges. The arch reads best in the wide view. Some ledges are still angular and the beach needs a more natural shore.

Awaiting Ben's approval. The old Harbour stays active. Small surprises, ghost ship, fish cam and the map swap are outside part 1.
