# Audio sources

All audio is Roblox-licensed library audio (ProSoundEffects, APM Music via APMOfficial), Roblox-made, or Roblox engine sounds. No re-uploads by other users.

## UI and menu (DA-086, DA-087, `FirstDrop/UISounds`)

| Use | ID | Source |
| --- | --- | --- |
| Hover | 10066931761 | RBLX UI Hover 01 (Roblox) |
| Click | 15675059323 | Roblox_UI_Bright_Click (Roblox) |
| Menu music | 131975785801529 | "silly happy energetic playful background" (DistrokidOfficial) |

## Destruction set (DA-093, `FirstDrop/DropSounds`, triggered from `FirstDrop/Effects`)

| Layer | IDs | Source |
| --- | --- | --- |
| Crane release | 9125819208, 9116541162 | ProSoundEffects metal impacts and clangs |
| Payload whoosh | 9120724273, 9120724450, 9120728453 | ProSoundEffects Whoosh Giant Swish By |
| Impact body, heavy payloads (Anvil, Safe, Kettlebell) | 9116488438, 9118588165 | ProSoundEffects Meaty Thud 2, Rock Drop On Concrete |
| Impact body, light payloads | 9117972730, 9118588165 | ProSoundEffects Punch Thud 1, Rock Drop On Concrete |
| Wood break | 9120805690, 9120861156, 9120861396 | ProSoundEffects Wood Break and Wood Drop Cracking |
| Bamboo break | 9120861591, 9120862720 | ProSoundEffects Wood Drop Cracking, pitched up |
| Brick break | 9125869548, 9125869505, 9119044475 | ProSoundEffects Rock Drops Smashes, Shale Break 5 |
| Concrete break | 9118588165, 9119037874 | ProSoundEffects Rock Drop On Concrete, Shale Break 15 |
| Steel break | 9116541162, 9116521880, 9125819216 | ProSoundEffects Metal Clanging, Metal Bangs 2, metal impact |
| Rubber | rbxasset://sounds/action_jump.mp3, 9117972730 | Roblox engine sound, ProSoundEffects Punch Thud 1 |
| Debris tail | 9119037874, 9120849469, 9118770617 | ProSoundEffects Shale Break 15, Wood Drop 1, Sand Silt 2 |
| Win sting | 1847254868 | APM Music "Mini Sting 21" (APMOfficial) |

Each play picks a variation with about ±6% pitch, is 3D at its bay, follows the game volume (`Impact.volume`), and fades out after a per-layer length. Repeats of the same layer within 0.12 s are softened (1/√n) and capped at three, with at most 24 voices, so six bays dropping together stay clean.

## Gameplay cues (Ben, `FirstDrop/Impact`)

Countdown ticks, reveal thud and results cues still use the stock engine files in `Impact.luau` (volume_slider, action_falling, action_footsteps_plastic, action_jump_land, impact_explosion_03, action_jump).
