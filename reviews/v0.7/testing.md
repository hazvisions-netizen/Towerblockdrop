# Ben’s integration checks · 2026-12-30

Studio Luau, isolated memory stores and mock inputs. No production storage or transactions.

| Check | Expected and observed | Status |
| --- | --- | --- |
| tests/Progression.luau | Five surviving floors and a win gave 30 XP. A wipeout gave 10 with no victory. The next win crossed level 2. Replaying a round or daily claim after reconnect gave no extra reward. | Pass |
| Entitlements | Locked equip denied. A receipt replay for the same permanent item succeeded. Reusing it for another item failed. | Pass |
| tests/MockReceipts.luau against 9da5347 and 093146f | Duplicate fulfilled once. Throw, nil and false remained retryable without a recorded purchase. Recovery succeeded. | Pass |
| tests/Resilience.luau | Failed reads and writes stopped at three attempts. Original XP survived. A zero timeout returned false, then the pending write drained and replay preserved the total. | Pass |
| tests/ChallengeSelection.luau | Mock tile callbacks and a stub remote. Second selection survived fresh tables and reordering. Missing ID fell back to the first entry. | Pass |

## Shared Studio acceptance

Ben, 30 December 2026. Place 133893526452208. Candidate d1c9bd8 with subsequent scoped parity against 08e38fe. No live data, purchase, physical phone or human playtest.

- Two genuine Studio clients with scripted inputs and 2.5× phase timing. First harness timed out due to missing logging. Corrected run completed seven rounds. The second client spectated round one. All six object IDs appeared in sequence across Standard, Tight Budget and High Rise. Both ended with best 2. Player1 reached 128 XP, 3 wins, level 2 and Player2 reached 91 XP, 2 wins. Pass.
- Expected no win on collapse and no payout for inactive or empty towers. A wipeout gave 10 participation only. Round seven left XP and rewarded round counts unchanged for both. The log's victory field retains the last earned result, while the HUD hides stale gains. Pass.
- Three challenge claims sent twice each added exactly 15 XP each. Server fixture granted cosmetics to Player1. Player2 saw the diamond on Player1, with separate private totals. Solo Equip rejected locked Burst then replicated Trim false and true. Remote trim and victory palette pixels were not separately captured.
- Solo Play at normal speed showed the onboarding skip prompt, switching from arena to Bot1, Sound 0% and low motion. Recording includes sound. Simulated iPhone 17 Pro at 401×778 and 750×381 showed the collection and challenge controls. No physical touch or subjective audio certification.
- Mock tests verified the disabled purchase service and receipt replays separately. Haz forwarded purchaseId in the reconciled adapter. Studio saves are memory only. Production persistence, marketplace and release remain unverified.

[Trace](ben-clients.json) entries pair client ID with event data. Result fields are round, object, surviving floors (-1 spectator), XP, rewarded rounds, last victory XP, rival badge flag, HUD text, challenge count, rules, visible names, wins and best. Claim fields are ID, XP before and after, and expected gain.
