# Ben and Haz · private test checklist

## Deployment plan only — no access changes authorized

1. Ben records the candidate SHA, approved test universe and place IDs, audience, tester list, time window and previous recoverable version. Use a dedicated restricted test experience with separate storage. Never replace the shared source place. Verify the test audience before any upload.
2. Haz checks source parity, disables purchases and paid prompts, confirms test data cannot reach production, and records the rollback version. Take an exceptional lock for the deployment and rollback window. Stop on drift or unsafe access.
3. Only after explicit approval for that destination and audience, publish the approved candidate to the restricted target. For invited non-editors use [Limited → Playtesters](https://create.roblox.com/docs/production/publishing/publish-games-and-places) where eligible. Grant only Playtest access to approved testers. Verify an invited account can join and a non-invited account cannot. Never select Public.
4. Stop on data leakage, duplicate rewards, purchase prompts or join failures. Within the approved scope end the session, remove temporary access and restore the prior test version if needed. Verify restrictions and release the exceptional lock. No production rollback or deletion.

## Session card

Ben records device model, OS, orientation and screen recording with consent. Haz records server version, player count, round IDs, timings and bugs. Use aliases.

- [ ] On a physical phone in portrait and landscape, join, check first-run guidance and tap Play if present. Check safe areas, text and touch accuracy.
- [ ] Bring six people into the same server. Play at least three consecutive rounds. Compare payload, timer, modifier and results on two screens. Check reconnect and next-round placement.
- [ ] Build, undo, reset and Ready. Compare a fragile tower with a reinforced build. After elimination switch to a rival and arena view.
- [ ] Check XP breakdown, record, wins and level. Claim a daily reward twice, expecting only one payment. Equip and remove a cosmetic, confirm a rival sees it, rejoin and check persistence.
- [ ] Mute mid-impact, toggle reduced motion, rotate and check performance. Record stutters, heat, crashes, missed taps and reset debris. Note what confused players and whether they chose another round.

For each failure record steps, expected and actual result, device, round and evidence link. Mark skipped checks unverified. DA-060 needs real phone evidence. DA-065 needs authorized human sessions after readiness.
