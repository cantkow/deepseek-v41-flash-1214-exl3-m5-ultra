# Speculative Decoding Report: dsv41-1214-exl3-3p5bpw-mcg-m5-ultra (speculative)

- Model: `DeepSeek-V4.1-Flash-1214-EXL3-3.5bpw-mcg`
- Summary: drafted 99.0 vs plain 49.4 tok/s (2.00x); greedy parity 0/4 (diff: prose, code, structured, list); engine 2.92 tok/rnd, 61% accept, 29.5 ms/rnd
- Engine rounds: **2.917 tok/round** | drafts/round 3.1 | accepted 61.5% | 29.47 ms/round

| Domain | Drafted (tok/s) | Undrafted (tok/s) | Speedup | Drafted TTFT | Parity | SHA |
|---|---:|---:|---:|---:|---|---|
| `prose` | 71.1 | 49.2 | 1.45x | 0.086s | DIFF | `6b0fedf9dc57` |
| `code` | 108.6 | 49.6 | 2.19x | 0.095s | DIFF | `5efb43bf0164` |
| `structured` | 124.2 | 49.3 | 2.52x | 0.124s | DIFF | `0fc2a9e2dbee` |
| `list` | 91.9 | 49.4 | 1.86x | 0.119s | DIFF | `009a3486f917` |
