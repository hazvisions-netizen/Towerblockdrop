# Demolition Show source art

Original geometric artwork by Ben’s workstream for DA-143. Run `node draw.cjs` with `@resvg/resvg-js` available to regenerate the SVG, atlas and white 9-slice mask.

- Show.png, Roblox image 81570145458358. Read left to right in rows of four. The 256 px cells have an 8 px gutter on each side. Style.icon indexes start at one.
- Plate.png, Roblox image 74059216330890. UIKit uses the separate mask for crisp end caps and overlays its sheen with UIGradient.
- Existing material icons are from DA-101. No third-party art or music added. The controls reuse Roblox's built-in volume slider, jump and landing effects. Impact already handles reveal and countdown.

For the test page run the contents of `Kit.luau` in Studio Play client in the local copy. Stop Play to clear it.
