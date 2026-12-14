# Speculative Decoding Report: dsv41-1214-exl3-3bpw-mcg-m5-ultra (speculative)

- Model: `DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-mcg`
- Summary: drafted 101.5 vs plain 49.9 tok/s (2.03x); greedy parity 2/4 (diff: prose, code); engine 2.88 tok/rnd, 61% accept, 28.3 ms/rnd
- Engine rounds: **2.876 tok/round** | drafts/round 3.034 | accepted 61.5% | 28.34 ms/round

| Domain | Drafted (tok/s) | Undrafted (tok/s) | Speedup | Drafted TTFT | Parity | SHA |
|---|---:|---:|---:|---:|---|---|
| `prose` | 73.9 | 49.8 | 1.48x | 0.085s | DIFF | `564afc44d33d` |
| `code` | 104.2 | 49.9 | 2.09x | 0.092s | DIFF | `d36f54ff314f` |
| `structured` | 135.0 | 50.0 | 2.70x | 0.121s | EXACT | `456a3a5db5b6` |
| `list` | 92.9 | 50.0 | 1.86x | 0.120s | EXACT | `f40bc3ed3bd2` |
