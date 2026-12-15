# Logic Assessment Findings: dsv41-1214-exl3-2bpw-mcg-m5

- Model: `DeepSeek-V4.1-Flash-1214-EXL3-2.0bpw-mcg`
- Recipe: [BobClawblaw/deepseek-v41-flash-1214-exl3-m5-ultra](https://github.com/BobClawblaw/deepseek-v41-flash-1214-exl3-m5-ultra)
- Endpoint: `http://127.0.0.1:8888`
- Recorded: `2026-12-15 18:37:39 UTC`
- **Thinking Off** (`max_tokens=16384`): **10/10** (100.0%) | 75.8 tok/s | 5230 completion tokens | 69.0 s sum | 0 cut
- **Thinking On** (`max_tokens=50176`): **10/10** (100.0%) | 61.7 tok/s | 3226 completion tokens | 8,340 reasoning chars | 52.3 s sum | 0 cut | 0 leaks

| # | ID | Category | Want | Thinking Off | Thinking On | Delta |
|---:|---|---|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 58.2 tok/s, 15.133s, 880 tok) | **PASS** (`3`, 54.4 tok/s, 14.444s, 786 tok, 2946c think) | both pass |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 64.8 tok/s, 4.663s, 302 tok) | **PASS** (`C`, 61.7 tok/s, 3.745s, 231 tok, 716c think) | both pass |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 69.0 tok/s, 8.546s, 590 tok) | **PASS** (`Bob`, 58.7 tok/s, 5.3s, 311 tok, 848c think) | both pass |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 76.2 tok/s, 4.49s, 342 tok) | **PASS** (`Delta`, 65.7 tok/s, 3.788s, 249 tok, 534c think) | both pass |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 82.1 tok/s, 3.424s, 281 tok) | **PASS** (`25`, 68.3 tok/s, 2.328s, 159 tok, 231c think) | both pass |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 82.3 tok/s, 3.609s, 297 tok) | **PASS** (`23`, 56.2 tok/s, 2.92s, 164 tok, 453c think) | both pass |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 93.8 tok/s, 5.353s, 502 tok) | **PASS** (`68`, 90.0 tok/s, 4.378s, 394 tok, 546c think) | both pass |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 88.2 tok/s, 13.757s, 1214 tok) | **PASS** (`21`, 52.7 tok/s, 7.349s, 387 tok, 1106c think) | both pass |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 83.4 tok/s, 6.941s, 579 tok) | **PASS** (`58`, 67.2 tok/s, 5.42s, 364 tok, 553c think) | both pass |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 78.2 tok/s, 3.109s, 243 tok) | **PASS** (`100`, 69.0 tok/s, 2.622s, 181 tok, 407c think) | both pass |

- Full thinking-off transcript: `logic-off.transcript.md` (raw JSON: `logic-off.json`)
- Full thinking-on transcript (including full `reasoning_content`): `logic-thinking.transcript.md` (raw JSON: `logic-thinking.json`)
