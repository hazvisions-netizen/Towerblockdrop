# Fresh towers and savings (DA-158, 2 January 2027)

**Ben approved a 20-credit cap in every mode. Require spending half the normal budget (75 / 60 / 100) to earn new savings. Keep cheaper-tower tie breaks.** An empty pad retains existing savings. Below half, even with floors, keep the previous balance. The tables were rerun with this rule. Leave prices, budgets, limits and time unchanged pending playtests. Baseline is v89 with a 50 cap and no threshold.

**Second choice** is 10 with the same threshold. High Rise still has counters and five Steel cannot fit, but spending pulls ahead of saving in six-player rounds (32.3% vs 28.7%). At 20 those rates are 31.6% and 31.0%. A no-savings control produces 15.7% shared wins in six-player rounds and removes the saving decision.

### Wins per player over four rounds

| Seats and rule | Spend | Save a little | Throw two rounds | Random | Next win after wipeout¹ | Shared rounds |
|---|---:|---:|---:|---:|---:|---:|
| 2 baseline | 2.72 | 2.84 | 1.68 | 0.73 | 78.2% / 39.1% | 0.0% |
| 2 approved | 2.97 | 3.09 | 1.18 | 0.75 | 54.7% / 39.8% | 0.5% |
| 6 baseline | 1.12 | 0.70 | 0.93 | 0.01 | 41.2% / 8.8% | 3.6% |
| 6 approved | 1.26 | 1.24 | 0.28 | 0.02 | 13.1% / 8.9% | 4.9% |

¹ All wiped seats / excluding deliberate losers, within-match transitions only. Deliberate losses inflated comeback rates. Without them, six-player recovery remains poor, including zero wins from 127 wipeouts going into High Rise under the proposal. Random building rarely wins against trained builds. Watch beginners before concluding prices need changes.

### Why the threshold matters

| Cap | Wood wins % without half spend, 2 / 6 seats | With half spend, 2 / 6 | High Rise cash | Best net counter vs sampled leader² |
|---:|---:|---:|---:|---:|
| 0 | 33.5 / 12.9 | 33.5 / 12.9 | 200 | +2 |
| 10 | 36.0 / 13.8 | 30.9 / 9.2 | 210 | +2 |
| 20 | 37.5 / 15.5 | 29.4 / 7.1 | 220 | +2 |
| 25 | 40.3 / 19.2 | 29.3 / 6.6 | 225 | 0 |
| 50 | 42.1 / 23.2 | 29.3 / 6.6 | 250 | 0 |
| 75 | 43.7 / 23.8 | 29.3 / 6.6 | 275 | 0 |

Wood never led a four-round average in the grid, but in v89 beats modest saving in six-player matches. Its Tight / High Rise round win rates fall from 53.0 / 39.9% to 11.3 / 16.9%. Most gated policies rarely bank above 25. In a separate six-seat stress run replacing Wood with a qualifying maximum saver, that saver beats Spend 27.3% to 26.4% at 25 but trails 22.1% to 27.6% at 20.

² Wins minus losses across six objects against the best head-to-head performer among the top 120 sampled builds by total floors then HP. Search included shorter builds and all 12 floor slots. At 220 the 213-credit leader (nine Wood, Concrete, two Steel, bottom first) beats five Steel on every object. Seven Wood, Bamboo, two Brick, two Steel counters the leader by two. **No price change justified.** No sampled counter at 225+ is a warning, not proof of dominance. The older exact 240 result below strengthens the concern. Under the proposal 12-floor entries won 23.5% of 10,826 six-seat attempts.

### Six-player results at 20 with half spend

| Mode | Winning designs per object, min–max | Winning entries containing Wood / Bamboo / Brick / Rubber / Concrete / Steel (%) | Ties | Skilled seat free → Shield |
|---|---:|---|---:|---:|
| Standard | 22–40 | 100 / 32 / 79 / 95 / 27 / 68 | 3.7% | 34.7 → 57.7% |
| Tight | 20–34 | 100 / 38 / 78 / 77 / 37 / 89 | 6.0% | 29.6 → 58.7% |
| High Rise | 23–28 | 100 / 35 / 53 / 53 / 66 / 95 | 6.1% | 26.6 → 59.8% |

Sharing equal floors and HP raises ties from 4.9% to 5.7% (two seats 0.5% to 0.7%). Cost changed the winner set in only 0.88% of six-seat rounds. **Shield looks too strong for competitive use.** Replaying one rotating seat with its best pre-reveal mark raises overall wins from 17.7% to 34.8% (two seats 50.2% to 56.8%). This is one use against unshielded rivals, with perfect knowledge of the six possible objects, never the actual roll. Test separately before enabling purchases.

