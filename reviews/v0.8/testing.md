# DA-064 · Technical evidence

## Local Studio server and six genuine Studio clients

[Raw trace](ben-six.json) · scripted inputs on one Windows machine, 2.5× phase speed, no human participants. All six clients finished four result observations each, staggered over rounds 1–5. Rounds 2–4 had all six players reporting the same six bays. All 24 result samples showed zero impact accents. Peak 48 matched the existing limit. No persistent effect growth observed in this short run.

Server heartbeat averaged 58.0 Hz over 51.46 seconds, with a worst interval of 618 ms including startup. End memory 1,539 MB. During full rounds clients averaged approximately 13–15 FPS each, worst interval 390 ms, memory 1,512–1,582 MB, sampled receive 4.14–4.90 Kbps and send 0.42–0.55 Kbps. This is a performance concern. Local contention and background windows were not controlled. No mobile performance signoff or long-session leak claim.

Stats fields after the client ID and stats tag are round, seats, frames, elapsed seconds, maximum interval, peak and remaining accents, memory MB, receive and send Kbps. Final server row records players, frames, elapsed, peak interval and memory. Temporary probes removed.

## Regression coverage

- [V0.7 session and fixtures](../v0.7/testing.md) passed consecutive lifecycle, all six payloads, Standard, Tight Budget, High Rise, private progression, records, wipeout and idle exclusions, claim replay, cosmetics, spectator switching, mock failures and simulated portrait and landscape. Two clients saw separate totals and a shared badge. Other clients' trim and victory pixel checks remain open. These checks are carried forward, not a claim of a six-client rerun of every case.
- [Audio probe](ben-audio.json) used a runtime clone of the integrated module in Studio Play. Pitch values after @ are hundredths. All six local assets loaded. Three countdown cues, distinct material responses, wipeout thud versus spring and rising victory ticks passed. Final tick pitch 1.88 verified directly. Active snap volume changed immediately from 0.416 to 0.64, then all six reached zero including delayed notes. Reset left none playing. Concrete boom was still playing over a forced early result after 1.2 s. The same test passed after ef10db5 stopped prior cues at results. Intended layered impacts remain.
- Historical ID 203785492 resolved to Pop Close Sound, was absent from game cues and runtime Sound instances, and did not recur in the client log. Original warning source unconfirmed. Four looped sounds were idle character defaults. Haz’s separate DA-076 follows this baseline. No music or purchase changes.

Hardware, authorized human testing, production data, live analytics and purchases were not tested. DA-064 cannot close on these results alone.
