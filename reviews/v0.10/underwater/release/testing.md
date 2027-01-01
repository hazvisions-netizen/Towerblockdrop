# DA-131 · Test evidence, 1 January 2027

Ben · Studio, one client. Team Create 133893526452208 saved v78. v77 is the pre-change restore point and the last confirmed publication. Scoped source copies in backups/DA131-before-v77 locally. No full local place export from Team Create.

## Shared Studio

- **Pass** — 21 result events after 21 builds at 6× speed, six DevMode bots auto-ready, client observing from the menu. No force, votes or changes to MapSwitcher. Expected a different set after each four completed rounds. Got Harbour 1–4, Underwater 5–8, Harbour 9–12, Underwater 13–16, Rooftop 17–20 and Everest 21. Exact five-map order in one unforced run unverified because the picker is random.
- **Pass** — separate DevMode mapnow traversal after round 21. Expected cover removed, prior sky and fog restored, harbour water only in Harbour and whale audio instance loaded only underwater. Snapshots below show clock, fog end capped at 99999, sky ID suffix, Harbor part in DropYard, cover and WhaleCall.IsLoaded. Not a listening test of each map.
- **Pass** — CheckYard before/after each scoped edit, server Play, Stop and save. 1050 permanent parts in Edit, 1049 during Underwater because Harbor water is stored. 249 Harbour, 1964 Rooftop, 4895 Moon, 10446 Everest, 23295 Underwater, 40 Crowd, six pads and hooks. Source and editor text matched main. Reset bots, speed, rules, object and map. No security changes.
- **Warnings** — existing Studio API access restrictions on Tutorial_v1 and Boosts_v1. No new Luau exceptions. Studio warned about missing content representations for rays, bubbles and ripple. Raw string preload also returned Failure on three sky IDs. PreloadAsync on the actual Sky, Beam, Texture and ParticleEmitter succeeded for all six IDs. Check actual phone rendering before treating this as resolved.

```
Harbour clock14.0 fog99999 sky884337 seatrue coverfalse whalenil
Rooftop clock16.9 fog99999 sky884337 seafalse coverfalse whalenil
Moon clock16.4 fog5000 sky900212 seafalse coverfalse whalenil
Everest clock16.4 fog1420 sky272348 seafalse coverfalse whalenil
Underwater clock14.8 fog540 sky176157 seafalse coverfalse whaletrue
Harbour clock14.0 fog99999 sky884337 seatrue coverfalse whalenil
```

## Local release build

- **Pass** — before the first player joined, a temporary Studio server probe switched to Underwater. Client saw Current, clock 14.8 and cover off. Probe removed. No simultaneous second client.
- **Pass** — simulated bad 3G, inbound 150 ms + 70 ms jitter, outbound 180 + 90, 0.5% loss both ways. Measured ping 393–404 ms. Server switch request to Current/Powder plus 60 ms for the first frames took 1.645 s Underwater and 1.471 s Everest, one sample each. From client sequence notification 0.276 and 0.246 s respectively. This measures startup, not full media download. Network simulation restored to zero.
- **Pass** — earlier 19519-part candidate, withheld one part. One MapClient warning at 20 s (19518/19519), resumed on return at 22 s. Repeated and switched away mid-load. Stale wait cancelled, Harbour daylight and cover restored.
- **Pass with fixtures** — all seven normal building previews inspected, open hint parked all seven actors, automatic fold after six seconds in the recorded round. Ready-state snapshot with a rival still building, all seven reduced-motion previews and seven scripted 360° camera sweeps checked by actor coordinates. Stand-in required because bots ready immediately. No continuous manual pan, every screen size or every possible tower stack verified.
- **Open** — real device, live access list, published visuals/audio, multiplayer and every possible HUD overlap. The largest cast and outer bays deserve a phone check. No change to gameplay, release access or purchases.
