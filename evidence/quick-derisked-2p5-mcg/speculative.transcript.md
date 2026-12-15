# Speculative Decoding Report: dsv41-1214-derisked-exl3-2p5bpw-mcg-m5-ultra (speculative)

- Model: `DeepSeek-V4.1-Flash-1214-DERISKED-EXL3-2.5bpw-mcg`
- Summary: drafted 114.6 vs plain 54.0 tok/s (2.12x); greedy parity 4/4 exact; engine 3.05 tok/rnd, 62% accept, 26.6 ms/rnd
- Engine rounds: **3.048 tok/round** | drafts/round 3.304 | accepted 61.6% | 26.59 ms/round

| Domain | Drafted (tok/s) | Undrafted (tok/s) | Speedup | Drafted TTFT | Parity | SHA |
|---|---:|---:|---:|---:|---|---|
| `prose` | 84.2 | 54.0 | 1.56x | 0.091s | EXACT | `d824c0159e86` |
| `code` | 125.6 | 54.0 | 2.33x | 0.102s | EXACT | `40b12b3d931d` |
| `structured` | 147.1 | 54.0 | 2.72x | 0.114s | EXACT | `94394a09bb06` |
| `list` | 101.6 | 53.9 | 1.88x | 0.111s | EXACT | `ce0dd59c8e49` |
