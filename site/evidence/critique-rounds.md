# Visual critique rounds — showcase site

Q3 allows at most three repair/recapture rounds. This log records the rounds actually used.

| Round | Verdict | What it said | Repair applied |
|---|---:|---|---|
| Initial (round 1) | 88/100 | Zero Blocker/High; gate ledger reads as intentional and headline balance is acceptable, but below the ≥90 bar. | Gate ID 18px, uppercase mono labels, 84px cells. |
| Async pixel critique of the round-1 frame | 71/100 | High: lower-right half effectively empty; card surface 1.15:1 against page; gate strip had no discrete cells. Medium: ~9px labels, faint secondary CTA, unframed toggle. | Moved the gate ledger to a full-width 10-cell band (1120px at 1440, 2px dividers, `rgb(136,149,137)`), darkened `--surface-2` to `#dfe6dd`, raised labels to 12px, gave the toggle a 2px border, filled the secondary CTA. |
| Round 2 rescored | 73/100 | Blocker: empty lower-right region beside `WHY IT EXISTS`. High: secondary CTA still read as unfilled. | Added a `Named artifacts` card at x=865,y=839,w=408,h=212; changed the secondary CTA to `--accent-soft` with an accent border. Recaptured 1440, 768, 390 and dark. |
| Round 3 | pending | Fresh scored verdict requested from a delegated visual reviewer; the primary vision model was rate-limited. | None — three rounds are now exhausted. |

Rule applied: 71/100 and 73/100 are evidence, not PASS. With three rounds used and no fresh ≥90 verdict, Q3 stays UNVERIFIED.
