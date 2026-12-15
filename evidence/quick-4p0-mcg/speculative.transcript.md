# Speculative Decoding Report: dsv41-1214-exl3-4bpw-mcg-m5-ultra (speculative)

- Model: `DeepSeek-V4.1-Flash-1214-EXL3-4.0bpw-mcg`
- Summary: drafted 99.7 vs plain 51.3 tok/s (1.94x); greedy parity 3/4 (diff: structured); engine 2.90 tok/rnd, 65% accept, 29.1 ms/rnd
- Engine rounds: **2.901 tok/round** | drafts/round 2.918 | accepted 64.8% | 29.10 ms/round

| Domain | Drafted (tok/s) | Undrafted (tok/s) | Speedup | Drafted TTFT | Parity | SHA |
|---|---:|---:|---:|---:|---|---|
| `prose` | 78.4 | 51.4 | 1.53x | 0.004s | EXACT | `12d479ace42d` |
| `code` | 109.9 | 51.4 | 2.14x | 0.004s | EXACT | `8bd2633fe0d2` |
| `structured` | 123.1 | 51.3 | 2.40x | 0.004s | DIFF | `23c3f0c5ac5a` |
| `list` | 87.4 | 51.3 | 1.70x | 0.004s | EXACT | `3b8683460bbb` |
