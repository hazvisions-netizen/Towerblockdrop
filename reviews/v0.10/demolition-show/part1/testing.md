# Part 1 checks · 9552d2e

Local Studio Play, disconnected copy of the v78 game, one client and five DevMode bots. Phone captures are simulator images, usually saved at 605 × 279 for the 844 × 390 preset. Shots span the two refinement passes. The normal-speed clip is 15.9 s with AAC game audio. The detail clip crops the controls and plays at one-third speed, muted.

| Check | Expected | Observed |
| --- | --- | --- |
| Tight budget with six towers | Six floors and zero credits, no charge or request for locked Steel | PASS on Moon. Server saw Reset, Wood, Wood, Brick, Brick, Concrete, Rubber and Ready. Six floors and zero credits at reveal and results. |
| Early READY and rapid edits | Exact input order, confirmed balance | PASS on Skyscraper. Reset, Wood, Brick, Rubber, Undo, Reset, Brick, Steel, Bamboo, Ready yielded three floors and 66 at reveal and results. No extra hit. |
| High Rise | All six 12-floor towers, own roof visible | PASS on Underwater. Server returned 12 for each row, local HUD showed 12/12 and 80. Continued through results. |
| Standard | Full six-bay round through results | PASS on Everest. Eight floors and 25 left. Harbour video shows a separate six-bay early READY with six floors and 11 at reveal and results. |
| Touch | Direct touch starts PLAY and places once per tap | PASS in Roblox VirtualInput. Reset, Brick, Bamboo, Rubber gave three floors and 85. Slow clip shows Steel and Concrete leaving 41 then locked Steel and READY. The second Steel never reached the server. |
| Mouse | One edit per click | PASS in Studio, including 1080p Undo then Wood. Four floors, 55 remaining, matching the server. |
| Gamepad | Selected button activates on A | UNVERIFIED. Studio reported the injected ButtonA as keyboard. No gamepad was connected. Native Activated handler and selection remain in use. |
| Reveal | Top quarter, settled width ≤45%, no overlap with countdown | PASS. Checked all six names against five sizes at punch and settle using TextService. Largest title used 45.93% of its plate. Side pips use server object data. |
| Motion and audio | Calm reveal skips punch, game volume shared | PASS for [calm reveal](calm.jpg), loaded sound instances and recorded game audio. No dedicated physical speaker, volume sweep or controller check. |
| Results | Existing controls available after drop | PASS for [results](small-results.jpg). Intro tutorial can still obscure the middle and points toward the old stats location. |
| Safety | No new game errors and local cleanup | PASS. Clean final Play console. An earlier diagnostic command had a nil map label, fixed in the probe. DevMode reset and Play stopped. Simulator off. CheckYard OK before/after, 1050 yard parts and all five sets matched. |

## Layout and handoff

- [667 × 375 build](small-build.jpg), [reveal](small-reveal.jpg), [844 × 390 left](selected.jpg), [right](right.jpg), [932 × 430](phone-large.jpg), [1180 × 820 tablet](tablet.jpg), [1080p](desktop-final.jpg). The separate [long name and 9999 fixture](fixture.jpg) tests the top strip and scoreboard only, with a live round behind it. Text truncated at the end of the player column. Four digits fit.
- Both simulated iPhone directions reported LandscapeSensor. The simulated iPad stayed Sensor on a fresh launch. Phone classification uses touch capability and a short side under 600 Roblox viewport units. Very small tablets and foldables are an edge case. No real device, notch, hardware gamepad, new-player study or multiplayer test.
- Haz can see [menu](menu.jpg), [shop](shop.jpg), [daily spin](spin.jpg) and [tutorial](tutorial.jpg). Shop and menu fit the landscape test. Spin uses a scrolling panel with a 420 px canvas in a 204 px viewport. The lower wheel and action need scrolling. Review the tutorial's old right-pointing stats arrow and small SKIP target when changing Haz's screens. No purchase or reward claim tested.
- Changed client paths are FirstDrop Style, UIKit, HUD, Collection, Standings, Hints and Crowd, plus StarterPlayerScripts DropClient, StatCard and the Tip button in OneMove. No server, map, camera or menu source changes. The branch has the UI code and private image references. Main carries review evidence and coordination only.
