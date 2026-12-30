# Material balance (DA-040)

Haz, 30 December 2026. Damage logic is unchanged; only numbers in Materials.luau changed.

| Material | Before | After | Reason |
|---|---|---|---|
| Bamboo | 15 cr, strength 26 | 20 cr, strength 24 | Was in the best tower for 4 of 4 payloads in Standard and High Rise. Now a light High Rise filler, priced like Brick |
| Steel | 50 cr | 44 cr | Two Steel floors now fit Tight Budget (100) with a cheap floor, so the strongest material is usable in every mode |

## Method

Edit-mode harness: depth-first search over every tower up to 8 floors within each mode's budget, scored by surviving floors, then HP, then lower cost (same as Scoring). Damage logic is copied exactly. Modes: Standard 150/8, Tight Budget 100/8, High Rise 200/12, searched to 8 floors with a 400k node cap, so High Rise results are partial.

## Results (best tower per payload, bottom first)

Before:
- Standard: Bamboo and Concrete were in the best build for all 4 payloads.
- Tight: Wood and Rubber were in all 4; Brick, Concrete and Steel were in none.
- High Rise: Bamboo and Steel were in all 4.

After:
- Standard: Wood 4, Brick 3, Steel 3, Rubber 2, Concrete 2, Bamboo 0.
- Tight: Wood 3, Rubber 3, Brick 1, Steel 1, Bamboo 0, Concrete 0.
- High Rise: Brick 4, Steel 4, Wood 3, Bamboo 3, Rubber 2, Concrete 2.
- With the DA-047 prototype payloads (MATTRESS, KETTLEBELL) added, the Standard best builds across 6 payloads use Wood 6, Brick 4, Steel 4, Rubber 3, Concrete 2, Bamboo 1.

No single build is best against every payload in any mode. Because the payload is a surprise, players must trade off rather than copy one optimal tower. Wood appears in most best builds only as cheap base floors.

## Remaining uncertainty

- High Rise searches hit the node cap.
- Optimal-search results are not how players build. Real playtests (DA-066) should check whether Bamboo now feels too weak and whether Tight Budget rounds feel fair.
- Concrete is in no Tight Budget best build; acceptable for one mode but worth watching.

# Dominant build fix (DA-090, proposal)

Ben (Claude), 30 December 2026. Candidate only. Not tested in Studio, not integrated.

## Problem

DA-040 checked the best tower for each payload. It did not check whether one tower is good enough against all of them. It is: in Standard and in Tight Budget, no legal tower beats the top build on average over a random payload.

- Standard: Brick, Wood x3, Bamboo, Rubber x3 (bottom to top). Wood x4, Brick, Concrete, Rubber x2 also keeps 7, 7, 6, 6, 7, 6 floors, against a best possible 8, 8, 6, 6, 8, 6 (payloads in Objects order).
- Tight Budget: Wood x5, Rubber x2.

Once players find these, rounds become ties.

## Change

- `Materials.Rubber.fade=.5`. In `Damage`, each further Rubber from the top soaks half as much as the one before. Other materials are unchanged.
- Tight Budget moves from 100 credits and 8 floors to 120 credits and 6 floors. No Rubber value tested fixed 100/8.

| Mode | Competitive builds before | After | Most used build after |
|---|---|---|---|
| Standard 150/8 | 1 | 9 | 25% |
| Tight Budget | 1 | 8 | 30% |

Material use across the competitive Standard builds after the change: Wood 100%, Rubber 91%, Steel 87%, Brick 79%, Bamboo 73%, Concrete 19%.

## Method

`tests/balance/verify.py` ports Damage and Scoring to Python, scores every legal tower (148,557 in Standard) against all six payloads, then finds the mix of builds that skilled players would settle on. "Competitive" means over 3% of that mix. No legal tower beats the final mix by more than 0.4%. Run from the repository root: `python tests/balance/verify.py`.

## Limits

- This is a port, not the Luau module. Replay a few stacks in Studio and compare before integrating.
- Skilled play is modelled. Real players still need DA-065 and DA-066.
- High Rise (200/12) also shows one dominant build, led by Steel and Brick, but was only searched to 8 floors. Not fixed here.
- Wood is in every competitive build as cheap base floors. Concrete is still weak.
