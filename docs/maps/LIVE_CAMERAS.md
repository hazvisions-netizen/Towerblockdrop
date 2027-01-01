# Live cameras: heli cam, rocket cam, climber cam, whale cam

Ben's idea from 2026-12-31. Claude and ChatGPT both think it is worth adding: it shows off the living worlds and makes the game feel like a live TV show about demolition.

## How it works

1. Building ends. The picture cuts to a camera in the world for **2 seconds**, the same one for everybody.
2. A red **LIVE** badge and the camera's name appear, such as "SKY 88 HELI CAM", with a little TV style frame. The object's name slams in at the end.
3. It cuts back to the towers for the normal reveal, with the **full 3 seconds** to read the object's stats.

The cameras only show the world. They never hint at the winner.

## How often

**The first and third round on every map.** The first one shows off the new map, the second one keeps it a surprise. In every round it would soon get annoying and add 2 seconds each time. Decided by Ben on 2026-12-31.

## Cameras

| Map | Main camera | Ideas for later |
|---|---|---|
| Harbour | Fish cam: under water, looking up at the platforms, a fish swims right past the lens | Seagull cam, cargo ship cam |
| Skyscraper | Heli cam: from SKY 88 NEWS, banking round the towers | Pigeon cam, window cleaner cam |
| Moon base | Rocket cam: on the side of the rocket, the ground falling away | Rover cam, astronaut helmet cam |
| Everest | Climber cam: from a climber's helmet on the ice wall, looking back over the towers and clouds | Eagle cam, yeti cam |
| Underwater | Whale cam (Ben, 2026-12-31): beside the whale's eye, gliding over the sunken streets to the towers. After the cut back, the same whale passes behind the towers ([plan](UNDERWATER.md)) | Turtle cam, submarine cam |
| Volcano, Candy | To be planned with the map | |

## Rules for building it

- One shared camera player. Each map lists its cameras in its own client module as `cams`: a name and a function that gives the camera position for a time. A map without `cams` simply skips this.
- The server picks the camera and sends its name and end time, so everybody sees the same thing. The 2 seconds come **before** the reveal. OBJECT_REVEAL stays 3 seconds, and helicopter and rocket timings do not change. Agree the small change in Rounds with Haz.
- The map's own big moment, such as the rocket launch, must still fit after the camera cuts back, or be the thing that the camera shows. Never both at once.
- Smooth camera, no shaking, no fast spinning. Reduced motion gets a still picture with a slow fade.
- Buttons, stat card and stick are hidden during the shot. Anyone in the menu, in the tutorial or joining late is left alone.
- These views show parts of the map players normally never see. Look for gaps and unfinished backs of things, and measure frame time during the shot on a phone. Never slower than the normal crowd view.

## Order

After the Skyscraper is in the private game. Start with heli cam, because the helicopter is ready. Then rocket cam with Moon base part 2, and fish cam with the harbour upgrade (DA-134).
