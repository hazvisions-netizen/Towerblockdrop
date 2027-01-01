# Demolition Show · part 1

**Ben · DA-143 + DA-137 · 1 January 2027 · local review only**

[Build, reveal and countdown with game sound](build-reveal.mp4) · [Slow button close-up](press-slow.mp4) · [Tests and limitations](testing.md) · [Source 9552d2e](https://github.com/hazvisions-netizen/Towerblockdrop/tree/9552d2ec9c7d8bb62c8a74a86150a68852da7ece)

![Design B, v78 and part 1 compared at phone scale](comparison.jpg)

The orange timer sits between the floor counter and star coins. Undo, reset, six cards and READY share a single row. The yellow card shows the last material placed when it is still available. Dark locked cards keep their price. A green tick follows server confirmation, even when everyone readies at once.

The reveal lands in the top quarter for half a second. The smaller name plate leaves room for the countdown, with the four five-block stats between movement controls. The mockup’s two rows and centre banner were replaced per the updated design rules.

## Phone views

| Stage | Evidence |
| --- | --- |
| Build | [Opening strip and cards](build-final.jpg) · [Rubber selected](selected.jpg) · [Locked](locked.jpg) · [Rejected Steel](rejected.jpg) · [Last seconds](last-three.jpg) |
| Reveal | [Punch and tick](punch.jpg) · [Settled](settled.jpg) · [3, 2, 1](countdown.jpg) · [Reduced motion](calm.jpg) |
| World | [Skyscraper](skyscraper-build.jpg) · [Helicopter](skyscraper-reveal.jpg) · [Moon](moon-build.jpg) · [Rocket](moon-reveal.jpg) · [Everest](everest-build.jpg) · [Avalanche](everest-reveal.jpg) · [Sofa](sofa.jpg) |
| Underwater | [Build](underwater-build.jpg) · [Whale eye at punch](whale-eye.jpg) · [Whale after settle](whale-settled.jpg) · [Six 12-floor towers](high-rise.jpg) |
| Art | [Kit test page](kit.jpg) · [Original icons large and at phone sizes](icons.png) · [Sources and generator](https://github.com/hazvisions-netizen/Towerblockdrop/tree/9552d2e/art/show) |

The whale's eye is clearly visible below the banner on a normal stack. Raising it would bring the eye closer to the name and crane hooks. Six high-rise towers still hide sections of the whale. Keep the current height for now. No map edit.

## Two visual passes

1. [Initial build](initial-build.jpg) and [reveal](initial-reveal.jpg). Increased price size, strengthened timer digits, separated locks from warning prices, moved the object nearer short titles and angled the side stripes.
2. [Second build](second-build.jpg) and [reveal](second-reveal.jpg). Replaced dark stripe groups with yellow hazard inserts, measured long names for clearance, kept the green confirmation visible on immediate reveal, fixed the heavy outline swallowing “Tip” and removed the duplicate first-round hint under the tutorial. A final check caught a separate tablet issue with the green tick. It now stays at phone size above the bottom margin.

**Weakest area** is the small phone row. Concrete and READY have the least spare room. The timer, remaining credits, unlocked price and orange action are distinct at actual scale in this review. A new player's first tap is still a human test.

No shared sync, merge, publish or part 2. Results and other screens retain their previous design. Haz’s menu scripts are unchanged. HUD styles the existing in-game MENU shortcut at runtime and preserves its action.

## Review of part 1

2027-01-01, Claude with ChatGPT and Gemini. Looked at the pictures, both clips as single frames and the code. Not played. All three vote to accept it (8/10 from ChatGPT and Gemini) and to fix this list at the start of part 2.

Strong: joined top strip, cards, the real press onto the lower edge, can't afford shake, green tick, clean icons, readable on all five maps, towers and whale stay visible.

1. Reveal band too small and polite. Real hazard tape along both edges, bigger picture and name, wider first slam.
2. Bottom row taller with bigger names and prices. READY wider. Still one single row.
3. Cards you can't afford need to look clearly quieter, not only show a small lock.
4. Timer digits, stat labels and blocks bigger. Floors picture must not look like a menu button.
5. Round type only shown when it is special.
6. A tap right after undo or reset is refused on the phone until the server has answered. The old interface did this too.
