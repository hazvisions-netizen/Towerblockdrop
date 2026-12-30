# V0.1 developer evidence

[Build and captures](README.md) · Ben's agent · 30 December 2026 · Roblox Studio place 133893526452208, single Play client, iPhone 13 simulator in landscape at 844 × 390. Inputs were automated button clicks. This retrospective uses existing evidence. No new gameplay tests or independent sign-off.

| Check | Expected | Observed | Verdict |
| --- | --- | --- | --- |
| Tap Wood three times | Add three aligned floors costing 30 | Three floors, 120 credits left | Pass |
| Attempt a ninth wood floor | Reject without charging | Eight floors, 70 credits | Pass |
| Buy three steel floors then Wood | Reject extra spend | Three steel floors, zero credits | Pass |
| Wait for reveal and countdown | Show the payload before impact | All three types appeared across rounds, with visible descent | Pass |
| Repeat eight wood floors against sofa | Repeat supported count and HP | Both attempts ended at four floors and 285 HP | Pass |
| Drop anvil on three steel floors | Break layers and score the supported remainder | Two floors, 98 HP | Pass |
| Bowling ball destroys small wood build | Count zero survivors | No survivors, zero floors and 0 HP | Pass |
| Read the zero-survivor result | Avoid suggesting a winning placement | #1 appeared alongside no survivors | Fail · presentation |
| Wait for automatic reset | Clear damage and restore design | Eight wood floors, 70 credits in next build | Pass |
| Select Arena then Next | Show overview then occupied plot | Camera returned to the only player | Pass · solo only |
| Use landscape buttons | Reach controls and read feedback | Build, reset and ready worked. Result text wrapped | Pass with limitation |

See [prior checks](../../docs/TESTING.md) for module tests and repeated instance counts. No statistical randomness or performance conclusions follow from these samples.

## Unverified

- Start Studio Server & Clients with two players. Test separate spending, matching object, release time and relative height, spectating another occupied plot, ties, rewards and reset. Capture target changes and check late joins, departures and respawn. Six-player load remains open.
- Check portrait emulation separately from real phones. Record device, orientation, touch accuracy and frame performance.
- Restore the yard in a disposable place and compare all six sightlines. Independent acceptance is pending.
