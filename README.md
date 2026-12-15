# DeepSeek-V4.1-Flash-1214 (EXL3 4.0 / 3.5 / 3.0 / 2.5 / 2.0 bpw mcg + DERISKED 2.5 bpw + DSpark, 1M Context) on Apple M5 Ultra

![DeepSeek-V4.1-Flash-1214 EXL3 2.5bpw mcg on 256 GB Apple M5 Ultra](social-card.png)

- **`2.0 bpw mcg` (192 GB / 256 GB M5 Ultra, Exact 65,536-State SRAM Viterbi `a72350817e`):** **[Live Telemetry Dossier (`20261215-183701-quick`)](https://recipes.c21r.com/target/dsv41-1214-exl3-2bpw-mcg-m5/20261215-183701-quick/)** | **[128K Prefill Gate (`20261215-182748-prefill`)](https://recipes.c21r.com/target/dsv41-1214-exl3-2bpw-mcg-m5/20261215-182748-prefill/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-2bpw-mcg-m5/)** | **[Hugging Face Model Card](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-2.0bpw-dense6bpw-mcg)**
- **`DERISKED 2.5 bpw mcg` (512 GB M5 Ultra, Wave 5+ `ec9cca41e`):** **[Live Telemetry Dossier (`20261215-155544-quick`)](https://recipes.c21r.com/target/dsv41-1214-derisked-exl3-2p5bpw-mcg-m5-ultra/20261215-155544-quick/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-derisked-exl3-2p5bpw-mcg-m5-ultra/)** | **[Hugging Face Model Card](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-DERISKED-EXL3-2.5bpw-dense6bpw-mcg)**
- **`4.0 bpw mcg` (512 GB M5 Ultra Reference, Wave 5+ `156561bb4`):** **[Live Telemetry Dossier (`20261215-102129-quick`)](https://recipes.c21r.com/target/dsv41-1214-exl3-4bpw-mcg-m5-ultra/20261215-102129-quick/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-4bpw-mcg-m5-ultra/)** | **[Hugging Face Model Card](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-4.0bpw-dense6bpw-mcg)**
- **`3.5 bpw mcg` (512 GB M5 Ultra High-Precision):** **[Live Telemetry Dossier (`20261215-060945-quick`)](https://recipes.c21r.com/target/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/20261215-060945-quick/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/)** | **[Hugging Face Model Card](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-3.5bpw-dense6bpw-mcg)**
- **`3.0 bpw mcg` (256 GB M5 Ultra, Wave 5 `8cf1d914ad`):** **[Live Telemetry Dossier (`20261215-032352-quick`)](https://recipes.c21r.com/target/dsv41-1214-exl3-3bpw-mcg-m5/20261215-032352-quick/)** | **[128K Prefill Gate (`20261215-032227-prefill`)](https://recipes.c21r.com/target/dsv41-1214-exl3-3bpw-mcg-m5/20261215-032227-prefill/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5/)** | **[Hugging Face Model Card](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-dense6bpw-mcg)**
- **`2.5 bpw mcg` (256 GB M5 Ultra, Wave 5 `e76b7e0f99`):** **[Live Telemetry Dossier (`20261215-023439-quick`)](https://recipes.c21r.com/target/dsv41-1214-exl3-2p5bpw-mcg-m5/20261215-023439-quick/)** | **[128K Prefill Gate (`20261215-021639-prefill`)](https://recipes.c21r.com/target/dsv41-1214-exl3-2p5bpw-mcg-m5/20261215-021639-prefill/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/)** | **[Hugging Face Model Card](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-2.5bpw-dense6bpw-mcg)**
- **`3.0 bpw mcg` (512 GB M5 Ultra Flagship):** **[Live Telemetry Dossier (`20261214-225417-quick`)](https://recipes.c21r.com/target/dsv41-1214-exl3-3bpw-mcg-m5-ultra/20261214-225417-quick/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/)**

Turnkey Apple Silicon recipes for serving full-Hessian **EXL3 `3.0 bpw mcg`** (256 GB and 512 GB Macs) and **`2.5 bpw mcg`** (256 GB Macs with extra RAM headroom) [`DeepSeek-V4.1-Flash-1214`](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214) with a **1M (`1,048,576`) context window**, **`4,234 tok/s` sustained 128K cold prefill** (`30.96s`), `--parallel 8` (**454-461 tok/s** aggregate), **`209 tok/s`** single-stream JSON, built-in **DSpark** speculative drafting (`2.70 ms/pass`, **4/4 bit-exact** parity on `3.0 bpw`), native multi-image vision (up to 64 images/request), and NVMe-streamed `1214` Engram tables on Apple M5 Ultra via TensorFold Metal 4 NAX ([TensorFold PR #7717](https://github.com/ashhart/TensorFold/pull/7717), commit [`8cf1d914ad`](https://github.com/BobClawblaw/TensorFold/commit/8cf1d914ad42f8560ef261d3cef69e86ce924db8)).

## Quickstart

1. Raise the macOS Metal wired memory limit on 256 GB Macs so weights (`167.3 GiB`) + shared `1M` CSA2 KV pool (`8.6 GiB`) + DSpark drafter (`8.1 GiB`) wire cleanly:

```bash
sudo sysctl iogpu.wired_limit_mb=235520
```

2. Clone this recipe, build TensorFold `dsv41-metal-serve` from pinned commit `8cf1d914ad`, download the quantized weights + pack the `1214` Engram tables, and launch on `0.0.0.0:8888`:

```bash
git clone https://github.com/BobClawblaw/deepseek-v41-flash-1214-exl3-m5-ultra.git
cd deepseek-v41-flash-1214-exl3-m5-ultra

# Build TensorFold (Metal 4 NAX branch, PR #7717)
git clone --branch dsv41-exl3-metal --single-branch https://github.com/BobClawblaw/TensorFold.git tensorfold
cd tensorfold && git checkout 8cf1d914ad42f8560ef261d3cef69e86ce924db8
zig build dsv41-metal-serve -Doptimize=ReleaseFast -Dcpu=native
cd ..

# Download EXL3 checkpoint (pinned weights revision)
hf download BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-2.5bpw-dense6bpw-mcg \
  --revision aaf653da51be7499c9bb3cdce46eaf1b1719767e \
  --local-dir "$HOME/models/DeepSeek-V4.1-Flash-1214-EXL3-2.5bpw-dense6bpw-mcg"

# Serve on 0.0.0.0:8888 (shared 1M KV pool, --parallel 8, built-in DSpark + vision)
TF_BIN="$PWD/tensorfold/zig-out/bin/tensorfold-dsv41" \
MODEL="$HOME/models/DeepSeek-V4.1-Flash-1214-EXL3-2.5bpw-dense6bpw-mcg" \
ENGRAM_DIR="$HOME/models/dsv41-1214-engram-packed" \
./serve_target.sh up 8888
```

> **Note on `1214` Engram tables:** `DeepSeek-V4.1-Flash-1214` updated its external Engram shards (`model-00047/00048-of-00048.safetensors`) relative to `1017`. Pack the `1214` Engram shards with TensorFold's Engram packer and point `ENGRAM_DIR` (`TF_DSV41_ENGRAM_DIR` / `TF_DSV41_ASSETS`) to the packed directory. They stream directly from NVMe SSD at `0 GiB` wired RAM.

## Published Checkpoint & Quantization Spec

| Component | Upstream `1214` Native | `2.5 bpw mcg` EXL3 |
|---|---|---|
| **Routed MoE experts (`ffn.experts.*`, 384 / top-6)** | Native FP4 | **`2.5 bpw` EXL3** (`halves=5`, `mcg_5`) |
| **Dense projections (`attn.*`, `shared_experts.*`, `engram.wkv`)** | Native FP8 (`32x32` UE8M0) | **`6.0 bpw` EXL3** (`halves=12`, `mcg_12`) |
| **LM head (`lm_head`)** | Native BF16 / FP8 | **`8.0 bpw` EXL3** (`halves=16`, `mul1_16`, `42.98 dB` SNR) |
| **Embeddings, norms, routers, vision tower, `mtp.0..2` DSpark** | Native BF16 / FP8+FP4 | **Unmodified native** (DSpark `8.1 GiB` resident) |
| **External Engram tables (`L1`, `L14`)** | `model-00047/00048` (`~188 GiB`) | **Unmodified `1214` packed SSD tables** (`0 GiB` wired RAM) |
| **Wired Metal residency (`--parallel 8`, `1M` shared pool)** | `475.3 GiB` total | **`167.3 GiB` weights + `8.6 GiB` KV + `8.1 GiB` DSpark + `5.4 GiB` NAX** |
| **Hugging Face Repo** | [`deepseek-ai/DeepSeek-V4.1-Flash-1214`](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214) | [`BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-2.5bpw-dense6bpw-mcg`](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-2.5bpw-dense6bpw-mcg) |

### Full-Vocab FP64 Logit Eval (`2.5 bpw mcg`, `65,472` Tokens vs Native FP8+FP4)

| Split | Native Gold PPL | `2.5 bpw mcg` PPL | Delta PPL | FP64 KL | Rev KL | Top-1 | Top-5 |
|---|---:|---:|---:|---:|---:|---:|---:|
| **Overall** | `7.191` | `7.331` | **+1.953%** | **0.0683** | `0.0704` | **90.19%** | **99.43%** |
| **Code** | `2.222` | `2.244` | **+0.984%** | **0.0465** | `0.0492` | **95.19%** | **99.66%** |
| **Technical** | `12.522` | `12.739` | **+1.738%** | **0.0666** | `0.0673` | **88.60%** | **99.45%** |
| **C4** | `13.492` | `13.785` | **+2.175%** | **0.0753** | `0.0769` | **88.26%** | **99.22%** |
| **Wiki** | `7.123` | `7.331` | **+2.926%** | **0.0849** | `0.0883` | **88.69%** | **99.38%** |

## Performance Optimizations (`TensorFold PR #7717`, `53602de3 -> 8cf1d914ad`)

- **Wave 5 (`dcb25b2d67` -> `8cf1d914ad`, Prefill Overdrive + Metal 4 Raised Working-Set Residency):**
  - **Metal 4 Raised Working-Set Residency (`boot.zig`, `8cf1d914ad`):** honors raised `iogpu.wired_limit_mb` (`device.maxWorkingSet()`) for `dsv41 weights` residency sets while preserving the 2 GiB safety margin, allowing **`3.0 bpw mcg` (`199.0 GiB` weights + `8.6 GiB` shared `1M` KV + `5.4 GiB` NAX + `8.1 GiB` DSpark = `221.1 GiB` wired)** to run permanently wired at full speed on a **256 GB** Apple M5 Ultra (`loaded in 11.5s`, zero idle unwiring stalls).
  - **1-Pass Hadamard Dequant + Native Dynamic-K Metal 4 NAX Dense Prefill (`exl3_nax_prefill.metal`):** dequantizes dense EXL3 weights once per 4K chunk into BF16 `W_eff` in existing scratch and runs `matmul2d(64, 128, dynamic_K)` (`114-121 TFLOPs` effective), with fused RoPE (`wq_b` / `ix_wq_b`), batched `wo_a + act_quant`, and fused shared `SwiGLU + act_quant`. Cuts Layer 2 `q` `-30%`, `out` `-21%`, `ix_proj` `-45%`, and `shared` `-35%`.
  - **Fused `p32_rot` Routed MoE Prefill (`exl3_nax_moe_plan.metal`) + Vectorized `mcg_h2` Decode:** bumps bucket-chunked `slice_prep` to `b_step = 128`, fuses `rot_in_gu`, fuses `hadamard128 * sv + bias -> bfloat` directly inside `p32_rot` (`BN=128, SK=1`, eliminating `1.26 GB` of intermediate `dn_sums` DRAM traffic and separate rotate-out launches), and upgrades `mcg` decode to vectorized `half2`.
  - **Metal 4 NAX Router (`mv_mma.metal`, `8.2x` faster `route`: `1.65 -> 0.20 ms`), 2-Scan `tf_topk512_fast` (`2.2-2.6x` faster `ix_select`), Dynamic `ix_step`, `BM=16/BK=64` `hc_mix_sgmm` (`2.1x` faster `attn_in`/`ffn_in`), and 4-SG Parallel Online Softmax (`csa2_nax.metal`).**
  - **Measured Result:** lifts sustained **128K cold prefill to `4,234.4 tok/s` (`3.0 bpw`, `30.96s`) / `4,215.2 tok/s` (`2.5 bpw`, `31.10s`, +19.9% vs Wave 4)**, **`3.0 bpw` 57.0K prefill to `4,204.4 tok/s` (+59.7% vs prior `2,633 tok/s`)**, `3.0 bpw` `c=1` JSON to **`209.0 tok/s`**, `3.0 bpw` `c=4`/`c=8` to **`364.8 / 454.1 tok/s`**, and accelerates `2.5 bpw` `logic-off` (`64.6 -> 80.7 tok/s`), `GSM8K-50` (`59.4 -> 76.3 tok/s`), and `MMLU-57` (`38.8 -> 56.1 tok/s`).
- **Wave 4 (`514201f815` -> `dcb25b2d67`, merged with TensorFold `1.4.3`):**
  - **64-row Metal 4 NAX decode & verify (`max_rows = 64`)** + single-pass NAX `head_x3` (`naxProjChunkRows`): eliminates the `16 -> 17` row cliff (`37.1 ms -> 37.1 ms`), enables single-pass `c=8` verify, and fits up to 9 concurrent DSpark asks in one pass (`c=8` aggregate `319.2 -> 461.3 tok/s`, **+44.5%**; `c=4` `297.3 -> 361.3 tok/s`, **+21.5%**).
  - **Metal 4 NAX Block-FP8 DSpark (`fp8_nax.metal`) + 8-ask shared-`w2` Markov (`markov.metal`) + `gate_plan_dspark_256`:** cuts measured DSpark latency from `3.19 ms` to **`2.73-2.81 ms/pass`**.
  - **0-ULP bit-exact Metal 4 NAX FP4 Indexer (`index_nax.metal`, `2.73x` faster `ix_score`) + prefill `attnInput` / `PostNorm` fusions + 7-wave EXL3 MoE fusion + Uniform Split-K on compressed layers (`csa2_sgmm.zig`).**
- **Wave 3 (`e916e206f2` -> `748fc72a6e`):**
  - Chunked 4K Metal 4 NAX routed MoE prefill (`p32`), Split-K `csa2_sgmm` for `9..32` rows, deferred `mixFin` overlap, fused `wq_b` / `ix_wq_b` `rotate_out + RoPE`, batched single-dispatch `wo_a` NAX, and shared KV pool calibration (`calib_lanes.zig`).

### Standardized Head-to-Head Throughput (`bench_dsv41.py`, 256 GB M5 Ultra)

| Workload | Baseline (`53602de3`) | Wave 3 (`748fc72a6e`) | Wave 4 (`dcb25b2d67`) | Wave 5 (`e76b7e0f99`) | Gain vs Base | Notes |
|---|---:|---:|---:|---:|---:|---|
| **Cold Prefill `52.3K`** | `2,704.1 tok/s` | `3,395.0 tok/s` | `3,526.9 tok/s` | **`4,125.0 tok/s`** | **+52.5%** | **`+17.0%` vs Wave 4**, TTFT `19.64s -> 12.68s`, decode `164.3 tok/s` |
| **Cold Prefill `13.1K`** | `2,581.5 tok/s` | `3,199.6 tok/s` | `3,270.6 tok/s` | **`3,723.3 tok/s`** | **+44.2%** | **`+13.8%` vs Wave 4**, TTFT `5.16s -> 3.52s`, decode `192.6 tok/s` |
| **Cold Prefill `128K` (harness)** | `-` | `-` | `3,515.1 tok/s` | **`4,215.2 tok/s`** | **+19.9% vs W4** | `131,093` tokens in `31.10s` (zero drop-off vs `32K`) |
| **`c=1` JSON / Code / Think / Prose** | `170.6 / 146.6 / 119.1 / 92.1` | `171.8 / 146.1 / 107.2 / 85.2` | `175.2 / 146.7 / 115.9 / 85.8` | **`176.5 / 153.8 / 132.8 / 87.2 tok/s`** | faster | All 4 `c=1` workloads faster than Wave 4 |
| **`c=4` Code Aggregate** | `272.9 tok/s` | `297.3 tok/s` | **`361.3 tok/s`** | `349.1 tok/s` | **+27.9-32.4%** | `87.3-90.3 tok/s` / stream (`76-84` spec round variance) |
| **`c=8` Code Aggregate** | `276.6 tok/s` | `319.2 tok/s` | **`461.3 tok/s`** | `439.5 tok/s` | **+58.9-66.8%** | `54.9-57.7 tok/s` / stream (`76-84` spec round variance) |

Full JSON receipts: [`results/bench_baseline_53602de3.json`](results/bench_baseline_53602de3.json), [`results/bench_optimized_748fc72a6e.json`](results/bench_optimized_748fc72a6e.json), [`results/bench_wave4_dcb25b2d67.json`](results/bench_wave4_dcb25b2d67.json), and [`results/bench_wave5_e76b7e0f99.json`](results/bench_wave5_e76b7e0f99.json).

## `2.5 bpw mcg` `recipe-harness` Qualification Gate (`20261215-023439-quick` + `20261215-021639-prefill`)

Live interactive results: **[Run `20261215-023439-quick` Dossier](https://recipes.c21r.com/target/dsv41-1214-exl3-2p5bpw-mcg-m5/20261215-023439-quick/)** | **[128K Prefill Gate](https://recipes.c21r.com/target/dsv41-1214-exl3-2p5bpw-mcg-m5/20261215-021639-prefill/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/)**

### 10-question logic gate (Thinking Off vs Thinking On)

- **Thinking Off** (`max_tokens=16,384`): **10/10 (100.0%)** | **80.7 tok/s** | 5,557 completion tokens | 68.8s total | 0 truncated
- **Thinking On** (`max_tokens=50,176`): **10/10 (100.0%)** | **60.0 tok/s** | 3,069 completion tokens | 7,854 reasoning chars | 51.2s total | 0 truncated | 0 `<think>` leaks

| # | Question | Dimension | Ground Truth | Thinking Off | Thinking On | Delta | Trace |
|---:|---|---|---:|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 56.2 tok/s, 9.00s, 506 tok) | **PASS** (`3`, 47.2 tok/s, 12.23s, 578 tok, 2,124c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/river-capacity/) |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 68.6 tok/s, 3.09s, 212 tok) | **PASS** (`C`, 56.9 tok/s, 3.90s, 222 tok, 668c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/syllogism/) |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 74.3 tok/s, 9.16s, 681 tok) | **PASS** (`Bob`, 54.5 tok/s, 6.60s, 360 tok, 938c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/knights-knaves/) |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 63.3 tok/s, 5.51s, 349 tok) | **PASS** (`Delta`, 68.6 tok/s, 3.41s, 234 tok, 614c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/scheduling-csp/) |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 77.6 tok/s, 3.13s, 243 tok) | **PASS** (`25`, 61.3 tok/s, 2.37s, 145 tok, 272c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/bayes-base-rate/) |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 81.7 tok/s, 3.65s, 298 tok) | **PASS** (`23`, 63.3 tok/s, 2.16s, 137 tok, 346c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/state-tracking/) |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 90.0 tok/s, 6.91s, 622 tok) | **PASS** (`68`, 87.6 tok/s, 5.02s, 440 tok, 530c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/code-trace/) |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 99.9 tok/s, 17.83s, 1,781 tok) | **PASS** (`21`, 53.4 tok/s, 7.61s, 406 tok, 1,339c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/adversarial-pigeonhole/) |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 92.5 tok/s, 6.81s, 630 tok) | **PASS** (`58`, 69.3 tok/s, 5.49s, 380 tok, 639c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/modular-crt/) |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 63.1 tok/s, 3.73s, 235 tok) | **PASS** (`100`, 70.0 tok/s, 2.39s, 167 tok, 384c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/dedup-invariant/) |