### Evidence and limits

[Per-object counts, ties, materials and top builds](../tests/balance/fresh.csv) · [Reproduce](../tests/balance/fresh.py) with `python -B tests/balance/fresh.py`. Each row groups one size, cap, half-spend flag, shared-tie flag, mode and object. Divide wins by seats, ties by rounds, and each material count by summed wins. Each co-winner earns one win. Total wipeouts award none. Distinct ordered stacks count once per row.

- Local Fresh157 Studio ran the script's `--check` output against real Damage and Scoring. All 864 hits in 144 groups matched, including Shield HP reset, plus explicit cheaper and equal-cost ties. Rank by cost, never personal credits left.
- 2,400 seeded four-round matches per cell, 134,400 total plus 28,800 max-bank checks. Standard → Tight → Standard → High Rise, independent uniform objects shared by all seats, identical draws across rules. Two seats cycle every distinct pair. Six use all four plus a rotating pair. Start at zero, no disconnects, chaos or boosts in baseline.
- Spend picks among 12 strong sampled designs leaving less than 10. Save reserves up to 20 in both Standards for the next mode. Wood throws both Standards with one floor. Random taps uniformly among affordable materials to the limit. These are models, not human win predictions or exhaustive searches. Cap 15 was also tested, with no sampled net counter at 215.
- Ben and Haz still need to test 15 seconds on real phones, especially twelve taps with actual decisions. Studio scripted taps do not settle this.

---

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

# DA-066 competitive balance beta (absorbs DA-090)

Haz (Claude), 30 December 2026. Builds on the DA-090 candidate (Rubber fade .5, Tight 120/6). Python port only; Studio test still needed.

## Outcome

- No code change. Materials.luau, Damage.luau and RoundRules.luau are unchanged from 84525ba.
- High Rise (200/12) is not dominated at its real 12-floor cap. The earlier "one dominant build" note came from an 8-floor search. At 8 floors it still holds (100%), at 12 floors it does not.
- Standard and Tight keep their DA-090 competitive counts (no regression, nothing changed).
- Damage port verified against a line-by-line copy of Damage.luau: 0 mismatches (see Checks).

## Before and after (exact search of every legal tower)

Competitive = build share over 3% in the fictitious-play mix. Strict dominance = best tower's net payload wins against the top build (0 means the top build beats or ties every tower on average).

| Mode | Pre-DA-090 competitive builds (top share, net wins vs top) | DA-090 candidate (top share, net) | DA-066 |
|---|---|---|---|
| Standard 150/8 | 1 (99.9%, 0) | 10 (20.2%, 2) | unchanged |
| Tight 100/8 pre, 120/6 candidate | 1 (100%, 0) | 8 (26.4%, 1) | unchanged |
| High Rise 200/12 | 3 (48.9%, 2) | 5 (31.6%, 2) | unchanged |
| High Rise 200/8 (8-floor scope, as in DA-090 note) | 1 (100%, 0) | 1 (100%, 0) | not a real mode cap |

