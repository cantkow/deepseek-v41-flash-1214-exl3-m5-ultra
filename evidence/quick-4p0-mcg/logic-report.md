# Logic Assessment Findings: dsv41-1214-exl3-4bpw-mcg-m5-ultra

- Model: `DeepSeek-V4.1-Flash-1214-EXL3-4.0bpw-mcg`
- Recipe: [BobClawblaw/deepseek-v41-flash-1214-exl3-m5-ultra](https://github.com/BobClawblaw/deepseek-v41-flash-1214-exl3-m5-ultra)
- Recorded: `2026-12-15 10:22:16 UTC`
- **Thinking Off** (`max_tokens=16384`): **10/10** (100.0%) | 58.3 tok/s | 5404 completion tokens | 92.7 s sum | 0 cut
- **Thinking On** (`max_tokens=50176`): **10/10** (100.0%) | 47.3 tok/s | 2920 completion tokens | 7,355 reasoning chars | 61.7 s sum | 0 cut | 0 leaks

| # | ID | Category | Want | Thinking Off | Thinking On | Delta |
|---:|---|---|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 41.4 tok/s, 19.74s, 817 tok) | **PASS** (`3`, 34.1 tok/s, 14.46s, 493 tok, 1964c think) | both pass |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 51.5 tok/s, 6.059s, 312 tok) | **PASS** (`C`, 46.2 tok/s, 4.477s, 207 tok, 561c think) | both pass |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 54.1 tok/s, 11.549s, 625 tok) | **PASS** (`Bob`, 45.7 tok/s, 7.904s, 361 tok, 806c think) | both pass |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 57.2 tok/s, 6.188s, 354 tok) | **PASS** (`Delta`, 50.1 tok/s, 4.192s, 210 tok, 539c think) | both pass |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 68.2 tok/s, 4.605s, 314 tok) | **PASS** (`25`, 54.3 tok/s, 3.185s, 173 tok, 294c think) | both pass |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 69.4 tok/s, 5.977s, 415 tok) | **PASS** (`23`, 46.3 tok/s, 3.819s, 177 tok, 507c think) | both pass |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 70.7 tok/s, 7.6s, 537 tok) | **PASS** (`68`, 70.1 tok/s, 5.823s, 408 tok, 501c think) | both pass |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 67.2 tok/s, 17.556s, 1180 tok) | **PASS** (`21`, 45.0 tok/s, 8.758s, 394 tok, 1211c think) | both pass |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 62.8 tok/s, 9.553s, 600 tok) | **PASS** (`58`, 52.8 tok/s, 6.161s, 325 tok, 587c think) | both pass |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 65.3 tok/s, 3.826s, 250 tok) | **PASS** (`100`, 58.5 tok/s, 2.939s, 172 tok, 385c think) | both pass |

- Full thinking-off transcript: `logic-off.transcript.md` (raw JSON: `logic-off.json`)
- Full thinking-on transcript (including full `reasoning_content`): `logic-thinking.transcript.md` (raw JSON: `logic-thinking.json`)