### Speculative Decoding, Vision, Ruler, 128K Prefill & Agentic Checks

- **1-Stream Ruler (fresh / after):** prose **87.4 / 87.0**, code **172.0 / 168.2**, structured **137.2 / 137.0**, list **143.3 / 144.2 tok/s**
- **Speculative Decoding (`DSpark + copies` vs `draft=false`):** **120.2 vs 57.5 tok/s (2.09x)** (`prose` 1.54x EXACT, `code` 2.29x EXACT @ **131.4 tok/s**, `list` 1.79x EXACT, `structured` 2.75x @ **157.3 tok/s** DIFF@479; `6.25 tok/rnd`, `84%` accept)
- **Built-in Vision:** **6/6 (100.0%)** (5.4s total; `--vision-max-images 64` supported by default)
- **GSM8K-50:** **50/50 (100.0%)** at **76.3 tok/s** (29s)
- **Stratified MMLU-57:** **48/57 (84.2%)** at **56.1 tok/s** (25s)
- **Cold Prefill Gate (`20261215-021639-prefill`, `2K` to `128K`):**
  - Thinking Off: `2K` **1,933.6** / `8K` **3,302.1** / `32K` **4,163.8** (`7.88s`) / **`128K` (`131,093` tok) `4,215.2 tok/s` (`31.10s`, +19.9% vs Wave 4)**
  - Thinking On: `2K` **2,306.9** / `8K` **3,584.6** / `32K` **4,161.3** (`7.89s`) / **`128K` (`131,119` tok) `4,163.0 tok/s` (`31.50s`, +19.1% vs Wave 4)**
