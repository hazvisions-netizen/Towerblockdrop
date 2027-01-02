# Decision log

Dates record when requirements were documented. Approval means specified by the project brief, not independent acceptance of the implementation. Either developer may approve a change. Record who approved it. Preserve earlier entries and record supersession.

| Date | Decision | Reason | Alternative considered | Systems | Approval |
|---|---|---|---|---|---|
| 2026-12-30 | Deterministic server damage and bounded visual debris | Fair repeatable outcomes | Unrestricted physics | Damage, Effects | V0.1 brief |
| 2026-12-30 | Connected height, then HP, then lower cost, shared exact ties | Reward surviving builds | Count detached floors | Scoring | V0.1 brief |
| 2026-12-30 | 150 credits, eight modules, wood 10, brick 20, rubber 25, concrete 35, steel 50 | Trade height for strength and absorption | Freeform construction | Materials, Tower | V0.1 brief |
| 2026-12-30 | Tap controls and industrial palette | Fast mobile comprehension | Precision placement | HUD, View | V0.1 brief |
| 2026-12-30 | Temporary wins only | No paid advantage | Persistent economy | Rounds | V0.1 brief |
| 2026-12-30 | GitHub main, explicit place lock and manual source sync | Avoid conflicting place edits | Automatic Rojo migration | All | Setup brief |
| 2026-12-30 | Single-developer approval, V0.2 planned (audio, onboarding, one payload and material, VFX, props, analytics) | Faster progress for a two-person team | Both developers approve every change | All | Haz |
| 2026-12-30 | DA-031: keep temporary session wins through V0.2, no DataStore or leaderboard yet | Keeps the no-paid-advantage V0.1 decision, avoids persistence risk, and waits for DA-030 retention data | Persistent wins or a global leaderboard now | Rounds | Haz |

| 2026-12-30 | Full V0.5–V1.0 backlog visible now; parallel implementation by claimed paths with one consolidated final refinement pass | Reduce idle time and repeated polish loops; retain targeted acceptance and integration gates | Sequential milestone-only development | TASKS, ROADMAP, all systems | Ben (roadmap request) |
| 2026-12-30 | Plan persistent, non-competitive progression and earned cosmetics from V0.5; revisit the temporary-session-only DA-031 decision prospectively | Replayability without paid power | Session wins only | Progression, Rounds, Scoring, cosmetics | Ben (V1.0 scope; subject to implementation and acceptance) |
| 2026-12-30 | V0.7 planned cosmetic-only monetisation; V1.0 public launch requires separate human authorization | Preserve fair competition and safe release | Paid competitive advantage or automatic publication | Entitlements, store, release | Ben (roadmap scope, not authorization to transact or publish) |
| 2026-12-30 | DA-039 round modes: Standard 150/8 odd rounds, Tight Budget 100/8 and High Rise 200/12 alternating on even rounds, reused designs trimmed from the top | Replayability without new controls | Random modes or player votes | Rounds, Tower, RoundRules | Haz |
| 2026-12-30 | DA-040 balance: Bamboo 20 cr strength 24, Steel 44 cr | Removes Bamboo dominance and makes Steel usable in Tight Budget (docs/BALANCE.md) | Damage formula changes | Materials | Haz |

| 2026-12-30 | Concurrent Team Create by verified path ownership, superseding routine place locks | Independent edits can proceed together | Global lock for every edit | DEVELOPMENT.md exceptional operations only | Ben |
| 2026-12-30 | Main menu with Play, Party, Settings, Daily Spin, Shop and Profile. Players queue only after Play. The daily spin is free, once per UTC day, XP only, with odds shown. Party mode uses friend invites and reserved servers | Clear entry point and replay hooks for younger mobile players without paid randomness | Auto-join with no menu; paid spins | HUD, Rounds, Progression | Haz |

| 2026-12-30 | The harbour map (DA-116) and crowd platform (DA-117) are part of launch; extra locations come after launch | Scenery and seeing your friends watch are central to the look Ben wants | Keep the current yard for launch; build several maps before launch | DropYard, View, Rounds seats, DA-069 | Ben |

