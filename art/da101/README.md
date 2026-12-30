# DA-101 art pack

Original art for Drop Anything!, generated from scratch by `make_art.py` in Blender 5.3. No outside images, models or textures were used.

![Contact sheet](contact-sheet.png)

Files only. Nothing here has been uploaded to Roblox yet, so there are no asset IDs. Add each ID to this table after upload.

## Material icons (256 x 256, transparent, for DA-098)

Full colour. Use with ImageColor3 white. Checked at 48, 32 and 24 pixels on navy.

| File | Material | Asset ID |
|---|---|---|
| icons/icon_wood.png | Wood | - |
| icons/icon_bamboo.png | Bamboo | - |
| icons/icon_brick.png | Brick | - |
| icons/icon_rubber.png | Rubber | - |
| icons/icon_concrete.png | Concrete | - |
| icons/icon_steel.png | Steel | - |

## Effect sprites (512 x 512, transparent, for DA-097)

| File | Use | Colour | Asset ID |
|---|---|---|---|
| vfx/shockwave_ring.png | Expanding ring on each floor hit | White, tint neon | - |
| vfx/shockwave_streaks.png | Second layer over the ring, bigger on the finale | White, tint | - |
| vfx/smoke_puff_01.png, 02, 03 | Dust plume, pick one at random and rotate | White, tint to material | - |
| vfx/ground_cracks_01.png, 02 | Flat on the pad. Anvil crater and finale | White, tint orange to glow or navy for plain cracks | - |
| vfx/feather_01.png, 02 | Sofa and mattress | Full colour | - |
| vfx/coin_front.png, coin_side.png | Safe. Decorative only, never shown as a reward | Full colour | - |
| vfx/spring.png | Mattress | Full colour | - |

## Light, smoke and fire (transparent, for DA-102)

![Light sheet](contact-sheet-light.png)

Soft and realistic on purpose, for LightEmission and Bloom. Made by `make_light.py`.

| File | Size | Use | Colour | Asset ID |
|---|---|---|---|---|
| light/streak_thin.png | 512 | Hair-thin spark, head at the top. VelocityParallel | White, tint white to amber | - |
| light/glow_soft.png | 512 | Hot core and halo behind contact | White, tint | - |
| light/flare_cross.png | 512 | Contact flash, very short life | White, tint | - |
| light/ember.png | 128 | Drifting embers | White, tint amber | - |
| light/fireball_flipbook_4x4.png | 1024 | 16 frames, left to right then down, play once | Full colour | - |
| light/smoke_flipbook_4x4.png | 1024 | 16 frames, left to right then down, play once | Light grey, tint | - |
## Style

- Outline navy 20344B, about 3 percent of the canvas, on icons and objects. No outline on smoke, rings or cracks.
- Light from the upper left. Material colours come from `Materials.luau`.
- Transparent pixels keep the edge colour, so scaling does not add a dark or white fringe.

## Rebuild

`blender -b --factory-startup -P make_art.py` rebuilds everything. Add `-- brick coin_front` to rebuild only some.