- **Agentic Hermes (`12K -> 22K`):** **PASS** (4/4 modules, 0 repeats, turn 1 **3,424.9 tok/s**, 88.8% warm cache, 9.6s)
- **Serving & Stability:** `ttft-hello` PASS (warm `4 ms`), `chain` PASS 4/4 (`121.3 tok/s` story), `story` PASS (`72.1 / 97.3 tok/s`), `sampling` PASS 9/9, `tools` PASS 1/1 (`structured` not yet wired in `dsv41_metal`), `turns` PASS, `urls` PASS.

### 3D Voxel Diorama & Z-Fighting Benchmarks (`voxel` + `voxel-coral`)

| Scene | Mode | Themes | Dup Voxels | Coplanar Pairs | Max Z-Fight (px) | Orbit Delta | Tokens / Decode | Live Links |
|---|---|---:|---:|---:|---:|---:|---:|---|
| **Terraced Aqueduct & Botanical Glasshouse** | `direct` | **6/6** | 1 | 1 | **0 px** | 31.0 | `14,121` @ **117.1 tok/s** | [3D Scene](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/terraced-aqueduct-glasshouse.direct.scene.html) \| [Turntable](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/terraced-aqueduct-glasshouse.direct.turntable.png) |
| **Terraced Aqueduct & Botanical Glasshouse** | `thinking` | **6/6** | **0** | **0** | 48 px (3 patches) | 24.5 | `123,880` @ **77.4 tok/s** | [3D Scene](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/terraced-aqueduct-glasshouse.thinking.scene.html) \| [Turntable](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/terraced-aqueduct-glasshouse.thinking.turntable.png) |
| **The Sunken Coral Metro Station** | `direct` | **6/6** | 1,024 | 1,024 | **18 px** (<= 32 px) | 43.8 | `10,904` @ **115.3 tok/s** | [3D Scene](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/sunken-coral-metro.direct.scene.html) \| [Turntable](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/sunken-coral-metro.direct.turntable.png) |
| **The Sunken Coral Metro Station** | `thinking` | **6/6** | **0** | **0** | 32 px (3 patches) | 32.0 | `99,974` @ **82.1 tok/s** | [3D Scene](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/sunken-coral-metro.thinking.scene.html) \| [Turntable](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/sunken-coral-metro.thinking.turntable.png) |

