# DA-150 · Real maps in Edit

Ben · 1 January 2027 · [Editing guide](../../../docs/maps/MAP_VIEWER.md) · [Startup](../../../docs/maps/MAP_SWITCHER.md)

[Lighting checks](lighting.md) · v80 is published. Local Studio test of the shared layout, using the original maps and Style signs. The sky walls hide only in the overview on this editor's camera.

![Clear daylight overview in local Studio](clear.jpg)

### Earlier view before the Edit light change

![Overview and five camera views](display.jpg)

Top is the cropped ALL MAPS camera. Bottom is a strip of the five individual Edit camera views. The existing fog and sky walls obscure distant details in the overview. The camera controls leave these alone. The bottom strip is part of this review image only.

## Before and after in Play

Left is the previous startup, right is DA-150. Both use the same build framing on bay four with the HUD hidden and eight floors on bays four and five. Small differences in moving actors, lighting and avatars are visible. No displaced scenery was apparent. Measurements below are maximum individual part position errors after saving, reopening and starting Play.

| Comparison | Parts before and after | Max error in studs |
|---|---:|---:|
| [Harbour](play-Harbour.jpg) | 249 | 0 |
| [Skyscraper](play-Rooftop.jpg) | 1,964 | 0.000184 |
| [Moon](play-Moon.jpg) | 4,895 | 0.000245 |
| [Everest](play-Everest.jpg) | 10,446 | 0.000489 |
| [Sunken Kingdom](play-Underwater.jpg) | 23,295 | 0.000489 |

## Test results

| Test | Expected | Observed |
|---|---|---|
| Two solo starts before and after | PLAY, character and map ready | 1.110 and 1.116 s before, 1.184 and 1.188 s after, measured from PlayerAdded to client readiness with GetServerTimeNow. About 73 ms slower in these samples. Studio only, too few samples for a performance guarantee. |
| Edit, save, reopen, Play, Stop | CheckYard OK, same poses and counts | Pass. 40,849 scenery parts, every position within 0.01. Display X offsets 0, 3189, 6375, 8648 and 10825. Permanent yard 1050 in Edit, 1049 when water is stored. Six pads, six hooks, 40 crowd. Local backup 1050. Re-running setup moved zero existing maps. |
| Five consecutive results | Each map plays a full round | Pass. Five bots at 6× speed, DevMode forced the next map at each round boundary. Harbour → Rooftop → Moon → Everest → Underwater. Five confirmed results and five server yard checks passed. No game errors. |
| Studio multiplayer | Early and late client each receive one active set | Pass. StudioTestService started one client on Harbour, added another during Moon with two bots. Both saw the correct model and only one set. No display observed from ReplicatedFirst or at character spawn. These observations do not measure individual packets. |
| Everest missing, 10,447 parts instead of 10,446, or exception after moving it home | Warn and skip the bad map, keep Harbour playable | Pass on separate starts. Each reached Harbour results without display props, rejected forced Everest and switched to Underwater. The initial missing-set test probe itself mishandled two return values. Corrected the probe and reran successfully. |
| Everest already stored | Accept the legacy location | Pass. Both Everest and Underwater selected successfully. |
| Six camera actions | Local focus moves only | Direct handler checks and screenshots passed. Unpublished Studio files refused plugin API access. The temporary default permission was restored and verified off. Toolbar installation and actual button clicks still pending. |

Test scripts, fault injections, position samples and DevMode overrides removed. Studio stopped in Edit. No live client, physical phone, destructive whole-place restore or Team Create migration tested. No publication.

---

## Superseded local-only prototype

The following historical evidence belongs to 7facfce. It predates the real-map layout and does not describe the current buttons.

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
