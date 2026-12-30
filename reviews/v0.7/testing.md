# Ben’s integration checks · 2026-12-30

Studio Luau, isolated memory stores and mock inputs. No production storage or transactions.

| Check | Expected and observed | Status |
| --- | --- | --- |
| tests/Progression.luau | Five surviving floors and a win gave 30 XP. A wipeout gave 10 with no victory. The next win crossed level 2. Replaying a round or daily claim after reconnect gave no extra reward. | Pass |
| Entitlements | Locked equip denied. A receipt replay for the same permanent item succeeded. Reusing it for another item failed. | Pass |
| tests/MockReceipts.luau against 9da5347 and 093146f | Duplicate fulfilled once. Throw, nil and false remained retryable without a recorded purchase. Recovery succeeded. | Pass |
| tests/Resilience.luau | Failed reads and writes stopped at three attempts. Original XP survived. A zero timeout returned false, then the pending write drained and replay preserved the total. | Pass |
| tests/ChallengeSelection.luau | Mock tile callbacks and a stub remote. Second selection survived fresh tables and reordering. Missing ID fell back to the first entry. | Pass |

Pending shared acceptance for DA-042 through DA-044, DA-048, DA-050, DA-052, DA-054, DA-057 and DA-061. Verify two-client privacy, idle and empty rounds, claims and all six payloads. No physical phone, human playtest, live transaction or release evidence. Before activation Haz must forward purchaseId through the disabled adapter. No purchase setup authorized.