## `3.0 bpw mcg` Flagship Tier (256 GB & 512 GB Apple M5 Ultra)

[`BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-dense6bpw-mcg`](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-dense6bpw-mcg) (`207.0 GiB` on disk; `199.0 GiB` weights + `5.4 GiB` NAX + `8.1 GiB` DSpark) delivers near-lossless fidelity (`+0.815%` overall Delta PPL, **`-0.091%` Code Delta PPL**, **`96.08%` Code Top-1**, `0.0462` FP64 KL). With TensorFold `8cf1d914ad` (`device.maxWorkingSet()` residency) and `sudo sysctl iogpu.wired_limit_mb=235520`, it runs permanently wired on **256 GB Macs** (`221.1 GiB` wired using the shared `1M` KV pool `8.6 GiB` + `4 GiB` prompt cache) as well as **512 GB Macs** (full `8 x 1M` per-slot KV `27.1 GiB` + `32 GiB` prompt cache). `./serve_target_3p0.sh` auto-detects RAM and picks the right KV pool and cache budget:

```bash
# Download 3.0 bpw mcg checkpoint
hf download BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-dense6bpw-mcg \
  --local-dir "$HOME/models/DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-dense6bpw-mcg"

# Serve on 0.0.0.0:8888 (auto-selects shared 1M KV on 256 GB or 8 x 1M KV on 512 GB)
./serve_target_3p0.sh up 8888
```

### Full-Vocab FP64 Logit Eval (`3.0 bpw mcg`, `65,472` Tokens vs Native FP8+FP4)

| Split | Native Gold PPL | `3.0 bpw mcg` PPL | Delta PPL | FP64 KL | Rev KL | Top-1 | Top-5 |
|---|---:|---:|---:|---:|---:|---:|---:|
| **Overall** | `7.204` | `7.262` | **+0.815%** | **0.0462** | `0.0463` | **92.23%** | **99.63%** |
| **Code** | `2.228` | `2.226` | **-0.091%** | **0.0347** | `0.0353` | **96.08%** | **99.74%** |
| **Wiki** | `7.148` | `7.190` | **+0.584%** | **0.0526** | `0.0539` | **91.10%** | **99.62%** |
| **C4** | `13.507` | `13.662` | **+1.144%** | **0.0501** | `0.0502` | **90.90%** | **99.51%** |
| **Technical** | `12.515` | `12.719` | **+1.629%** | **0.0477** | `0.0457` | **90.85%** | **99.63%** |

### `3.0 bpw mcg` Wave 5 Qualification on 256 GB M5 Ultra (`20261215-032352-quick` + `20261215-032227-prefill`)

Live interactive results: **[Run `20261215-032352-quick` Dossier](https://recipes.c21r.com/target/dsv41-1214-exl3-3bpw-mcg-m5/20261215-032352-quick/)** | **[128K Prefill Gate (`20261215-032227-prefill`)](https://recipes.c21r.com/target/dsv41-1214-exl3-3bpw-mcg-m5/20261215-032227-prefill/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5/)**

- **Thinking Off** (`max_tokens=16,384`): **10/10 (100.0%)** | **64.2 tok/s** | 4,911 completion tokens | 76.5s total | 0 truncated
- **Thinking On** (`max_tokens=50,176`): **10/10 (100.0%)** | **58.6 tok/s** | 4,098 completion tokens | 11,235 reasoning chars | 69.9s total | 0 truncated | 0 `<think>` leaks

| # | Question | Dimension | Ground Truth | Thinking Off | Thinking On | Delta | Trace |
|---:|---|---|---:|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 46.5 tok/s, 15.99s, 743 tok) | **PASS** (`3`, 68.7 tok/s, 26.14s, 1,796 tok, 6,010c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5/river-capacity/) |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 56.2 tok/s, 5.71s, 321 tok) | **PASS** (`C`, 43.8 tok/s, 4.34s, 190 tok, 501c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5/syllogism/) |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 61.3 tok/s, 8.48s, 520 tok) | **PASS** (`Bob`, 43.3 tok/s, 7.49s, 324 tok, 851c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5/knights-knaves/) |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 62.2 tok/s, 7.21s, 449 tok) | **PASS** (`Delta`, 48.7 tok/s, 4.78s, 233 tok, 621c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5/scheduling-csp/) |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 65.4 tok/s, 4.07s, 266 tok) | **PASS** (`25`, 57.9 tok/s, 2.75s, 159 tok, 248c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5/bayes-base-rate/) |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 70.3 tok/s, 4.51s, 317 tok) | **PASS** (`23`, 50.8 tok/s, 3.91s, 199 tok, 551c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5/state-tracking/) |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 77.6 tok/s, 6.92s, 537 tok) | **PASS** (`68`, 70.0 tok/s, 5.25s, 367 tok, 513c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5/code-trace/) |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 68.4 tok/s, 12.71s, 870 tok) | **PASS** (`21`, 47.8 tok/s, 8.51s, 407 tok, 1,126c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5/adversarial-pigeonhole/) |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 83.0 tok/s, 7.92s, 657 tok) | **PASS** (`58`, 58.9 tok/s, 4.32s, 254 tok, 431c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5/modular-crt/) |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 76.5 tok/s, 3.02s, 231 tok) | **PASS** (`100`, 69.2 tok/s, 2.44s, 169 tok, 383c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5/dedup-invariant/) |

