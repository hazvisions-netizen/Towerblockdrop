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