| 2026-12-30 | Cheap repeat boosts with a mild advantage are planned, starting with an unbreakable platform for about 10 Robux. Chaos purchases that hit the whole server are planned too (DA-125). How they work exactly is still a proposal. Replaces the cosmetic-only rule for these boosts. Purchases stay off until Haz agrees too | Repeat spending matters and cosmetics alone will not bring it | Cosmetic-only shop | DA-121, DA-122, DA-123, MONETISATION | Ben |
| 2026-12-30 | Private builds may be published as work is integrated, while only Ben and Haz can play | Real phone and party tests need a published build | Studio only until launch | DEVELOPMENT, DA-075, DA-098 | Ben |

| 2026-12-30 | Four more maps come before launch, right after the crowd platform: Skyscraper rooftop, Moon base, Everest summit, Underwater ruins. Replaces the earlier line that extra locations come after launch | Ben wants rich, varied worlds like the best Roblox games | Extra locations only after launch | DA-118, DA-119, DA-128 to DA-131 | Ben |

| 2026-12-31 | Phones will be landscape only. New screens and maps are designed for landscape first | More room for towers, crowd and buttons | Supporting both ways round | DA-137 | Ben |

| 2026-12-31 | Players vote for the next map after every four rounds, from three pictures, with no extra waiting. Random if nobody votes | A round is only about 31 seconds, so a vote every round would be too much, and random alone gives players no say | Always random; vote every round | DA-118, DA-120 | Ben |

| 2026-12-31 | Detail comes before speed on maps. Up to 8 ms per frame slower than the harbour in Studio is fine, slow phones get a lighter version, and a real phone test decides before launch | Codex was leaving out detail to save a few milliseconds | Never slower than the harbour | DA-128 to DA-131, DA-134, DA-141, DA-142 | Ben |

| 2026-12-31 | Ben's approval alone is enough to put a map in the shared place, enable it and publish it privately. Haz does not need to approve maps, but is kept informed in docs/TASKS.md. Making the game public and turning purchases on still need a clear yes from both | Finished maps were waiting for a second approval | Both approve the pictures of every map first | DA-128 to DA-131, DA-134, DA-139 | Ben |

| 2026-12-31 | The interface gets one new style: Demolition Show (mockup B). Slanted black plates, orange, hazard stripes, Bangers for big moments and Oswald for the rest. Rules in DESIGN_SYSTEM.md | Ben finds the current text and style poor, and this look is dramatic and our own | Toy Pop; Clean Pop; keeping FredokaOne | DA-143, DA-124, DA-137, DESIGN_SYSTEM | Ben |

| 2027-01-01 | Show real maps in Workspace.MapDisplay for editing, with camera-only local plugin. At startup isolate the display immediately, restore validated maps to storage and skip invalid ones. Harbour stays in place. | Ben approved DA-150 in place of the offline viewer. Test locally first, wait for Ben to confirm v80, then use a separate migration lock and restore point. No publish. | Separate viewer file | DA-150 | Ben |

| 2027-01-01 | Clear daylight only in Edit. Restore the original lighting and effects before gameplay, including a code fallback. Hide sky shells locally in the overview only. | Ben approved this narrow exception for five readable maps. No publication. | Hazy overview | DA-150 | Ben |

| 2027-01-01 | Towers are cleared after every round. Unspent credits roll over to the next round, at most 50 to start with | Better game loop: spend now or save. Found by Ben in playtesting | Keep the old tower; savings without a limit; only half rolls over | DA-157, DA-158 | Ben |

| 2027-01-02 | Add an object book with rare drops, three goals on screen and a mystery object for tomorrow, after the harbour and before the boost shop | The drop is strong, but players have too few reasons to stay and return | Only the book; all three before the harbour | DA-160, DA-161, DA-162 | Ben |

| 2027-01-02 | At most 20 saved credits per round in every mode. New savings only after spending at least half of the normal budget; old savings stay | Losing on purpose beat saving a little in the six-player test, and High Rise stays open | Limit 25 or 50; losing old savings too | DA-158 | Ben |
| 2027-01-02 | Upgrade the harbour we already have into a busy port. Do not replace it with a tropical lagoon | Ben wants our own harbour, only much better | Lagoon with arch, cliffs and village, kept on branch ben/DA-134-harbour | DA-134, DA-166 | Ben |
| 2027-01-02 | Bots fill empty places up to six, are clearly marked and can win a round | Six towers make the show, and a win must mean something | Up to four; real player always wins; normal names | DA-169 | Ben asked for bots; rules by three-way vote |

Specific damage coefficients, camera tuning and placeholder art remain subject to playtest review.