- **Wave 5 `quick` + `prefill` checks (`8cf1d914ad`, 256 GB M5 Ultra):** **GSM8K-50 `50/50 (100.0%)`** (`58.3 tok/s`), **MMLU-57 `50/57 (87.7%)`**, **Vision `6/6 (100%)`** (`5.3s`), **Speculative `119.0 vs 57.6 tok/s (2.07x, 4/4 BIT-EXACT parity)`**, **1-Stream Ruler** (`91.3 / 151.5 / 142.5 / 146.9 tok/s` fresh, `92.3 / 152.4 / 140.3 / 148.7` after), **Cold Prefill 128K** **`4,234.4 tok/s`** (`30.96s` off / **`4,223.8 tok/s`** thinking), **Agentic Hermes `PASS`** (`4/4` modules, turn 1 **`3,337.3 tok/s`**, `88.8%` warm cache, `10.2s`), **Chain `4/4`** (`125.0 tok/s` story), **Story `PASS`** (`72.2 / 78.9 tok/s`), **Sampling `9/9`**, **Tools `1/1`**, **Turns `PASS`**, **URLs `PASS`**.
- **Wave 5 `bench_dsv41.py` (`results/bench_3p0_mcg_256gb_wave5_8cf1d914ad.json`, 256 GB M5 Ultra):** `c=1` **`209.0 tok/s`** JSON / `132.1` code / `128.8` thinking / `87.5` prose; `c=4` **`364.8 tok/s`** (`91.2/stream`, **+51.8%** vs prior `53602de30` `240.3 tok/s`); `c=8` **`454.1 tok/s`** (`56.8/stream`, **+60.7%** vs prior `282.5 tok/s`); Cold prefill `14.3K` **`3,874.4 tok/s`** / `57.0K` **`4,204.4 tok/s`** (**+59.7%** vs prior `2,633.0 tok/s`).
- **512 GB Flagship Baseline (`20261214-225417-quick`, `53602de30`):** **[Dossier](https://recipes.c21r.com/target/dsv41-1214-exl3-3bpw-mcg-m5-ultra/20261214-225417-quick/)** | **[Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/)** (`10/10` off & on, GSM8K `49/50`, MMLU `50/57`, Vision `6/6`, ASM `4/4`, `results/bench_3p0_mcg.json`).

#### `3.0 bpw mcg` 3D Voxel Diorama & Z-Fighting Benchmarks (`20261215-060328-voxel` + `20261215-061704-voxel-coral`)

| Scene | Mode | Themes | Dup Voxels | Coplanar Pairs | Max Z-Fight (px) | Orbit Delta | Tokens / Decode | Live Links |
|---|---|---:|---:|---:|---:|---:|---:|---|
| **Terraced Aqueduct & Botanical Glasshouse** | `direct` | **6/6** | 26 | 78 | **8 px** (<= 32 px) | 28.3 | `16,415` @ **105.0 tok/s** | [3D Scene](https://recipes.c21r.com/voxel/dsv41-1214-exl3-3bpw-mcg-m5/terraced-aqueduct-glasshouse.direct.scene.html) \| [Turntable](https://recipes.c21r.com/voxel/dsv41-1214-exl3-3bpw-mcg-m5/terraced-aqueduct-glasshouse.direct.turntable.png) |
| **Terraced Aqueduct & Botanical Glasshouse** | `thinking` | **6/6** | 4 | 88 | 41 px (5 patches) | 25.3 | `42,392` @ **66.7 tok/s** | [3D Scene](https://recipes.c21r.com/voxel/dsv41-1214-exl3-3bpw-mcg-m5/terraced-aqueduct-glasshouse.thinking.scene.html) \| [Turntable](https://recipes.c21r.com/voxel/dsv41-1214-exl3-3bpw-mcg-m5/terraced-aqueduct-glasshouse.thinking.turntable.png) |
| **The Sunken Coral Metro Station** | `direct` | **6/6** | 4 | 16 | **0 px** | 48.1 | `13,167` @ **87.0 tok/s** | [3D Scene](https://recipes.c21r.com/voxel/dsv41-1214-exl3-3bpw-mcg-m5/sunken-coral-metro.direct.scene.html) \| [Turntable](https://recipes.c21r.com/voxel/dsv41-1214-exl3-3bpw-mcg-m5/sunken-coral-metro.direct.turntable.png) |
| **The Sunken Coral Metro Station** | `thinking` | **6/6** | 6 | 12 | 103 px (6 patches) | 46.8 | `38,570` @ **67.4 tok/s** | [3D Scene](https://recipes.c21r.com/voxel/dsv41-1214-exl3-3bpw-mcg-m5/sunken-coral-metro.thinking.scene.html) \| [Turntable](https://recipes.c21r.com/voxel/dsv41-1214-exl3-3bpw-mcg-m5/sunken-coral-metro.thinking.turntable.png) |

## `3.5 bpw mcg` High-Precision Tier (512 GB Apple M5 Ultra)

For **512 GB** Macs (`M3 Ultra` / `M5 Ultra`) wanting virtually native FP8+FP4 fidelity, [`BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-3.5bpw-dense6bpw-mcg`](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-3.5bpw-dense6bpw-mcg) (`239.0 GiB` on disk; `230.6 GiB` weights + `5.4 GiB` NAX + `27.1 GiB` full `8 x 1M` KV + `8.1 GiB` DSpark) hits **`+0.239%` overall Delta PPL**, **`-0.138%` Code Delta PPL**, **`+0.025%` Technical Delta PPL**, **`0.0348` FP64 KL**, and **`96.97%` Code Top-1**:

```bash
# Download 3.5 bpw mcg checkpoint
hf download BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-3.5bpw-dense6bpw-mcg \
  --local-dir "$HOME/models/DeepSeek-V4.1-Flash-1214-EXL3-3.5bpw-dense6bpw-mcg"

# Serve on 0.0.0.0:8888 (full 8 x 1M KV slots, 32 GiB prompt cache, DSpark + vision)
./serve_target_3p5.sh up 8888
```

### Full-Vocab FP64 Logit Eval (`3.5 bpw mcg`, `65,472` Tokens vs Native FP8+FP4)

| Split | Native Gold PPL | `3.5 bpw mcg` PPL | Delta PPL | FP64 KL | Rev KL | Top-1 | Top-5 |
|---|---:|---:|---:|---:|---:|---:|---:|
| **Overall** | `7.196` | `7.213` | **+0.239%** | **0.0348** | `0.0351` | **93.64%** | **99.70%** |
| **Code** | `2.230` | `2.227` | **-0.138%** | **0.0271** | `0.0271` | **96.97%** | **99.76%** |
| **Technical** | `12.538` | `12.542` | **+0.025%** | **0.0339** | `0.0358` | **92.55%** | **99.73%** |
| **Wiki** | `7.120` | `7.130` | **+0.144%** | **0.0390** | `0.0383` | **93.05%** | **99.71%** |
| **C4** | `13.469` | `13.594` | **+0.930%** | **0.0392** | `0.0393` | **92.00%** | **99.60%** |

### `3.5 bpw mcg` `recipe-harness` Qualification (`20261215-060945-quick`, 512 GB M5 Ultra)

Live interactive results: **[Run `20261215-060945-quick` Dossier](https://recipes.c21r.com/target/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/20261215-060945-quick/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/)**

- **Thinking Off** (`max_tokens=16,384`): **10/10 (100.0%)** | **53.0 tok/s** | 5,331 completion tokens | 100.7s total | 0 truncated
- **Thinking On** (`max_tokens=50,176`): **10/10 (100.0%)** | **41.5 tok/s** | 3,012 completion tokens | 7,852 reasoning chars | 72.7s total | 0 truncated | 0 `<think>` leaks

| # | Question | Dimension | Ground Truth | Thinking Off | Thinking On | Delta | Trace |
|---:|---|---|---:|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 39.1 tok/s, 19.20s, 751 tok) | **PASS** (`3`, 35.8 tok/s, 18.72s, 670 tok, 2,681c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/river-capacity/) |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 49.7 tok/s, 6.19s, 308 tok) | **PASS** (`C`, 35.7 tok/s, 4.71s, 168 tok, 489c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/syllogism/) |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 50.1 tok/s, 12.29s, 616 tok) | **PASS** (`Bob`, 40.5 tok/s, 9.15s, 371 tok, 786c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/knights-knaves/) |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 45.3 tok/s, 9.51s, 431 tok) | **PASS** (`Delta`, 42.1 tok/s, 4.66s, 196 tok, 542c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/scheduling-csp/) |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 52.4 tok/s, 5.21s, 273 tok) | **PASS** (`25`, 47.5 tok/s, 3.45s, 164 tok, 313c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/bayes-base-rate/) |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 58.5 tok/s, 5.80s, 339 tok) | **PASS** (`23`, 34.1 tok/s, 5.10s, 174 tok, 508c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/state-tracking/) |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 62.3 tok/s, 8.66s, 540 tok) | **PASS** (`68`, 61.7 tok/s, 6.71s, 414 tok, 527c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/code-trace/) |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 61.2 tok/s, 19.35s, 1,184 tok) | **PASS** (`21`, 38.8 tok/s, 9.67s, 375 tok, 1,103c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/adversarial-pigeonhole/) |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 65.8 tok/s, 9.59s, 631 tok) | **PASS** (`58`, 44.8 tok/s, 6.95s, 311 tok, 513c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/modular-crt/) |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 53.1 tok/s, 4.86s, 258 tok) | **PASS** (`100`, 47.8 tok/s, 3.54s, 169 tok, 390c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3p5bpw-mcg-m5-ultra/dedup-invariant/) |

