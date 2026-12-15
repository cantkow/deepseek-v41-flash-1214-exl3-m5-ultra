# Logic Assessment Findings: dsv41-1214-derisked-exl3-2p5bpw-mcg-m5-ultra

- Model: `DeepSeek-V4.1-Flash-1214-DERISKED-EXL3-2.5bpw-mcg`
- Recipe: [BobClawblaw/deepseek-v41-flash-1214-exl3-m5-ultra](https://github.com/BobClawblaw/deepseek-v41-flash-1214-exl3-m5-ultra)
- Recorded: `2026-12-15 15:56:34 UTC`
- **Thinking Off** (`max_tokens=16384`): **10/10** (100.0%) | 66.6 tok/s | 5506 completion tokens | 82.7 s sum | 0 cut
- **Thinking On** (`max_tokens=50176`): **10/10** (100.0%) | 52.3 tok/s | 3757 completion tokens | 10,477 reasoning chars | 71.9 s sum | 0 cut | 0 leaks

| # | ID | Category | Want | Thinking Off | Thinking On | Delta |
|---:|---|---|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 45.8 tok/s, 10.468s, 479 tok) | **PASS** (`3`, 52.9 tok/s, 21.008s, 1112 tok, 3963c think) | both pass |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 53.4 tok/s, 5.056s, 270 tok) | **PASS** (`C`, 41.4 tok/s, 4.303s, 178 tok, 498c think) | both pass |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 55.3 tok/s, 11.655s, 644 tok) | **PASS** (`Bob`, 42.8 tok/s, 7.468s, 320 tok, 952c think) | both pass |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 61.8 tok/s, 7.025s, 434 tok) | **PASS** (`Delta`, 47.6 tok/s, 5.672s, 270 tok, 749c think) | both pass |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 71.8 tok/s, 3.857s, 277 tok) | **PASS** (`25`, 57.3 tok/s, 2.757s, 158 tok, 236c think) | both pass |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 69.8 tok/s, 5.676s, 396 tok) | **PASS** (`23`, 45.2 tok/s, 4.133s, 187 tok, 580c think) | both pass |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 75.8 tok/s, 7.943s, 602 tok) | **PASS** (`68`, 70.4 tok/s, 5.196s, 366 tok, 530c think) | both pass |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 79.2 tok/s, 17.434s, 1381 tok) | **PASS** (`21`, 49.0 tok/s, 11.02s, 540 tok, 1650c think) | both pass |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 83.4 tok/s, 9.233s, 770 tok) | **PASS** (`58`, 61.6 tok/s, 7.404s, 456 tok, 917c think) | both pass |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 58.3 tok/s, 4.339s, 253 tok) | **PASS** (`100`, 58.4 tok/s, 2.912s, 170 tok, 402c think) | both pass |

- Full thinking-off transcript: `logic-off.transcript.md` (raw JSON: `logic-off.json`)
- Full thinking-on transcript (including full `reasoning_content`): `logic-thinking.transcript.md` (raw JSON: `logic-thinking.json`)