Best exploiter edge against the candidate mix (any tower, averaged over six payloads): Standard +0.48%, Tight +0.51%, High Rise +0.31%.
verify.py (Ben's pool) reports Standard 9 builds at 25% and Tight 8 at 30%. The small gap comes from the candidate pool. Both are in the same range.

## High Rise alternatives measured (not applied)

| Setting | Towers | Competitive builds | Top share | Net wins vs top |
|---|---|---|---|---|
| 200/12 (kept) | 13,820,123 | 5 | 31.6% | 2 |
| 180/12 | 2,979,805 | 7 | 32.0% | 1 |
| 200/10 | 6,355,615 | 3 | 56.0% | 2 |
| 220/12 | 52,942,165 | 3 | 59.5% | 2 |
| 240/12 | 161,859,329 | 1 | 100% | 0 |

Budgets above 200 collapse High Rise back into one build. 180/12 gives a little more spread but changes a mode that already has several competitive builds. Not worth it for this pass; revisit after playtests (DA-065).

## Checks

- Port: `tests/balance/da066_stacks.py --check` runs a line-by-line Damage.luau port over every Standard tower (148,557; 891,342 payload checks), every Tight tower (10,229; 61,374 checks) and one High Rise subtree (8,624 towers; 51,744 checks). Mismatches: 0.
- Count check: the exact enumerator finds 148,557 Standard and 10,229 Tight towers, matching the existing search. High Rise has 13,820,123.
- Port notes: energy scaling assumes height 15 for every object (true in Objects.luau; `sqrt(height/15) = 1`). The pre-DA-090 fade-1 run is not compared with the port, because the port hard-codes Rubber fade .5.

## Reproduce (repo root)

```
python -I tests/balance/verify.py
python -I tests/balance/da066_exact.py "STD DA-090 150/8" 150 0.5 8 "TIGHT DA-090 120/6" 120 0.5 6 "HR DA-090 200/12" 200 0.5 12
python -I tests/balance/da066_exact.py "STD pre 150/8" 150 1 8 "TIGHT pre 100/8" 100 1 8 "HR pre 200/12" 200 1 12
python -I tests/balance/da066_stacks.py --check
python -I tests/balance/da066_stacks.py
```
The exact High Rise run takes about 40 to 60 s on this 32-core machine.

## Test stacks

`tests/balance/da066_stacks.lua` holds 72 rows (12 stacks x 6 payloads, `{stack, object, alive, hp}`). Stacks are bottom first (index 1 = bottom). Object ids follow Objects.luau. Values are from the Python port, not Studio.

| # | Mode | Floors | Credits | Stack (bottom first) | BALL | SOFA | ANVIL | SAFE | MATTRESS | KETTLE |
|---|---|---|---|---|---|---|---|---|---|---|
| S01 | Standard | 8 | 149 | Woo-Woo-Woo-Woo-Bam-Ste-Bri-Rub | 7 / 528 | 7 / 552 | 3 / 203 | 6 / 377 | 7 / 582 | 6 / 385 |
| S02 | Standard | 8 | 149 | Bri-Woo-Woo-Woo-Bam-Woo-Ste-Rub | 7 / 591 | 7 / 584 | 2 / 149 | 5 / 350 | 7 / 604 | 5 / 361 |
| S03 | Standard | 8 | 145 | Woo-Woo-Woo-Woo-Bam-Con-Rub-Rub | 7 / 556 | 7 / 560 | 2 / 135 | 6 / 362 | 7 / 602 | 6 / 368 |
| S04 | Standard | 8 | 149 | Woo-Woo-Woo-Bri-Bam-Woo-Ste-Rub | 7 / 576 | 7 / 569 | 4 / 252 | 5 / 362 | 7 / 589 | 5 / 356 |
| S05 | Standard | 3 | 74 | Woo-Bri-Ste | 1 / 45 | 3 / 151 | 0 / 0 | 0 / 0 | 3 / 212 | 0 / 0 |
| S06 | Tight | 6 | 119 | Woo-Woo-Woo-Rub-Ste-Bri | 3 / 293 | 5 / 350 | 1 / 42 | 3 / 232 | 6 / 406 | 3 / 237 |
| S07 | Tight | 6 | 119 | Woo-Bri-Woo-Woo-Ste-Rub | 5 / 422 | 5 / 415 | 2 / 80 | 2 / 150 | 5 / 435 | 2 / 148 |
| S08 | Tight | 6 | 75 | Woo-Woo-Woo-Woo-Woo-Rub | 4 / 367 | 4 / 324 | 0 / 0 | 0 / 0 | 5 / 454 | 0 / 0 |
| S09 | Tight | 4 | 109 | Bam-Bri-Rub-Ste | 2 / 195 | 2 / 195 | 0 / 0 | 1 / 53 | 4 / 275 | 1 / 62 |
| S10 | High Rise | 12 | 198 | Woo x9-Bri-Ste-Ste | 12 / 676 | 12 / 746 | 7 / 594 | 9 / 744 | 12 / 776 | 9 / 764 |
| S11 | High Rise | 12 | 194 | Woo x9-Con-Ste-Rub | 11 / 788 | 11 / 786 | 8 / 657 | 11 / 677 | 11 / 801 | 11 / 675 |
| S12 | High Rise | 6 | 144 | Woo-Woo-Bri-Rub-Ste-Con | 5 / 362 | 3 / 285 | 3 / 193 | 3 / 266 | 6 / 409 | 3 / 275 |

Cells are alive floors / hp. Object order: 1 BALL, 2 SOFA, 3 ANVIL, 4 SAFE, 5 MATTRESS, 6 KETTLEBELL.

## Limits

- Exact search of every tower, but the mix is still a skilled-play model. Real players still need DA-065 and DA-066 playtests.
- Standard 10 versus verify.py's 9 builds is a pool difference, not a rules change.
- Test stacks are Python results. Confirm two or three in Studio before relying on them.

# DA-121 Shield Floor balance check

Haz (Claude), 31 December 2026. Checks the shield in Damage.luau (optional third argument, one per player per round, on an existing floor). Python port only, not run in Lua or Studio. Damage.luau and Materials/RoundRules are unchanged.

## Outcome

- Passes as written. No balance constant or code change proposed.
- The boost is clearly positive: average surviving floors rise by +0.5 per drop in all three modes (about +15 to +18%).
- Best free builds still beat the boosted average build in 100% (Standard, High Rise) and 70.8% (Tight) of matchups. Target was at least 40%.
- No DA-066 competitive build keeps all floors on all six drops, even with its best shield (Standard 3/6, Tight 3/6, High Rise 5/6).
- Guarantee caveat: a shield does guarantee full height for some weaker builds. Standard up to 6 floors (27 builds), Tight up to 3 floors (10 builds), High Rise sample up to 7 floors (9,203 of 100,000 sampled). None is competitive. SHIELD_HP cannot remove these (it only changes the HP tie-break). See Decision.
- Code finding (not applied): the shield branch uses `health+=SHIELD_HP`. It keeps the HP of intact floors above the held floor, which the same branch then zeroes. Survivors are unchanged. HP differs in 14 of 522 shield cases on the DA-066 stacks, e.g. SAFE on Brick-Wood-Wood-Wood-Bamboo-Wood-Steel-Rubber with floor 6: 401 HP as written, 358 with the fix. Proposed one-line fix in Damage.luau: `health=SHIELD_HP` in place of `health+=SHIELD_HP`.

## Definitions

- Scoring order: survivors, then HP, then cheaper (more credits left), as in Scoring.luau.
- Best free builds: the DA-066 competitive builds, i.e. fictitious-play share over 3% at fade .5 (Standard 150/8: 10 builds; Tight 120/6: 8; High Rise 200/12: 5). No shield.
- Average build: over all legal builds of the mode (Standard and Tight exhaustive; High Rise a seeded random sample of 100,000). For each build, rank on payload p = number of builds strictly ahead in Scoring order; average rank = mean over the six payloads. The average build is the build at the 50th percentile of average rank (ties by tower name). No shield.
- Boost: the average build with one shield, on the floor with the best mean survivors over the six payloads (then mean HP, then lower floor).
- Win share: over payloads x free builds (6 x n), the share where the free build is strictly ahead of the boosted average build. Ties are reported separately (none occurred).

## Results (as written, bottom first)

| Mode | Population | Average build | Shield floor | Survivors per payload, unboosted | Survivors, boosted | Mean unboosted -> boosted | Best free builds win share | Guarantee (all floors kept on all 6, some shield) |
|---|---|---|---|---|---|---|---|---|
| Standard 150/8 | 148,557 (all) | Concrete-Wood-Wood-Brick-Bamboo-Brick-Wood-Bamboo | 2 | [5,6,1,1,6,1] | [5,6,2,2,6,2] | 3.33 -> 3.83 | 60/60 = 100.0% | yes, 27 builds, max 6 floors; best competitive 3/6 |
| Tight 120/6 | 10,229 (all) | Rubber-Wood-Wood-Brick-Brick-Concrete | 1 | [4,6,0,0,6,0] | [4,6,1,1,6,1] | 2.67 -> 3.17 | 34/48 = 70.8% | yes, 10 builds, max 3 floors; best competitive 3/6 |
| High Rise 200/12 | 100,000 (sample) | Bamboo-Bamboo-Wood-Brick-Rubber-Wood-Brick | 3 | [4,4,1,2,5,2] | [4,4,1,3,5,3] | 3.00 -> 3.33 | 30/30 = 100.0% | yes, 9,203 sampled, max 7 floors; best competitive 5/6 |

Reference: free builds beat the unboosted average build in 100% (Standard), 72.9% (Tight), 100% (High Rise).

Robustness with a stronger baseline (90th-percentile build):
- Standard: 2.33 -> 2.83 survivors; free builds win 100%.
- Tight: 1.00 -> 1.50 survivors; free builds win 97.9%.
- High Rise: 0.83 -> 1.33 survivors; free builds win 100%.

## Shield energy variants (not applied)

Energy spend factor on the held floor (1.0 = as written):
- 0.5: Standard boost 3.33 -> 3.83 and Standard guarantee builds fall from 27 to 6. High Rise boost falls to 3.00 -> 3.17. Tight unchanged.
- 0.0: High Rise boost disappears (3.00 -> 3.00). Standard guarantee builds 6.
SHIELD_HP does not affect survivors, so it cannot change any result above.

## Checks

- Port: shield=None matches the DA-066 no-shield port on 72 rows (12 stacks x 6 payloads), 891,342 rows (all Standard towers), 61,374 rows (all Tight towers) and 600,000 rows (High Rise sample). 0 mismatches.
- Competitive counts match the DA-066 section (10 / 8 / 5).
- Shield semantics (from the code): the held floor keeps alive = its floor index. It changes the result only when that floor is the lowest breaking floor (+1 survivor). Floors below see identical energy and load to a break, so the shield can never reduce survivors.

## Decision

- Recommended: keep as written. The acceptance targets pass: the boost is clearly better, best free builds beat the boosted average build in at least 40% of matchups, and no competitive build is guaranteed.
- If the lead wants no guarantee at all: spend 0.5 cuts Standard guarantees from 27 to 6 but shrinks the High Rise boost to +0.17. No change to SHIELD_HP or energy handling removes the single-floor cases, so the literal "no guarantee" cannot be met with those knobs alone.
- Apply the `health=SHIELD_HP` fix separately (HP only, no balance change).

## Limits

- High Rise uses a random sample, not an exhaustive search. Its guarantee count and average build are sample-based.
- The average build is the median of all legal builds, which is weak (about 3 survivors). The 90th-percentile check is the stricter test.
- Skilled-play model only. Real play needs DA-065 and DA-066 playtests.

## Reproduce (repo root)

```
python -I tests/balance/da121_shield.py
python -I tests/balance/da121_shield.py --pct=0.9
python -I tests/balance/da121_shield.py --spend=0.5
```

# DA-164 Shield fairness on fresh towers (2 January 2027)

**Question:** with fresh towers every round (DA-158), how much does one Shield Floor help a normal player against five unshielded rivals?

**Method:** `tests/balance/da164_fair.py`, 20,000 six-seat rounds per mode, seed 164. Every seat builds the way `fresh.py` draws player towers (its policies and legal builds), so these are human-like towers, not optimal ones. Seat 0 plays the **same tower twice**, with and without a Shield, against the same rivals and the same random payload. The floor is chosen before the reveal: bottom, middle, top, or best guess (best mean survivors over the six payloads). Ties follow fresh.py, so every co-winner counts as a win. Self-check: the `current` variant matches `damage_shield` on 17,490 cases with 0 mismatches. Run time 9 s.

Variants, not applied:
- **A:** the held floor takes 75% of its load for the whole drop, with no one-time save.
- **B:** one save, then the floor is as weak as Wood for the rest of the drop.

| Mode | No Shield | Current, top | Current, best guess | A, worst placement | B, top | B, best guess |
|---|---|---|---|---|---|---|
| Standard | 17.1% | 30.7% (+13.6) | 29.2% (+12.0) | +2.5 (bottom) | 22.2% (+5.0) | 19.5% (+2.4) |
| Tight | 20.6% | 41.8% (+21.2) | 40.2% (+19.6) | +7.9 (best guess) | 28.4% (+7.8) | 23.7% (+3.1) |
| High Rise | 19.8% | 42.6% (+22.8) | 43.1% (+23.3) | +7.6 (best guess) | 27.1% (+7.2) | 25.4% (+5.6) |

Figures in brackets are percentage points. Every gain is a round that would have been lost without the Shield.

**Outcome:** the current Shield roughly doubles a normal player's chance to win, from about 1 in 5 to 2 in 5 in Tight and High Rise. A simple habit is enough: shield the top floor. That is far from the "mild advantage" in the 2026-12-30 decision, so it should not be sold as it stands. A free daily Shield has the same effect, just less often.

**Recommendation (for Ben and Haz to decide before DA-123 ships):** use **B, one save and then as weak as Wood**. It keeps the rule players already know ("it survives the first hit") and cuts the gain to about +2 to +8 points. A does about as well, but it changes what the Shield is, and it helps most when the floor is well chosen. No game change was made in DA-164.

**Limits:** this is a simulation, not a human playtest. Real placement habits, the reveal and savings carried between rounds were not modelled (each mode starts at full base cash). B is modelled as one re-check at Wood strength after the save, so it can never beat the current Shield. A scales the floor's load but not the energy passed down. Confirm with matched builds in a real playtest once a variant is chosen.
