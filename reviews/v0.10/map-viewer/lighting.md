# Game light comparison

1 January 2027 · Local Studio multiplayer, one initial player and a second added after two bots. Five maps per run. Three starts used the previous game lighting, the restored original instances and an unavailable GameLighting folder respectively. Both clients returned the same values across all three runs. No display reached either client. Server signature in each run was `4974d850`.

| Map | Day | DropLight | After stop |
|---|---|---|---|
| Rooftop | 03ae8952 | 3b66ba6a | 03ae8952 |
| Moon | a3f71c3d | 89cb2283 | a3f71c3d |
| Underwater | 6f80fa87 | 85b32241 | 6f80fa87 |
| Everest | 7657f245 | a7b36b9f | 7657f245 |
| Harbour | 248caed6 | 25549580 | 248caed6 |

Each value is the 32-bit rolling checksum (multiply by 31, then add each byte) of sorted instance rows with class, name and readable property values. The probe sampled the current map, called the production DropLight.step at a fixed 0.8 seconds in DROP, and sampled again after DropLight.stop. This compares lighting state independently of camera timing. Included readable Lighting values, sky textures and angles, Atmosphere, bloom, sun rays, depth of field, colour correction and LightingPreset. Engine-protected Technology and ExtendLightRangeTo120 are inaccessible and unchanged. The original values and fallback are in [GameLighting](../../../src/ServerScriptService/GameLighting.luau).

An earlier run exposed a duplicate LightingPreset when Studio reopened a file without it. The final setup leaves this metadata in Lighting. Test probes were removed before saving the test file.
