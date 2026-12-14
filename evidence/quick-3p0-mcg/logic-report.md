# Logic Assessment Findings: dsv41-1214-exl3-3bpw-mcg-m5-ultra

- Model: `DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-mcg`
- Recipe: [BobClawblaw/deepseek-v41-flash-1214-exl3-m5-ultra](https://github.com/BobClawblaw/deepseek-v41-flash-1214-exl3-m5-ultra)
- Recorded: `2026-12-14 22:55:21 UTC`
- **Thinking Off** (`max_tokens=16384`): **10/10** (100.0%) | 58.1 tok/s | 5577 completion tokens | 95.9 s sum | 0 cut
- **Thinking On** (`max_tokens=50176`): **10/10** (100.0%) | 50.9 tok/s | 4177 completion tokens | 11,681 reasoning chars | 82.0 s sum | 0 cut | 0 leaks

| # | ID | Category | Want | Thinking Off | Thinking On | Delta |
|---:|---|---|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 42.7 tok/s, 16.599s, 708 tok) | **PASS** (`3`, 62.5 tok/s, 29.62s, 1852 tok, 6322c think) | both pass |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 48.4 tok/s, 6.257s, 303 tok) | **PASS** (`C`, 38.8 tok/s, 4.464s, 173 tok, 507c think) | both pass |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 54.6 tok/s, 11.828s, 646 tok) | **PASS** (`Bob`, 39.7 tok/s, 8.74s, 347 tok, 822c think) | both pass |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 49.0 tok/s, 8.591s, 421 tok) | **PASS** (`Delta`, 45.7 tok/s, 4.972s, 227 tok, 604c think) | both pass |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 57.4 tok/s, 5.056s, 290 tok) | **PASS** (`25`, 46.6 tok/s, 3.217s, 150 tok, 289c think) | both pass |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 55.3 tok/s, 6.13s, 339 tok) | **PASS** (`23`, 37.9 tok/s, 4.804s, 182 tok, 519c think) | both pass |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 70.0 tok/s, 7.653s, 536 tok) | **PASS** (`68`, 62.4 tok/s, 5.548s, 346 tok, 496c think) | both pass |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 71.7 tok/s, 20.348s, 1458 tok) | **PASS** (`21`, 40.6 tok/s, 9.367s, 380 tok, 1184c think) | both pass |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 73.8 tok/s, 8.471s, 625 tok) | **PASS** (`58`, 49.5 tok/s, 7.055s, 349 tok, 536c think) | both pass |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 50.4 tok/s, 4.978s, 251 tok) | **PASS** (`100`, 40.5 tok/s, 4.226s, 171 tok, 402c think) | both pass |

- Full thinking-off transcript: `logic-off.transcript.md` (raw JSON: `logic-off.json`)
- Full thinking-on transcript (including full `reasoning_content`): `logic-thinking.transcript.md` (raw JSON: `logic-thinking.json`)
