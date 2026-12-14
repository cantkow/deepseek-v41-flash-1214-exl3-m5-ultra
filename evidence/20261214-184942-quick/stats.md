# DeepSeek-V4.1-Flash-1214 (EXL3 2.5bpw mcg + 6bpw dense + DSpark) on 1x Apple M5 Ultra (256 GB unified), macOS

Target `dsv41-1214-exl3-2p5bpw-mcg-m5`: DeepSeek-V4.1-Flash-1214 EXL3 2.5bpw mcg + 6bpw dense + 8bpw head + hybrid DSpark + vision (1M shared KV pool, Metal 4 NAX) on one 256 GB Apple M5 Ultra. Engine: TensorFold native, Metal 4 NAX (dsv41_metal EXL3 NAX + hybrid DSpark). Rendered from `stats/dsv41-1214-exl3-2p5bpw-mcg-m5.json` (1 runs); aggregate tok/s, total (a stream).

## 2026-12-14 18:49: run `20261214-184942-quick`

Plan quick, done; served as `DeepSeek-V4.1-Flash-1214-EXL3-2.5bpw-mcg`.

Serving: engine_commit `748fc72a6e`; binary_sha256 `73e22840f62742704db19be29629193daaf3efa903a75c30546745c8fb06b4ea`; served_model `{"object": "list", "data": [{"id": "DeepSeek-V4.1-Flash-1214-EXL3-2.5bpw-mcg", "object": "`; chip `Apple M5 Ultra; 274877906944; 235520`; suite_commit `b3b0ef38b8bc`

### ruler-fresh

| streams | prose total (a stream) | code total (a stream) | structured total (a stream) | list total (a stream) | first token |
|---:|---:|---:|---:|---:|---:|
| 1 | 93.3 (93.3) | 172.8 (172.8) | 117.5 (117.5) | 139.8 (139.8) | 0.00-0.01 s |

Engine rounds (ruler-fresh):

| streams | tokens a round | drafts a round | accepted | ms a round | requests |
|---:|---:|---:|---:|---:|---:|
| 1 | 3.979 | 3.958 | 75% | 30.41 | 1 |

### ruler-after

| streams | prose total (a stream) | code total (a stream) | structured total (a stream) | list total (a stream) | first token |
|---:|---:|---:|---:|---:|---:|
| 1 | 93.5 (93.5) | 172.6 (172.6) | 117.5 (117.5) | 140.0 (140.0) | 0.00-0.01 s |

Engine rounds (ruler-after):

| streams | tokens a round | drafts a round | accepted | ms a round | requests |
|---:|---:|---:|---:|---:|---:|
| 1 | 3.979 | 3.958 | 75% | 30.4 | 1 |

### suite

| check | passed |
|---|---:|
| mmlu | 49/57 |
| gsm8k | 50/50 |

### logic

| mode | score | tok/s | budget | avg tok | avg think chars | avg s | missed |
|---|---:|---:|---:|---:|---:|---:|---|
| thinking off | 10/10 (100.0%) | 67.9 | 16384 | 615.2 | 0.0 | 9.06 | - |
| thinking on | 10/10 (100.0%) | 59.1 | 50176 | 372.7 | 1026.2 | 6.31 | - |

### vision

| score | tok/s | avg tok | avg s | missed |
|---:|---:|---:|---:|---|
| 6/6 (100.0%) | 140.4 | 32.3 | 0.23 | - |

### speculative

| drafted tok/s | plain tok/s | speedup | greedy parity | engine rounds |
|---:|---:|---:|---|---|
| 120.2 | 54.7 | 2.20x | 3/4 | 3.15 tok/rnd (65%) |

### checks

| check | result |
|---|---|
| memory-idle | measured: mac: System-wide memory free percentage: 23%; total = 6144.00M  us |
| ttft-hello | pass: cold-direct: 263ms (cached=0/15) [OK]; hello-direct: 5ms (cached=6/6) [OK]; warm-direct: 4ms (cached=6/6) [OK]; hello-thinking: 6ms (content 224ms) [OK] |
| logic-off | pass: logic (thinking off): 10/10 right; 0 errors, 0 cut at 16384 tok |
| logic-thinking | pass: logic (thinking on): 10/10 right; 0 errors, 0 cut at 50176 tok, 10/10 reasoned (avg 1026 chars), 0 leaks |
| mmlu | measured: mmlu (thinking off): 49/57 (86.0%, 57 subj x 1); 0 errors, 0 cut, 51.9 tok/s (27s) |
| gsm8k | measured: gsm8k (thinking off): 50/50 (100.0%); 0 errors, 0 cut, 70.6 tok/s (32s) |
| prefill | pass: 4119 tokens 2685.1 tok/s (1.534 s), 8213 tokens 3007.3 tok/s (2.731 s), 16409 tokens 3300.9 tok/s (4.971 s), 32790 tokens 3389.1 tok/s (9.675 s) |
| agentic-hermes | pass: right; 6 replies, 4/4 trail modules read, 0 repeat reads, longest identical run 1, peak prompt 22048 tokens; turn1 12181 tok @ 2913.4 tok/s (4.181s), warm cache 88.8% (avg ttft 1.08s), 10.7 s |
| story | pass: direct: 75.0 tok/s, 441w, ttft=0.01s [OK]; thinking: 78.9 tok/s, 483w, rt=261, ttft=3.38s [OK] |
| asm | FAIL: 2/4 ASM checks right (123.4 tok/s); failed: apple-silicon-asm(direct): missing macOS Apple Silicon syscall (x16 + svc #0x80) or Mach-O libc call (bl _printf/_puts/_write); apple-silicon-asm(thinking): missing macOS Apple Silicon syscall (x16 + svc #0x80) or Mach-O libc call (bl _printf/_puts/_write) |
| chain | pass: 4/4 chained turns; hello: ttft=5ms, cached=32/32 [OK]; gay-frogs-story: 521w @ 119.7 tok/s, ttft=42ms [OK]; linux-x86-asm: ttft=48ms, cached=798/799 [OK]; baker-fisherman-breakup: ttft=49ms, cached=966/967 [OK] |
| tools | pass: 1/1 tool cases right; not tested (features.structured = false): required, named, named/thinking, named/stream |
| vision | pass: vision: 6/6 right; 0 errors, 0 cut, 140.4 tok/s |
| speculative | FAIL: drafted 120.2 vs plain 54.7 tok/s (2.20x); greedy parity 3/4 (diff: prose); engine 3.15 tok/rnd, 65% accept, 26.2 ms/rnd |
| sampling | pass: 9/9 seeded replies equal on repeat and undrafted; 0 errors |
| turns | measured: resumed == again: True; cold (padded) not compared: 4585 prompt tokens (cached 4585) against 4584; cached 4584 of 4584; ttft resumed 0.014s, cold 0.013s |
| urls | pass: public 200; loopback 400; http 400 |

