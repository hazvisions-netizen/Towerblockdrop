# Drop Anything! design rules

Chosen by Ben on 2026-12-31: **B, Demolition Show**. Reference: [mockup](../art/reference/ui-styles/b-demolition-show.jpg). Task: DA-143 (game screens), then the menu screens.

The game is a live TV show about wrecking towers. Slanted graphics, near-black plates, hot orange, warning yellow, hazard stripes. Loud at the big moments, quiet and quick to read while building. The mockup shows the mood. Where it differs from these rules, the rules win. Its backgrounds are only stand-ins.

## Three rules that beat everything else

1. **Read it in one second.** Timer, credits and floors are understood at a glance.
2. **Pictures before words.** Icon, then number, then a word only if it is needed.
3. **One main button per screen.** Only that button is orange. If a screen looks too busy, take things away.

## Colours

| Name | Hex | Use |
|---|---|---|
| Orange | #FF6A13, to #FF4A0A in gradients, #A83200 for the button's lower edge | The main button, the timer, first place, the reveal band |
| Yellow | #FFD21F | Selected card, key numbers, big titles, thin accent lines |
| Black | #11141C, up to #2A3040 at the top of a plate | Plates, outlines, text on yellow |
| White | #FFFFFF | Text on black, big titles on orange |
| Grey | #9AA3B5 | Small extra text, empty bars |
| Red | #FF5A4F | Can't afford, reset, warnings. Always with an icon too |
| Green | #35D07F | Ready confirmed, XP gained |

Material colours still come from Materials and appear as the line under each card. White on orange is only for big text with a black shadow. Small text is white on black or black on yellow. Never rely on colour alone.

## Fonts

| Font | Use |
|---|---|
| Bangers | Big moments only: countdown, object name, WINNER, READY, PLAY, game logo. At most three words. Never below 24 px |
| Oswald Bold | Everything else: names, prices, stats, buttons, tips |

Both are built into Roblox. No FredokaOne on any finished screen. Short labels in capitals; player names and full sentences as normal text. Sizes on an 844 x 390 phone: timer 40 or more, main numbers 24, card names and prices 15, tips and stats 14, nothing below 12. Do not let automatic scaling give neighbouring labels different sizes: labels in one row share one size. Long names end in dots instead of shrinking.

## Shapes

- **Plate:** slanted left and right edges, about 12 degrees, leaning the same way everywhere. Black gradient, thin light line on top, soft shadow below.
- **How to slant in Roblox:** use our own white plate pictures, tinted in code and stretched by their middle only, so the angle stays the same. Do not fake a slant by rotating a box, and never slant the text box itself.
- **Hazard stripes:** reveal, last three seconds, and one edge in the menu. Never behind text, never on every panel.
- **Button:** a plate with a solid darker lower edge you can see, a light line on top and a black shadow. It must look like something you can press.
- **Edges:** crisp at every size. No blurry plates, no icon crossing a stripe or a plate edge by accident.

## Icons

Thick black outline, flat colours, one light side, same angle. Material icons are the existing six. New ones needed: coin with a star (credits, never a dollar or cent sign), floors, undo, bin, lock, crown, and one picture per falling object. Check each icon big and at real phone size: outline closed, nothing cut off.

## Movement

- **Press:** down in 0.05 s (the button drops onto its lower edge), back up in about 0.2 s with a small bounce, plus a click. Works on touch, mouse and gamepad.
- **Arrive:** plates shoot in along the slant in 0.15 to 0.25 s and stop hard. Leave faster than they came.
- **Numbers:** count up or down quickly and pop once.
- **Can't afford:** the card shakes, the price flashes red, the credits pop.
- **Last three seconds:** the timer pulses once per second, with stripes.
- **Reduced motion:** short fades only. No shake, slam or flashing.

## Screens (phone on its side first, then tablet and desktop)

**Building.** Top centre, one joined strip: floors, big orange timer, credits. Bottom, one single row: undo, reset, six material cards, READY. The whole row takes at most a quarter of the screen height. The player's own tower and its top floor stay visible the entire time. Can't-afford cards stay solid and dark with a lock, never see-through. READY is the only orange button.

**Reveal.** The orange band with object picture and name slams straight into the top quarter with a big punch and never covers the middle, because the map's big moment plays behind the towers from the first second. After about 0.5 s it settles to a plate of at most 45 percent of the screen width. Weight, power, size and bounce sit in one slim row at the bottom, between the movement stick and the jump button, as five blocks each. PREV, ARENA and NEXT are hidden. The countdown number has its own space and touches nothing. (Changed 2027-01-01, agreed by Claude, ChatGPT and Gemini.)

**Drop.** Almost no interface. The world is the show.

**Results.** A confirmed local first gets a gold YOU WIN! or YOU TIED! plate with a crown and one quick confetti burst. Other winners get orange. NO SURVIVORS uses white on near-black with hazard tape and no crown. The movement stick fades until touched. Keep all rows aligned and frame the six bays to the right. Show the top three as slanted rows, the player's own row always shown and marked. Then XP bar and next round. Placed at the left so the winning tower stays in view. If nobody survives, say so plainly.

**Watching, tips, one-move, impact words, map names.** Same plates and fonts, small and out of the way.

**Menu, shop, spin, party, settings.** Approved by Ben 2027-01-01: [menu mockup](../art/reference/ui-styles/menu-approved.jpg). Black slanted side with hazard tape edge, logo and a giant orange PLAY. PARTY, SPIN, SHOP and ME in one row below it. Wins and the settings gear at the top right, level and next unlock at the bottom right. The live world shows on the other side: a tower being wrecked behind the player's own Roblox character.

**Tutorial.** Approved by Ben 2027-01-01: [tutorial mockup](../art/reference/ui-styles/tutorial-approved.jpg). One slanted black tip with a hazard tape edge, one short line in Bangers with the key word in yellow (the three-word limit does not count here), a chunky orange arrow and a yellow glow on the real control. SKIP stays at the top right. No text during the drop. The result tip sits at the bottom right, never on the result list.

## How it is built

- `FirstDrop/Style` holds every colour, font, size and time. `FirstDrop/UIKit` (new) makes plates, buttons, cards, bars and number labels from it. No screen types its own colour or font.
- While screens are being changed, old names in `Style` stay as they are, so screens that are not finished keep working. Remove them when the last screen is done.
- Touch areas are at least 44 x 44 px. Nothing sits under the notch, the Roblox buttons, the joystick or the jump button.
- Check 667 x 375, 844 x 390, 932 x 430, tablet and 1080p, with a long player name and four-digit numbers.

## The world

Chunky readable shapes, rich detail and living scenery, as set out in [living worlds](maps/LIVING_WORLDS.md). Every map has its own light and mood. Keep the view of the impact clear. Signs in the world may keep their own lettering.
