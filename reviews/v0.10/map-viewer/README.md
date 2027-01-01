# DA-150 · Map Viewer · Ben · 1 January 2027

[Open the guide](../../../docs/maps/MAP_VIEWER.md)

![All five worlds in Edit](overview.jpg)

## Same camera, same towers

Studio Play on the left, Edit on the right. The isolated Demolition Show test file was used for Play and a separate copy for Edit. These images are preliminary and do not certify a fresh v80 download. In Play, DevMode switched maps during BUILDING. The capture held View.apply on bay four with the HUD hidden. Both sides have eight floors on bays four and five. The viewer uses Models.floor. The shared game was never put into Play.

| Pair | Stored parts verified | Visible differences |
| --- | ---: | --- |
| [Harbour](Harbour.jpg) | 249 | No avatar, bot labels or player highlights. Static deck props and sea line up. |
| [Skyscraper](Rooftop.jpg) | 1,964 | Traffic and aircraft are at authored positions. The glow varies slightly. |
| [Moon](Moon.jpg) | 4,895 | Fixed beacon lights and parked vehicles. Earth is a still billboard. |
| [Everest](Everest.jpg) | 10,446 | No falling snow. Flags and clouds stay still. |
| [Sunken Kingdom](Underwater.jpg) | 23,295 | Fish, seaweed, rays and moving water patterns are frozen. Shadow edges differ. |

The samples show the build crop, not every sky face. Tiny differences in shadow edges and highlights are visible across Edit and Play. The overview hides the city sky enclosure and uses one neutral light. Individual map views restore day lighting and isolate the chosen yard.

## Checks

- The five measured X spans are 0–2048, 2228–6197, 6377–8418, 8598–10787 and 10967–12727 studs. The stored deep Hermit stone is intact.
- Five baseline selections plus 20 seeded random switches reproduced the same camera and sampled sky, light and haze properties. Only the selected yard remained visible. Harbour alone retained water and Baseplate.
- Reopened the test file, ran the handlers for all five maps and all three views, rebuilt and returned to ALL MAPS. Tested both harbour swap directions using a simulated version change. Camera and original baseline survived. No genuine newer harbour was available.
- Unmarked local command returned “Viewer file only”. Zero enabled game scripts in the marked test file. DevMode reset and Play stopped. Shared CheckYard before and after matched exactly at 1,050 yard parts, 40 Crowd, six pads, six hooks and 1,050 backup.
- Remaining checks are the fresh v80 file, installed plugin buttons, panel behaviour outside the viewer and hands-on flight smoothness. No release or game source changes.
