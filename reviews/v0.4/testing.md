# DA-037 · Targeted checks

Ben · 2026-12-30 · Windows Studio · disposable Place1 with the full six-bay yard and current server scripts. DevMode accelerated setup only. Forced drops ran at normal speed. [Client trace](ben-clients.json) · [Solo measurements](ben-rounds.json)

| Check | Expected | Observed | Verdict |
| --- | --- | --- | --- |
| Two Studio clients, no bots | Same anvil, wood loses to steel | Same server timestamp and 15-stud gaps. Contact sampled at 1.234 and 1.240 s. Both saw Player2 win with 2 floors | Pass |
| Post-collapse camera and identity | Switch without receiving a reward | Player1 switched to Player2, saw 0 floors and 0 wins. Player2 saw ★ YOU and 1 win | Pass |
| Ball against steel/rubber/wood/brick/wood/wood | 3 survive | 3, narrow survival label | Pass |
| Sofa against concrete/wood/brick/rubber/concrete/wood/wood | 5 survive | 5 and 357 HP, #2 | Pass |
| Anvil against eight wood and three steel | 0 versus 2 | Full collapse and two steel floors. Watched Bot1 after losing | Pass |
| Safe against five wood/rubber/steel/wood | 4 survive | 4, victory, next build restored stack. Bamboo rival active | Pass |
| Reduced motion and sound | Low mode, mute, cleanup | Desktop buttons showed low and 0%. Normal session showed full and 65%. Clip has stereo AAC, peak −10.4 dB | Pass |
| Simulated iPhone 17 Pro | Six choices and clear contact | Both layouts fit. Portrait sofa initially crowded settings. Corrected framing cleared contact and results | Visual pass |

The five-tower runs used four bots. Before the correction the ball and anvil peaked at 44 cosmetic parts, reduced anvil at 21. The final safe reached 44 and sofa 48 of 48. These counts exclude the tower models. Normal test drops averaged 60 FPS in Studio, no sampled frames above 50 ms and zero remaining accents at results and next build. Client output showed funnel events and no observed script errors. Restored defaults, stopped play and removed temporary probes.

The first-pass ball, anvil and build stills precede hiding detached number labels, adjusting survivor transforms, increasing celebration fragments and correcting portrait framing. Final checks covered two-client anvil, recorded safe and portrait sofa. No gameplay regression observed. Hardware touch and frame times (DA-036), six real clients, very long ties, first-session hint readability and Creator Dashboard delivery remain unverified. No public playtest or live analytics checks.
