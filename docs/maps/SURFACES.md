# Surface textures for all maps

Decided by Ben on 2027-01-02: this is its own job for every map, not an add-on to the harbour rebuild.

## Why
Our maps have light, haze, particles and moving life, but the game code uses no bump (normal) or roughness textures. Rock, metal and wood are mostly smooth, plain colour, so they can look like plastic. Everest and Moon also have environment reflections set to 0, and Underwater to 0.12.

## Goal
Surfaces look hand-made and rich in our own bright, chunky style. Not realistic. All five maps and the shared yard look like one game.

## Shared set
Make one small set of our own textures (colour, normal, roughness) that the maps share, then tint it per map:
- rock and cliff
- painted metal
- old wood
- concrete and dock, dry and wet
- snow and ice
- moon dust
- sand and coral

Use MaterialVariant for repeating surfaces and SurfaceAppearance for single models. Large, soft shapes, no fine noise. The six building materials keep their look and stay easy to tell apart.

## Order
1. Test: one rock, one metal and one ground surface on Everest. Same phone camera at 844 x 390, with and without textures. Ben picks.
2. Only after Ben's yes: Everest, Moon, Skyscraper, Underwater, harbour and the shared yard, one map at a time.

## Every map
- Reflection light fits the map and goes back exactly when the map stops, also when starting fails.
- Soft dark shading where things touch: rocks and ground, crates and floor, rails and walls.
- No visible repeats and no flicker while the camera moves.
- Towers and the falling object stay as easy to read as before. No motion blur.
- With and without pictures from the real phone cameras.

Our own originals only, kept in the repository. Each private upload round needs Ben's OK first. No EditableImage and no security changes. Detail comes first; measure once at the end.
