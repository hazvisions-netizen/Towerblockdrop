# Demolition Show · Part 2

Ben · DA-143 · 1 January 2027 · [Source afb6a42](https://github.com/hazvisions-netizen/Towerblockdrop/tree/afb6a42d8692583e8d6b72fc8efd335fa8aef40a) · Local Studio review, pending Ben’s approval

**[Win with sound](winner.mp4) · [One floor behind with sound](narrow-loss.mp4) · [Map change](map-change.mp4) · [Tests](testing.md)**

![Part 1 and Part 2, then Design B, the old screen, a win and a narrow loss](comparison.jpg)

## Results in four seconds

[Winner and name](win-beat.jpg) arrive first. The [yellow YOU row](win.jpg), places, floors, XP and next round follow. A [fifth-place finish](fifth.jpg) keeps the local player below the leaders. The lower rows move right where the phone stick needs space. The results panel uses less than 40% of the safe width.

| Case | Studio evidence |
| --- | --- |
| Win and record | [Harbour](win.jpg) · [Sunken Kingdom with reduced motion](calm-result.jpg) |
| Narrow loss | [One fewer floor on Moon](narrow.jpg) · [Same count, lower health underwater](health.jpg) · [Rooftop before the last caption adjustment](loss.jpg) |
| Shared first | [Two on Moon](moon-tie.jpg) · [Three on Everest](everest-tie.jpg) |
| Wipeout | [Anvil](smash.jpg) · [No survivors](wipeout.jpg) |
| Watching only | [Joined during countdown](late-play.jpg) · [Result without a personal reward](spectator.jpg) |
| Progression | [Level up](level-up.jpg) · [Level 2](level-after.jpg) |

## Other screens

- [Building](build.jpg) · [Locked row](locked.jpg) · [Reset under delay](lag-before.jpg) → [confirmed Steel](lag-after.jpg) · [Scores](scores.jpg)
- [Reveal slam](anvil-slam.jpg) · [Battle with the whale in view](underwater-slam.jpg) · [Small band](underwater-reveal.jpg) · [Countdown](countdown.jpg) · [Impact](impact.jpg) · [Held](held.jpg)
- [Opening](opening.jpg) · [Ready](ready.jpg) · [Watching](watching.jpg) · [Map cover](cover.jpg). The first three are local snapshot previews. The cover uses original tape and type. No new picture uploads.
- [First hint](hint.jpg) · [One Move Away](build.jpg) · [Folded Tip](folded.jpg) · [Gear](gear.jpg) · [Daily challenge](daily.jpg) · [All gear states in a fixture](gear-states.jpg)

## Two phone reviews

1. The [old shortcut obscured WINNER](first-results.jpg), [tape blurred](first-reveal.jpg), [two icons were missing](first-gear.jpg), [scores crossed a tower](first-scores.jpg) and the stick squeezed the bottom rows. Hid the in-game shortcut outside build, drew clean diagonals, made three kit icons, moved scores above the cards and reserved the stick footprint.
2. On the [second pass](second-results.jpg) the first row felt small, the XP entrance briefly crossed the timer, the [tip obstructed a side bay](second-tip.jpg), the [long health caption wrapped](first-health.jpg) and [zero floors still showed 1](first-wipe.jpg). The first row can now use the full available width, the entrance travels less, tips sit above the deck, the near miss gets a full line under the headline, and zero survivors get a dash. The final two-second read was winner, yellow place and next round. This is a visual review by the developer, not a usability study.

**Weakest remaining area** is the crowded lower half on small phones with a fourth row. [Haz’s tutorial](tutorial-overlay.jpg) still overlaps the first result. Haz’s menu and tutorial sources are unchanged.

## Handoff to Haz

DA-144 waits for integration into main. Require FirstDrop.UIKit and FirstDrop.Style. Use U.plate(parent, name, S.dark, lip) and put content on its Face. U.button(parent, name, action, heavy) returns the stationary hit area and moving face. Set heavy only for PLAY. Use U.caption for names with ellipses, U.text for fixed labels, U.icon for atlas art, U.tape for a hazard edge, U.progress for a continuous fill and U.bar for five blocks. U.enter, U.pop and U.cue handle motion and volume. See [the kit](https://github.com/hazvisions-netizen/Towerblockdrop/blob/afb6a42/src/ReplicatedStorage/FirstDrop/UIKit.luau). Please keep the tutorial clear of the results panel and update its reveal pointer.

## Claude's review of part 2

1 January 2027. From the report, pictures, clips and code. Not played by the reviewer.

**Verdict: accepted, with one short finishing round before it goes into the game.** Claude, ChatGPT (8/10) and Gemini (8.5/10) each voted separately and agree 3 to 0 on accepting it and on the three decisions below. Ben gives the final OK by sending the finishing prompt.

What works well: the hazard tape, the quiet locked cards, the big timer, the truthful results in every case, SO CLOSE, and the map cover.

Decided 3 to 0:

1. The results camera moves so all towers and the crowd sit to the right of the panel. The panel does not get smaller.
2. The movement stick fades to a faint outline during results until it is touched, so all rows line up.
3. The winner sees YOU WIN! in gold. Everybody else sees WINNER! with the name.

To fix before publishing:

- Results text is still much smaller than in the mockup, and NO SURVIVORS looks like a victory.
- In map-change.mp4 the old world disappears for a moment before the cover is closed.
- READY is not clearly wider. The reveal slam has much empty orange. The floor number in One Move Away is hard to understand. TIP floats alone. SCORES shows place 1 for everybody while floors are equal.
- The tutorial over the first result stays with Haz as DA-151, together with DA-144.
