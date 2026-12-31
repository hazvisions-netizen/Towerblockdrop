# Moon Base · DA-129 release check

Ben · 31 December 2026 · [Integrated source](https://github.com/hazvisions-netizen/Towerblockdrop/tree/a111889) · [Part 2](../part2/README.md)

The original [Earth](../../../../art/moon/earth.png) and [sky](../../../../art/moon/sky.png) come from [render.py](../../../../art/moon/render.py). Run Python 3 on that file to reproduce both. Earth uses 137529910477633 and the final star field uses 122231124900212. No runtime image APIs. Earth stays still.

## Landscape Studio review

| View | What to check |
|---|---|
| [Build](build.jpg) | The raised deck and stepped rim behind the bays |
| [Reveal](reveal.jpg) | Launch, Earth and the left floor by the movement stick |
| [Countdown](countdown.jpg) | Sight lines and clear joystick area |
| [Drop](drop.jpg) | Warm impact against the darker crater |
| [Results](results.jpg) | Landing and return to daylight |
| [Rocket](rocket.jpg) | Inspection camera looking down on the new service roof and rock faces |
| [Satellite](satellite.jpg) | Flight above the controls in the wider phone field of view |

Local Studio phone simulation with an anvil. These frames precede the sky texture size change. The rocket inspection camera only ran during review. No camera changes shipped.

All six MoonLife checks passed on a cloned set in Play using build times from 2.9 to 5.5 seconds. Checked expedition dust, flag movement, orbiter visibility, airlock opening, meteor and moving toolbox. This separate check covers events that a four-round visit can miss.

## Integration

4,895 locked scenery parts plus 16 client dust parts. Restore point v70 and local preMoon-v70.rbxm. CheckYard returned 1,050 permanent yard parts, 249 Harbour, 40 Crowd, six pads and hooks. All 55 sources and editor buffers matched main. No changes to access, security, economy or gameplay.

## Shared Studio candidate v73

[Build](shared-build.jpg) · [Launch](shared-reveal.jpg) · [Countdown](shared-countdown.jpg) · [Impact](shared-drop.jpg) · [Results](shared-results.jpg)

![Earth and launch with the final six-face skybox](shared-reveal.jpg)

- [First 22 results with the smaller texture](rotation.csv) include the requested 13 consecutive rounds at 9–21. [Harbour](harbour.jpg) and [Skyscraper](skyscraper.jpg) returned to their usual lighting. A desktop seam remained visible on the lit walls, so the final client uses a reversible skybox.
- [Final shared run](final.csv) started in Harbour, switched to Skyscraper at 5, Moon at 9 and Harbour at 13. No forced maps. Client logging began during round 4, so the file shows complete samples from 5 onward. One Studio client, five bots joining during play, accelerated phases and anvil selected for the lighting check. No physical device or real multiplayer.
- Earth loaded on all four Moon builds. All six original sky faces matched again at 13. Build/anvil clock readings were 16.85/17.72 for Skyscraper, 16.42/16.25 for Moon and 14.00/19.04 for Harbour. Sea back, no Moon effects left in view. All six event checks repeated on a clone in shared Play. DevMode reset and Play stopped.
- Initial 1024 star asset reported fetch errors. No new errors on the final run. Existing Studio data-store restrictions affected Tutorial_v1 and Boosts_v1. No security changes.
- Team Create v73 saved with source 7fca993. Private v70 remained published at handoff. Confirm Ben/Haz access before manual publish. Live Earth and phone checks remain open.
