# Logic Assessment Findings: dsv41-1214-exl3-3p5bpw-mcg-m5-ultra

- Model: `DeepSeek-V4.1-Flash-1214-EXL3-3.5bpw-mcg`
- Recipe: [BobClawblaw/deepseek-v41-flash-1214-exl3-m5-ultra](https://github.com/BobClawblaw/deepseek-v41-flash-1214-exl3-m5-ultra)
- Recorded: `2026-12-15 06:10:37 UTC`
- **Thinking Off** (`max_tokens=16384`): **10/10** (100.0%) | 53.0 tok/s | 5331 completion tokens | 100.7 s sum | 0 cut
- **Thinking On** (`max_tokens=50176`): **10/10** (100.0%) | 41.5 tok/s | 3012 completion tokens | 7,852 reasoning chars | 72.7 s sum | 0 cut | 0 leaks

| # | ID | Category | Want | Thinking Off | Thinking On | Delta |
|---:|---|---|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 39.1 tok/s, 19.196s, 751 tok) | **PASS** (`3`, 35.8 tok/s, 18.716s, 670 tok, 2681c think) | both pass |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 49.7 tok/s, 6.194s, 308 tok) | **PASS** (`C`, 35.7 tok/s, 4.712s, 168 tok, 489c think) | both pass |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 50.1 tok/s, 12.292s, 616 tok) | **PASS** (`Bob`, 40.5 tok/s, 9.151s, 371 tok, 786c think) | both pass |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 45.3 tok/s, 9.509s, 431 tok) | **PASS** (`Delta`, 42.1 tok/s, 4.657s, 196 tok, 542c think) | both pass |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 52.4 tok/s, 5.214s, 273 tok) | **PASS** (`25`, 47.5 tok/s, 3.45s, 164 tok, 313c think) | both pass |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 58.5 tok/s, 5.799s, 339 tok) | **PASS** (`23`, 34.1 tok/s, 5.102s, 174 tok, 508c think) | both pass |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 62.3 tok/s, 8.663s, 540 tok) | **PASS** (`68`, 61.7 tok/s, 6.712s, 414 tok, 527c think) | both pass |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 61.2 tok/s, 19.346s, 1184 tok) | **PASS** (`21`, 38.8 tok/s, 9.672s, 375 tok, 1103c think) | both pass |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 65.8 tok/s, 9.59s, 631 tok) | **PASS** (`58`, 44.8 tok/s, 6.949s, 311 tok, 513c think) | both pass |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 53.1 tok/s, 4.859s, 258 tok) | **PASS** (`100`, 47.8 tok/s, 3.538s, 169 tok, 390c think) | both pass |

- Full thinking-off transcript: `logic-off.transcript.md` (raw JSON: `logic-off.json`)
- Full thinking-on transcript (including full `reasoning_content`): `logic-thinking.transcript.md` (raw JSON: `logic-thinking.json`)
