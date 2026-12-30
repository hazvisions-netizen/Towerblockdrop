# DA-068 asset draft

Original PNG exports laid out from the linked review captures with `render.ps1`. The script uses only crop, scale, a translucent title panel, and typography; no generated or painted image content.

## Exports

- `icon.png` — 512×512 square icon; safe impact close-up.
- `thumb-safe.png` — 1920×1080; safe impact.
- `thumb-anvil.png` — 1920×1080; anvil drop.
- `thumb-bowling-ball.png` — 1920×1080; bowling ball impact.
- `thumb-arena.png` — 1920×1080; multi-bay arena.

## Source references

- `reviews/v0.4/screenshots/ben-02-safe.jpg` — icon and safe thumbnail.
- `reviews/v0.4/screenshots/ben-anvil4.jpg` — anvil thumbnail.
- `reviews/v0.4/screenshots/ben-ball4.jpg` — bowling ball thumbnail.
- `reviews/v0.4/screenshots/ben-arena4.jpg` — arena thumbnail.

`*-preview.png` are 480×270 tile previews (256×256 for icon) used for small-size inspection. Run `pwsh -NoProfile -File art/launch/render.ps1` from the project root to regenerate exports.

