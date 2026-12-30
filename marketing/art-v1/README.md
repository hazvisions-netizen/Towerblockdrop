# Drop Anything! marketing art V1

Original Blender renders. No game code, mechanics or Studio place changes.

| File | Hook | What it shows |
|---|---|---|
| `final/01_Icon.png` (512 x 512) | Impact | Steel anvil smashing a colourful timber tower |
| `final/02_Thumbnail_Destruction.png` | Spectacle | Low camera, anvil ploughing through a wooden tower |
| `final/03_Thumbnail_Competition.png` | Competition and strategy | Same anvil, two builds: six wood floors fail, steel + steel + concrete + wood holds |
| `final/04_Thumbnail_Sofa.png` | Humour and curiosity | Oversized red sofa about to land, player panicking |
| `final/05_Thumbnail_LastFloor.png` | Suspense and relief | One steel floor left, every neighbour flattened |
| `final/06_CTR_ContactSheet.png` | Review | Full size, 128, 64, 160 x 90, dark feed and greyscale |

Thumbnails are 1920 x 1080.

## Gameplay accuracy

- Payloads are the three in `Objects.luau`. Pads, cranes, containers and floor shapes follow the arena screenshots.
- Both towers in the competition image fit the 150 budget and 8-floor limit (60 and 145).
- Exaggerated for marketing: payload size, debris volume, dust, painted timber colours, sky colours and character size and expressions.

## Editing

- `source/*.blend` are the editable scenes, one per image. Procedural materials, no external textures.
- `source/kit.py` holds the shared models, materials and colour grade. `source/scenes.py` holds composition, lighting and cameras.
- Rebuild everything with `source/build_all.ps1` (Blender 5.3, about a minute on an RTX 4070 Ti). It overwrites the `.blend` files, so save hand edits under another name.
- The final PNGs have a light grade (contrast, saturation, corner falloff) applied after the render by `grade()` in `kit.py`.
