# KL Rahul batting evolution: speed, role and the 152* test
CricketDream Research • 29 December 2026

**Original interactive study:** https://www.cricketdream.in/research/kl-rahul-batting-evolution

KL Rahul reached 174.41 in IPL 2026 at a time when the league itself was
scoring quicker. Matching each ball to other players in the same year,
fixed over phase and batting-position band gives a 169.98 reference.
Removing the extraordinary innings of 152* on 25 April yields 161.54
vs 168.93. The improvement in raw rate persists, but the relative scoring
advantage flips. This selectively removed innings is a sensitivity check,
not a fair alternative ranking or causal inference.

| IPL season | Runs | Balls | Actual SR | Matched SR |
|---|---:|---:|---:|---:|
| 2024 | 520 | 382 | 136.13 | 155.73 |
| 2025 | 539 | 360 | 149.72 | 154.92 |
| 2026 | 593 | 340 | 174.41 | 169.98 |
| 2026 excluding 152* | 441 | 273 | 161.54 | 168.93 |

![KL Rahul scoring stress test](charts/preview.jpg)

The study also examines his first ten balls in an innings, phase splits
and opening versus middle-order batting in IPL, ODI, T20I and Tests.
International archives have known Afghanistan omissions. The covered
international counts are not presented as complete career records.

## Reproduction
- `data/batting.csv`: season, era, role, entry phase, batting position aggregates.
- `data/adjusted.csv`: weighted benchmark and actual rates, including stress test.
- `data/innings.csv`: counts, first ten BF, milestones and role comparisons.
- `data/peers.csv`: recent IPL opening peers (>=200 balls).
- `METHODS.txt`: source ledger, archive exclusions, exact specifications.
- `INPUT-CHECKSUMS.txt`: original archive SHA-256 identities.
- `code/`: standard-library Python scripts and original graphic Swift source.

Download the named four JSON archives from [Cricsheet](https://cricsheet.org/downloads/).
The files change as upstream data is added. Check the pinned hashes and run:

```sh
python3 code/audit.py /path/to/zips > /tmp/batting.csv
python3 code/adjust.py /path/to/zips /tmp/peers.csv > /tmp/adjusted.csv
python3 code/innings.py /path/to/zips > /tmp/innings.csv
cmp data/batting.csv /tmp/batting.csv
cmp data/adjusted.csv /tmp/adjusted.csv
cmp data/innings.csv /tmp/innings.csv
cmp data/peers.csv /tmp/peers.csv
shasum -a 256 -c SHA256SUMS
```

Contains information from Cricsheet under ODC-BY 1.0. Independent raw-archive
recalculation matched all reported headline figures, including stress test,
first ten and cross-format roles. No external peer review, no protected
match archives, no third-party photography or player-private data.

## 30 December update: Match-level contextual batting pace and outcomes

The original batting and matched-scoring files above are unchanged. The additional study contains derived match and season aggregates, actual team outcomes, recorded Player-of-the-Match awards, first-ten-ball rates, and contextual runs above or below a role/phase/season benchmark. The operational +10-run threshold marks high-surplus contributions and may be changed in the interactive article. It does not attribute wins causally to an individual. No Test pace benchmark or missing-cell imputation is used.

See [detailed extension methodology](IMPACT-METHODS.txt), [match aggregates](data/match-impact.csv), [season aggregates](data/season-impact.csv), and [reproduction script](code/match-impact.py). Original raw archive filenames and checksums are unchanged. Reproduce with `python3 code/match-impact.py /path/to/input/archives /tmp/impact-out rahul`. No raw source deliveries are redistributed. The underlying data licence and original code-sharing terms remain as stated in DATA-LICENSE.md.

The new derived match/season aggregates are made available under [ODC-BY 1.0](https://opendatacommons.org/licenses/by/1-0/), containing information from [Cricsheet](https://cricsheet.org/downloads/). Preserve attribution and the [original source licence text](CRICSHEET-ODC-BY-LICENSE.txt); [Cricsheet licensing information](https://cricsheet.org/licensing/). The original repository DATA-LICENSE.md and code-sharing terms are unchanged.

For the independently checked official match and selection statements, see the [supplementary editorial source ledger](EDITORIAL-SOURCE-LEDGER.txt). These are references to factual verification, not an alternative redistributed source database.
