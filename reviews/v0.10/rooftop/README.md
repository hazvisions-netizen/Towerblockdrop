# Skyscraper rooftop · first look

Ben · DA-128 and DA-133 · 31 December 2026 · [source on the task branch](https://github.com/hazvisions-netizen/Towerblockdrop/tree/25312c934bcd88dd2dc6135aa389ca856c43714b) · local Studio only

[Watch the sunset round](world.mp4) · [Reference, top left](../../../art/reference/map-mockups.jpg)

![Same six towers, harbour left and rooftop right](comparison.jpg)

The skyline, window lights and sunset give the six towers a stronger silhouette against the sky. The river and ground traffic read less clearly from the fixed player camera than the elevated road. I'd open a deeper street view between the nearest roofs first.

| Simulated phone landscape | What to look for |
|---|---|
| [Building](building.jpg) · [Harbour baseline](harbour-build.jpg) | Same high-rise stacks and HUD, roof lip and traffic below |
| [Crowd reveal](reveal.jpg) | Helicopter banks behind the cranes. Its beam sweeps the bays without real lights. |
| [Anvil drop](drop.jpg) | Warm payload against cool shadows, no spotlight or surprise event during play |
| [Results](results.jpg) | Sunset returns with five floors left |
| [Pump station](corner.jpg) | Separate close camera for the tank, fan, string lights, SKY 88 and coffee cup |

## Checks and limits

Local Roof128.rbxl copied from the prior Studio test snapshot. Removed two temporary Ben probes and updated Crowd to main before baseline. No Team Create edits. CheckYard passed at 1,050 original parts and 1,772 with the 722-part set. The 249 harbour parts, sea and baseplate are hidden on the client. No new real lights. Soft is the existing lighting style. A local Realistic trial showed little improvement at simulated phone size.

One player plus five DevMode bots, High Rise, same eight-floor player stack and anvil. 844×390 simulated viewport, rendered captures at Studio scale. Frame times are p95 RenderStepped in ms. Memory is whole Studio client MB at phase exit, not isolated asset cost. Different runs of the same local file, capture during build and reveal, no video during measurement. DevMode stretched build and reveal, then normal countdown and drop.

| Phase | Harbour ms / MB | Roof ms / MB |
|---|---|---|
| Build | 36.03 / 2727 | 42.53 / 2985 |
| Reveal | 38.75 / 2734 | 43.60 / 2998 |
| Drop | 39.24 / 2740 | 40.38 / 2996 |

Desktop 1452×812 drop was 17.59 ms on c909db1 before the final light adjustment. Desktop arena, build, reveal, drop, results and one portrait countdown checked on that revision. Portrait still has the existing stat card over the right bays. The local set removal test restored sea and baseplate visibility, removed the beam and emitters and reset the helicopter. The full map switcher and lighting handoff remain with DA-118/119. Reduced motion slows the ambient loop and skips the beam. The landscape arena check used the crowd framing during reveal. A standalone arena target change during building did not persist. No console errors observed in the final test. DevMode reset and Play stopped. No physical phone, full human server or shared-place tests. The silent clip starts at reveal. Both runs used a shortened build and real-time drop. Studio memory also rose between restarts, so repeat on hardware before drawing conclusions about the difference.

## After approval

- Roof and edge in `studio/RooftopRoof.luau`, including our building and service props.
- City and streets in `studio/RooftopCity.luau`, including road paths and skyline.
- Life and light in `WorldLife.luau` and `Sunset.luau`, including richer surprises and haze.

The lead alone wires these into BuildRooftop. Keep object names and pivots fixed between jobs. No part 2 work started.