- **Additional `quick` checks (`53602de30`):** **GSM8K-50 `50/50 (100.0%)`**, **MMLU-57 `48/57 (84.2%)`**, **Vision `6/6 (100%)`**, **Agentic Hermes `PASS`** (`4/4` modules, `0` repeats, `88.8%` warm cache, `14.3s`), **ASM `4/4`** (`110.5 tok/s`), **Chain `4/4`** (`104.8 tok/s` story), **Story `PASS`** (`65.3` direct / `70.0 tok/s` thinking narrative prose), **Sampling `9/9`**, **Tools `1/1`**, **TTFT-Hello `PASS`** (`53 ms` hello / `4 ms` warm), **URLs `PASS`**, **Speculative `99.0 vs 49.4 tok/s (2.00x)`**.
- **`bench_dsv41.py` (`results/bench_3p5_mcg.json`):** `c=1` `79.1` tech essay / `123.3` code / **`180.7`** JSON / `119.4` code-thinking | `c=4` **`241.8 tok/s`** | `c=8` **`272.7 tok/s`** | Cold prefill `12.9K` **`2,464.4 tok/s`** / `51.5K` **`2,598.9 tok/s`**.

## `4.0 bpw mcg` Reference-Grade Tier (512 GB Apple M5 Ultra, Wave 5+ `156561bb4`)

For **512 GB** Macs wanting effectively lossless FP8+FP4 fidelity (`+0.081%` overall ΔPPL, **`-0.052%` Code ΔPPL**, **`0.0288` FP64 KL**, **`97.24%` Code Top-1**) at Wave 5 speeds, [`BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-4.0bpw-dense6bpw-mcg`](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-4.0bpw-dense6bpw-mcg) (`270.0 GiB` on disk; `262.3 GiB` weights + `5.4 GiB` NAX + `27.3 GiB` full `8 × 1M` KV + `8.1 GiB` DSpark):

```bash
# Download 4.0 bpw mcg checkpoint
hf download BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-4.0bpw-dense6bpw-mcg \
  --local-dir "$HOME/models/DeepSeek-V4.1-Flash-1214-EXL3-4.0bpw-dense6bpw-mcg"

# Serve on 0.0.0.0:8888 (full 8 x 1M KV slots, 32 GiB prompt cache, DSpark + vision)
./serve_target_4p0.sh up 8888
```

### Full-Vocab FP64 Logit Eval (`4.0 bpw mcg`, `65,472` Tokens vs Native FP8+FP4)

| Split | Native Gold PPL | `4.0 bpw mcg` PPL | Delta PPL | FP64 KL | Rev KL | Top-1 | Top-5 |
|---|---:|---:|---:|---:|---:|---:|---:|
| **Overall** | `7.202` | `7.208` | **+0.081%** | **0.0288** | `0.0293` | **94.56%** | **99.72%** |
| **Code** | `2.225` | `2.224` | **-0.052%** | **0.0229** | `0.0225` | **97.24%** | **99.78%** |
| **C4** | `13.519` | `13.480` | **-0.287%** | **0.0313** | `0.0323` | **93.33%** | **99.69%** |
| **Technical** | `12.552` | `12.585` | **+0.262%** | **0.0285** | `0.0296` | **93.86%** | **99.71%** |
| **Wiki** | `7.123` | `7.152` | **+0.404%** | **0.0325** | `0.0329` | **93.80%** | **99.70%** |

### `4.0 bpw mcg` `recipe-harness` Qualification (`20261215-102129-quick`, 512 GB M5 Ultra, Wave 5+ `156561bb4`)

Live interactive results: **[Run `20261215-102129-quick` Dossier](https://recipes.c21r.com/target/dsv41-1214-exl3-4bpw-mcg-m5-ultra/20261215-102129-quick/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-4bpw-mcg-m5-ultra/)**

- **Thinking Off** (`max_tokens=16,384`): **10/10 (100.0%)** | **58.3 tok/s** | 5,404 completion tokens | 92.7s total | 0 truncated
- **Thinking On** (`max_tokens=50,176`): **10/10 (100.0%)** | **47.3 tok/s** | 2,920 completion tokens | 7,355 reasoning chars | 61.7s total | 0 truncated | 0 `<think>` leaks

| # | Question | Dimension | Ground Truth | Thinking Off | Thinking On | Delta | Trace |
|---:|---|---|---:|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 41.4 tok/s, 19.74s, 817 tok) | **PASS** (`3`, 34.1 tok/s, 14.46s, 493 tok, 1,964c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-4bpw-mcg-m5-ultra/river-capacity/) |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 51.5 tok/s, 6.06s, 312 tok) | **PASS** (`C`, 46.2 tok/s, 4.48s, 207 tok, 561c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-4bpw-mcg-m5-ultra/syllogism/) |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 54.1 tok/s, 11.55s, 625 tok) | **PASS** (`Bob`, 45.7 tok/s, 7.90s, 361 tok, 806c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-4bpw-mcg-m5-ultra/knights-knaves/) |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 57.2 tok/s, 6.19s, 354 tok) | **PASS** (`Delta`, 50.1 tok/s, 4.19s, 210 tok, 539c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-4bpw-mcg-m5-ultra/scheduling-csp/) |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 68.2 tok/s, 4.61s, 314 tok) | **PASS** (`25`, 54.3 tok/s, 3.19s, 173 tok, 294c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-4bpw-mcg-m5-ultra/bayes-base-rate/) |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 69.4 tok/s, 5.98s, 415 tok) | **PASS** (`23`, 46.3 tok/s, 3.82s, 177 tok, 507c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-4bpw-mcg-m5-ultra/state-tracking/) |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 70.7 tok/s, 7.60s, 537 tok) | **PASS** (`68`, 70.1 tok/s, 5.82s, 408 tok, 501c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-4bpw-mcg-m5-ultra/code-trace/) |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 67.2 tok/s, 17.56s, 1,180 tok) | **PASS** (`21`, 45.0 tok/s, 8.76s, 394 tok, 1,211c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-4bpw-mcg-m5-ultra/adversarial-pigeonhole/) |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 62.8 tok/s, 9.55s, 600 tok) | **PASS** (`58`, 52.8 tok/s, 6.16s, 325 tok, 587c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-4bpw-mcg-m5-ultra/modular-crt/) |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 65.3 tok/s, 3.83s, 250 tok) | **PASS** (`100`, 58.5 tok/s, 2.94s, 172 tok, 385c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-4bpw-mcg-m5-ultra/dedup-invariant/) |

