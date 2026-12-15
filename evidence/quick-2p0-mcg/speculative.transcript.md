# Speculative Decoding Report: dsv41-1214-exl3-2bpw-mcg-m5 (speculative)

- Model: `DeepSeek-V4.1-Flash-1214-EXL3-2.0bpw-mcg`
- Summary: drafted 128.8 vs plain 58.3 tok/s (2.21x); greedy parity 4/4 exact; engine 3.08 tok/rnd, 65% accept, 23.9 ms/rnd
- Engine rounds: **3.084 tok/round** | drafts/round 3.184 | accepted 65.1% | 23.95 ms/round

| Domain | Drafted (tok/s) | Undrafted (tok/s) | Speedup | Drafted TTFT | Parity | SHA |
|---|---:|---:|---:|---:|---|---|
| `prose` | 92.0 | 58.3 | 1.58x | 0.005s | EXACT | `152b9908054c` |
| `code` | 138.3 | 58.4 | 2.37x | 0.004s | EXACT | `fa4657cfa62f` |
| `structured` | 175.5 | 58.3 | 3.01x | 0.005s | EXACT | `120532f6ad74` |
| `list` | 109.5 | 58.3 | 1.88x | 0.004s | EXACT | `d6e7d37c93bc` |
