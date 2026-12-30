# DA-101 art pack

Original art for Drop Anything!, generated from scratch by `make_art.py` in Blender 5.3. No outside images, models or textures were used.

![Contact sheet](contact-sheet.png)

DA-102 uploaded these 24 images through Studio for Drop Anything! Use `rbxassetid://` followed by the image ID. Contact sheets are local previews.

## Material icons (256 x 256, transparent, for DA-098)

Full colour. Use with ImageColor3 white. Checked at 48, 32 and 24 pixels on navy.

| File | Material | Asset ID |
|---|---|---|
| icons/icon_wood.png | Wood | 117974697444581 |
| icons/icon_bamboo.png | Bamboo | 118037544353299 |
| icons/icon_brick.png | Brick | 94257214044435 |
| icons/icon_rubber.png | Rubber | 99050481353721 |
| icons/icon_concrete.png | Concrete | 132085198838334 |
| icons/icon_steel.png | Steel | 95847248369246 |

## Effect sprites (512 x 512, transparent, for DA-097)

| File | Use | Colour | Asset ID |
|---|---|---|---|
| vfx/shockwave_ring.png | Expanding ring on each floor hit | White, tint neon | 89583946893864 |
| vfx/shockwave_streaks.png | Second layer over the ring, bigger on the finale | White, tint | 122373855661710 |
| vfx/smoke_puff_01.png | Dust plume, pick one at random and rotate | White, tint to material | 102986700748038 |
| vfx/smoke_puff_02.png | Dust plume, pick one at random and rotate | White, tint to material | 120598006767027 |
| vfx/smoke_puff_03.png | Dust plume, pick one at random and rotate | White, tint to material | 105622074721433 |
| vfx/ground_cracks_01.png | Flat on the pad. Anvil crater and finale | White, tint orange to glow or navy for plain cracks | 120866884010079 |
| vfx/ground_cracks_02.png | Flat on the pad. Anvil crater and finale | White, tint orange to glow or navy for plain cracks | 91528982737811 |
| vfx/feather_01.png | Sofa and mattress | Full colour | 136422732998900 |
| vfx/feather_02.png | Sofa and mattress | Full colour | 71611564492983 |
| vfx/coin_front.png | Safe. Decorative only, never shown as a reward | Full colour | 111948488695297 |
| vfx/coin_side.png | Safe. Decorative only, never shown as a reward | Full colour | 139323341297016 |
| vfx/spring.png | Mattress | Full colour | 88284830668551 |

## Light, smoke and fire (transparent, for DA-102)

![Light sheet](contact-sheet-light.png)

Soft and realistic on purpose, for LightEmission and Bloom. Made by `make_light.py`.

| File | Size | Use | Colour | Asset ID |
|---|---|---|---|---|
| light/streak_thin.png | 512 | Hair-thin spark, head at the top. VelocityParallel | White, tint white to amber | 94289927069119 |
| light/glow_soft.png | 512 | Hot core and halo behind contact | White, tint | 80301608569961 |
| light/flare_cross.png | 512 | Contact flash, very short life | White, tint | 115009026882141 |
| light/ember.png | 128 | Drifting embers | White, tint amber | 114421421912204 |
| light/fireball_flipbook_4x4.png | 1024 | 16 frames, left to right then down, play once | Full colour | 94216350777907 |
| light/smoke_flipbook_4x4.png | 1024 | 16 frames, left to right then down, play once | Light grey, tint | 138960279916455 |
## Style

- Outline navy 20344B, about 3 percent of the canvas, on icons and objects. No outline on smoke, rings or cracks.
- Light from the upper left. Material colours come from `Materials.luau`.
- Transparent pixels keep the edge colour, so scaling does not add a dark or white fringe.

## Rebuild

`blender -b --factory-startup -P make_art.py` rebuilds everything. Add `-- brick coin_front` to rebuild only some.