- **Additional `quick` checks (`156561bb4`):** **GSM8K-50 `50/50 (100.0%)`** (`61.2 tok/s`, `38s`), **MMLU-57 `47/57 (82.5%)`**, **Vision `6/6 (100%)`** (**`123.4 tok/s`**, `1.3s`), **Agentic Hermes `PASS`** (`4/4` modules, turn 1 **`3,429 tok/s`**, `88.8%` warm cache, **`9.8s`**), **Chain `4/4`**, **Story `PASS`** (`72.5` direct / `67.6 tok/s` thinking narrative prose), **Sampling `9/9`**, **Tools `1/1`**, **TTFT-Hello `PASS`** (`4 ms` warm), **URLs `PASS`**, **Speculative `99.7 vs 51.3 tok/s (1.94x, 3/4 EXACT parity)`**.
- **`bench_dsv41.py` (`results/bench_4p0_mcg.json`):** `c=1` `79.7` tech essay / `120.8` code / **`171.1`** JSON · `c=4` **`287.6 tok/s`** · `c=8` **`409.9 tok/s`** · Cold prefill `4K/8K/16K/32K`: `3,097 / 3,643 / 4,014 / 4,197 tok/s` · `51.5K` **`4,132 tok/s`** (`12.47s`, `122.3 tok/s` post-prefill decode).

## `DERISKED 2.5 bpw mcg` Daily-Driver Tier (512 GB / 256 GB Apple M5 Ultra, Wave 5+ `ec9cca41e`)

Full-Hessian EXL3 (`2.5 bpw mcg` routed experts, `6.0 bpw` dense, `8.0 bpw` head) quantization of [`Blackfrost-Research/DeepSeek-V4.1-Flash-1214-DERISKED-FP8`](https://huggingface.co/Blackfrost-Research/DeepSeek-V4.1-Flash-1214-DERISKED-FP8), published at [`BobClawblaw/DeepSeek-V4.1-Flash-1214-DERISKED-EXL3-2.5bpw-dense6bpw-mcg`](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-DERISKED-EXL3-2.5bpw-dense6bpw-mcg) (`175.4 GiB` on disk; `167.3 GiB` weights + `5.4 GiB` NAX + `31.2 GiB` 8K-chunk/KV target buffers + `8.1 GiB` DSpark on 512 GB M5 Ultra; also fits on 256 GB Macs with shared 1M KV):

```bash
# Download DERISKED 2.5 bpw mcg checkpoint
hf download BobClawblaw/DeepSeek-V4.1-Flash-1214-DERISKED-EXL3-2.5bpw-dense6bpw-mcg \
  --local-dir "$HOME/models/DeepSeek-V4.1-Flash-1214-DERISKED-EXL3-2.5bpw-dense6bpw-mcg"

# Serve on 0.0.0.0:8888 (PNG/JPEG/WebP vision auto-detected, 32 GiB prompt cache, DSpark + 8K chunks)
./serve_target_derisked_2p5.sh up 8888
```

### Full-Vocab FP64 Logit Eval (`DERISKED 2.5 bpw mcg`, `65,472` Tokens vs Native `DERISKED-FP8`)

| Split | Native Gold PPL | `2.5 bpw mcg` PPL | Delta PPL | FP64 KL | Rev KL | Top-1 | Top-5 |
|---|---:|---:|---:|---:|---:|---:|---:|
| **Overall** | `7.186` | `7.335` | **+2.064%** | **0.0667** | `0.0693` | **90.02%** | **99.45%** |
| **Code** | `2.230` | `2.252` | **+0.983%** | **0.0453** | `0.0476` | **95.19%** | **99.66%** |
| **Technical** | `12.527` | `12.727` | **+1.601%** | **0.0660** | `0.0669` | **88.67%** | **99.50%** |
| **Wiki** | `7.101` | `7.294` | **+2.712%** | **0.0798** | `0.0854` | **88.65%** | **99.33%** |
| **C4** | `13.447` | `13.847` | **+2.972%** | **0.0756** | `0.0772` | **87.57%** | **99.31%** |

### Qualification (`recipe-harness --plan quick`, Run `20261215-155544-quick`, Wave 5+ `ec9cca41e`)

Live interactive results: **[Run `20261215-155544-quick` Dossier](https://recipes.c21r.com/target/dsv41-1214-derisked-exl3-2p5bpw-mcg-m5-ultra/20261215-155544-quick/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-derisked-exl3-2p5bpw-mcg-m5-ultra/)**

- **10-Question Logic Gate:** **10/10 PASS** Thinking Off (`66.6 tok/s`, `0` cut) · **10/10 PASS** Thinking On (`52.3 tok/s`, `0` cut, `0` leaks)
- **Additional `quick` checks:** **GSM8K-50 `50/50 (100.0%)`** (`58.1 tok/s`, `41s`), **MMLU-57 `48/57 (84.2%)`**, **Vision `6/6 (100%)`** (`34.0 tok/s`, PNG/JPEG/WebP), **Agentic Hermes `PASS`** (`4/4` modules, turn 1 **`3,467 tok/s`**, `88.8%` warm cache, **`9.4s`**), **Chain `4/4`**, **Story `PASS`** (`67.2` direct / `119.6 tok/s` thinking), **Sampling `9/9`**, **Tools `1/1`**, **Turns `PASS`**, **TTFT-Hello `PASS`** (`4 ms` warm), **URLs `PASS`**, **Speculative `114.6 vs 54.0 tok/s (2.12x, 4/4 EXACT parity)`**.
- **Prefill & `bench_dsv41.py` (`results/bench_derisked_2p5_mcg.json`, TensorFold `ec9cca41e`):** Cold prefill `4K/8K/16K/32K/128K`: **`2,997 / 3,732 / 4,161 / 4,387 / 4,372 tok/s`** (`128K` in `29.99s`) · `bench_dsv41.py` `c=1`: `84.8` tech essay / `147.4` code / **`200.4`** JSON · `c=4` **`358.0 tok/s`** · `c=8` **`449.8 tok/s`** · `56.2K` prefill **`4,468.2 tok/s`**.

## `2.0 bpw mcg` 192 GB / 256 GB Tier (Exact 65,536-State SRAM Viterbi, `a72350817e`)

![DeepSeek-V4.1-Flash-1214 EXL3 2.0bpw mcg on Apple M5 Ultra](social-card-2p0.png)

Designed to fit comfortably on **192 GB** Apple Silicon Macs (and leave ~98 GiB free on 256 GB Macs), the **`2.0 bpw mcg`** tier (`143.7 GiB` on disk; **`135.7 GiB` weights** + `5.4 GiB` NAX + `8.7 GiB` shared `1M` KV + `8.1 GiB` DSpark = **`157.9 GiB` total wired**) uses TensorFold's new 1024-thread in-place 32 KiB TG-SRAM exact 65,536-state `K=2` Viterbi solver (`156561bb45`, `+0.326 dB` SNR over beam search across all 46,080 routed expert matrices) paired with `mul1_4`/`mcg_4` Metal 4 NAX decode & chunked prefill kernels (`68e28fe444`) and a fresh `384 x 2048` (`786,432`-token) native DeepSeek-V4.1 calibration set covering native `<think>...</think>` reasoning, `<｜DSML｜ calls>` tool calling, structured JSON, multi-language code, STEM/math, bilingual EN/ZH Wikipedia, and FineWeb-Edu.

- **Hugging Face Model Repo:** [`BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-2.0bpw-dense6bpw-mcg`](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-2.0bpw-dense6bpw-mcg) (pinned weights revision `daf74f3da88c415dbce3e577bb76082f343515dd`)

```bash
# Download 2.0 bpw EXL3 checkpoint (pinned weights revision, 143.7 GiB)
hf download BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-2.0bpw-dense6bpw-mcg \
  --revision daf74f3da88c415dbce3e577bb76082f343515dd \
  --local-dir "$HOME/models/DeepSeek-V4.1-Flash-1214-EXL3-2.0bpw-dense6bpw-mcg"

# Serve on 0.0.0.0:8888 (auto-selects 192 GB / 256 GB shared 1M KV or 512 GB 8 x 1M KV)
./serve_target_2p0.sh up 8888
```

### Full-Vocab FP64 Logit Eval (`2.0 bpw mcg`, `65,472` Fresh Disjoint Native Tokens vs Native FP8+FP4)

| Split | Native Gold PPL | `2.0 bpw mcg` PPL | Delta PPL | FP64 KL | Rev KL | Top-1 | Top-5 |
|---|---:|---:|---:|---:|---:|---:|---:|
| **Overall** | `3.248` | `3.353` | **+3.232%** | **0.0952** | `0.1054` | **91.12%** | **99.20%** |
| **Thinking (`<think>`)** | `2.593` | `2.560` | **-1.288%** | **0.0560** | `0.0582` | **94.02%** | **99.57%** |
| **Code** | `1.709` | `1.769` | **+3.557%** | **0.0663** | `0.0742` | **95.44%** | **99.57%** |
| **Math** | `3.645` | `3.841` | **+5.385%** | **0.1171** | `0.1341` | **89.17%** | **98.95%** |
| **Wiki / Web** | `6.892` | `7.266` | **+5.424%** | **0.1415** | `0.1553` | **85.87%** | **98.73%** |

### `2.0 bpw mcg` `recipe-harness` Qualification (`20261215-183701-quick` + `20261215-182748-prefill`, `a72350817e`)

Live interactive results: **[Run `20261215-183701-quick` Dossier](https://recipes.c21r.com/target/dsv41-1214-exl3-2bpw-mcg-m5/20261215-183701-quick/)** | **[128K Prefill Gate (`20261215-182748-prefill`)](https://recipes.c21r.com/target/dsv41-1214-exl3-2bpw-mcg-m5/20261215-182748-prefill/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-2bpw-mcg-m5/)** | **[Hugging Face Model Card](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-2.0bpw-dense6bpw-mcg)**

- **Thinking Off** (`max_tokens=16,384`): **10/10 (100.0%)** | **75.8 tok/s** | 5,230 completion tokens | 69.0s total | 0 truncated
- **Thinking On** (`max_tokens=50,176`): **10/10 (100.0%)** | **61.7 tok/s** | 3,226 completion tokens | 8,340 reasoning chars | 52.3s total | 0 truncated | 0 `<think>` leaks

| # | Question | Dimension | Ground Truth | Thinking Off | Thinking On | Delta | Trace |
|---:|---|---|---:|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 58.2 tok/s, 15.13s, 880 tok) | **PASS** (`3`, 54.4 tok/s, 14.44s, 786 tok, 2,946c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2bpw-mcg-m5/river-capacity/) |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 64.8 tok/s, 4.66s, 302 tok) | **PASS** (`C`, 61.7 tok/s, 3.75s, 231 tok, 716c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2bpw-mcg-m5/syllogism/) |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 69.0 tok/s, 8.55s, 590 tok) | **PASS** (`Bob`, 58.7 tok/s, 5.30s, 311 tok, 848c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2bpw-mcg-m5/knights-knaves/) |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 76.2 tok/s, 4.49s, 342 tok) | **PASS** (`Delta`, 65.7 tok/s, 3.79s, 249 tok, 534c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2bpw-mcg-m5/scheduling-csp/) |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 82.1 tok/s, 3.42s, 281 tok) | **PASS** (`25`, 68.3 tok/s, 2.33s, 159 tok, 231c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2bpw-mcg-m5/bayes-base-rate/) |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 82.3 tok/s, 3.61s, 297 tok) | **PASS** (`23`, 56.2 tok/s, 2.92s, 164 tok, 453c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2bpw-mcg-m5/state-tracking/) |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 93.8 tok/s, 5.35s, 502 tok) | **PASS** (`68`, 90.0 tok/s, 4.38s, 394 tok, 546c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2bpw-mcg-m5/code-trace/) |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 88.2 tok/s, 13.76s, 1,214 tok) | **PASS** (`21`, 52.7 tok/s, 7.35s, 387 tok, 1,106c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2bpw-mcg-m5/adversarial-pigeonhole/) |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 83.4 tok/s, 6.94s, 579 tok) | **PASS** (`58`, 67.2 tok/s, 5.42s, 364 tok, 553c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2bpw-mcg-m5/modular-crt/) |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 78.2 tok/s, 3.11s, 243 tok) | **PASS** (`100`, 69.0 tok/s, 2.62s, 181 tok, 407c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2bpw-mcg-m5/dedup-invariant/) |

- **Additional `quick` + `prefill` checks (`a72350817e`, 256 GB M5 Ultra):** **GSM8K-50 `50/50 (100.0%)`** (`77.6 tok/s`, `28s`), **MMLU-57 `46/57 (80.7%)`** (`59.2 tok/s`, `24s`), **Vision `6/6 (100%)`** (**`142.7 tok/s`**, `1.1s`), **Speculative `128.8 vs 58.3 tok/s (2.21x, 4/4 BIT-EXACT parity)`** (up to `175.5 tok/s` / `3.01x` structured, `138.3 tok/s` / `2.37x` code), **Cold Prefill 128K** **`4,264.7 tok/s`** (`30.74s` off / **`4,239.1 tok/s`** thinking), **Agentic Hermes `PASS`** (`4/4` modules, turn 1 **`3,483.4 tok/s`**, `88.8%` warm cache, `9.4s`), **Chain `4/4`** (`135.8 tok/s` story), **Story `PASS`** (`78.2 / 78.5 tok/s`), **Tools `1/1`**, **TTFT-Hello `PASS`** (`4 ms` hello / `6 ms` warm), **Turns `PASS`**, **URLs `PASS`**.
- **`bench_dsv41.py` (`results/bench_2p0_mcg_a72350817e.json`):** `c=1` **`216.8 tok/s`** JSON / `159.3` code / `141.0` thinking / `94.3` prose; `c=4` **`353.0 tok/s`** (`88.2/stream`); `c=8` **`441.1 tok/s`** (`55.1/stream`); Cold prefill `13.9K` **`3,888.7 tok/s`** / `55.4K` **`4,240.6 tok/s`**.

## Repository Contents

- [`recipe.toml`](recipe.toml) - Pinned HF model revision, TensorFold branch/commit, and serving defaults
- [`serve_target.sh`](serve_target.sh) / [`serve_target_2p0.sh`](serve_target_2p0.sh) / [`serve_target_derisked_2p5.sh`](serve_target_derisked_2p5.sh) / [`serve_target_3p0.sh`](serve_target_3p0.sh) / [`serve_target_3p5.sh`](serve_target_3p5.sh) / [`serve_target_4p0.sh`](serve_target_4p0.sh) - Ready-to-run `up` / `down` / `status` server launchers (`0.0.0.0:8888`)
- [`bench_dsv41.py`](bench_dsv41.py) - Standardized single-stream, concurrency (`c=4`/`c=8`), and long-prefill benchmark
- [`targets/`](targets/) - `recipe-harness` target definitions (`2.0`, `2.5`, `DERISKED 2.5`, `3.0`, `3.5`, and `4.0 bpw mcg`)
- [`results/`](results/) & [`evidence/`](evidence/) - Raw JSON receipts and scrubbed qualification bundles (`quick-2p0-mcg/`, `quick-derisked-2p5-mcg/`, `quick-3p0-mcg/`, `quick-3p5-mcg/`, `quick-4p0-mcg/`)
- [`social-card.png`](social-card.png) / [`social-card-2p0.png`](social-card-2p0.png) - High-resolution benchmark summary cards
