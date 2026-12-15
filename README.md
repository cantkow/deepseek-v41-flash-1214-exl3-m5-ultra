# DeepSeek-V4.1-Flash-1214 (EXL3 3.0 bpw & 2.5 bpw mcg + DSpark, 1M Context) on Apple M5 Ultra

![DeepSeek-V4.1-Flash-1214 EXL3 2.5bpw mcg on 256 GB Apple M5 Ultra](social-card.png)

- **`2.5 bpw mcg` (256 GB M5 Ultra, Wave 4 `dcb25b2d67`):** **[Live Telemetry Dossier (`20261215-004137-quick`)](https://recipes.c21r.com/target/dsv41-1214-exl3-2p5bpw-mcg-m5/20261215-004137-quick/)** | **[128K Prefill Gate (`20261215-004734-prefill`)](https://recipes.c21r.com/target/dsv41-1214-exl3-2p5bpw-mcg-m5/20261215-004734-prefill/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/)** | **[Hugging Face Model Card](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-2.5bpw-dense6bpw-mcg)**
- **`3.0 bpw mcg` (512 GB M5 Ultra Flagship):** **[Live Telemetry Dossier (`20261214-225417-quick`)](https://recipes.c21r.com/target/dsv41-1214-exl3-3bpw-mcg-m5-ultra/20261214-225417-quick/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/)** | **[Hugging Face Model Card](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-dense6bpw-mcg)**

Turnkey Apple Silicon recipes for serving full-Hessian **EXL3 `3.0 bpw mcg`** (512 GB Macs) and **`2.5 bpw mcg`** (256 GB Macs) [`DeepSeek-V4.1-Flash-1214`](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214) with a **1M (`1,048,576`) context window**, `--parallel 8` (**461.3 tok/s** aggregate), **`3,515 tok/s` sustained 128K cold prefill**, built-in **DSpark** speculative drafting (**2.73 ms/pass**), native vision, and NVMe-streamed `1214` Engram tables on Apple M5 Ultra via TensorFold Metal 4 NAX ([TensorFold PR #7717](https://github.com/ashhart/TensorFold/pull/7717), commit [`dcb25b2d67`](https://github.com/BobClawblaw/TensorFold/commit/dcb25b2d670de7875cb2c1987a883114d548c826)).

## Quickstart

1. Raise the macOS Metal wired memory limit on 256 GB Macs so weights (`167.3 GiB`) + shared `1M` CSA2 KV pool (`8.6 GiB`) + DSpark drafter (`8.1 GiB`) wire cleanly:

```bash
sudo sysctl iogpu.wired_limit_mb=235520
```

2. Clone this recipe, build TensorFold `dsv41-metal-serve` from pinned commit `dcb25b2d67`, download the quantized weights + pack the `1214` Engram tables, and launch on `0.0.0.0:8888`:

```bash
git clone https://github.com/BobClawblaw/deepseek-v41-flash-1214-exl3-m5-ultra.git
cd deepseek-v41-flash-1214-exl3-m5-ultra

# Build TensorFold (Metal 4 NAX branch, PR #7717)
git clone --branch dsv41-exl3-metal --single-branch https://github.com/BobClawblaw/TensorFold.git tensorfold
cd tensorfold && git checkout dcb25b2d670de7875cb2c1987a883114d548c826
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

## Performance Optimizations (`TensorFold PR #7717`, `53602de3 -> dcb25b2d67`)

- **Wave 4 (`514201f815` -> `dcb25b2d67`, merged with TensorFold `1.4.3`):**
  - **64-row Metal 4 NAX decode & verify (`max_rows = 64`)** + single-pass NAX `head_x3` (`naxProjChunkRows`): eliminates the `16 -> 17` row cliff (`37.1 ms -> 37.1 ms`), enables single-pass `c=8` verify, and fits up to 9 concurrent DSpark asks in one pass (`c=8` aggregate `319.2 -> 461.3 tok/s`, **+44.5%**; `c=4` `297.3 -> 361.3 tok/s`, **+21.5%**).
  - **Metal 4 NAX Block-FP8 DSpark (`fp8_nax.metal`) + 8-ask shared-`w2` Markov (`markov.metal`) + `gate_plan_dspark_256`:** cuts measured DSpark latency from `3.19 ms` to **`2.73 ms/pass` (-14.6%)**.
  - **0-ULP bit-exact Metal 4 NAX FP4 Indexer (`index_nax.metal`, `2.73x` faster `ix_score`) + prefill `attnInput` / `PostNorm` fusions:** sustains **`3,515.1 tok/s` cold prefill at 128K** (`37.30 s` for `131,096` tokens, zero drop-off vs `3,533.4 tok/s` at 32K).
  - **7-wave EXL3 MoE fusion (`tf_dsv41_route_select_exl3` + `tf_exl3_shared_swiglu_prerotate`):** removes 80 dispatches and 40 barriers per decode round across 40 layers.
  - **Uniform Split-K on compressed layers (`csa2_sgmm.zig`):** eliminates the `pos = 128` / `256` split-count boundary between single-row undrafted decode and `1..8`-row verify windows while cutting `1`-row verify from `18.1 ms` to **`17.0 ms`** (`verify 1/2/4/8/16/17/24/32 rows = 17.0/18.9/21.8/28.1/37.1/37.1/41.7/48.0 ms`, `draft = 2.73 ms`).
- **Wave 3 (`e916e206f2` -> `748fc72a6e`):**
  - Chunked 4K Metal 4 NAX routed MoE prefill (`p32`), Split-K `csa2_sgmm` for `9..32` rows, deferred `mixFin` overlap, fused `wq_b` / `ix_wq_b` `rotate_out + RoPE`, batched single-dispatch `wo_a` NAX, and shared KV pool calibration (`calib_lanes.zig`).

### Standardized Head-to-Head Throughput (`bench_dsv41.py`, 256 GB M5 Ultra)

| Workload | Baseline (`53602de3`) | Wave 3 (`748fc72a6e`) | Wave 4 (`dcb25b2d67`) | Gain vs Base | Notes |
|---|---:|---:|---:|---:|---|
| **`c=8` Code Aggregate** | `276.6 tok/s` | `319.2 tok/s` | **`461.3 tok/s`** | **+66.8%** | **`+44.5%` vs Wave 3**, `57.7 tok/s` / stream, max TTFT `384 ms` |
| **`c=4` Code Aggregate** | `272.9 tok/s` | `297.3 tok/s` | **`361.3 tok/s`** | **+32.4%** | **`+21.5%` vs Wave 3**, `90.3 tok/s` / stream, max TTFT `368 ms` |
| **Cold Prefill `51.5K`** | `2,704.1 tok/s` | `3,395.0 tok/s` | **`3,526.9 tok/s`** | **+30.4%** | TTFT `19.64s -> 14.61s`, post-prefill `153.7 tok/s` |
| **Cold Prefill `12.9K`** | `2,581.5 tok/s` | `3,199.6 tok/s` | **`3,270.6 tok/s`** | **+26.7%** | TTFT `5.16s -> 3.95s`, post-prefill `165.7 tok/s` |
| **`c=1` JSON / Code / Thinking / Prose** | `170.6 / 146.6 / 119.1 / 92.1` | `171.8 / 146.1 / 107.2 / 85.2` | **`175.2 / 146.7 / 115.9 / 85.8 tok/s`** | faster | TTFT `88-155 ms` |

Full JSON receipts: [`results/bench_baseline_53602de3.json`](results/bench_baseline_53602de3.json), [`results/bench_optimized_748fc72a6e.json`](results/bench_optimized_748fc72a6e.json), and [`results/bench_wave4_dcb25b2d67.json`](results/bench_wave4_dcb25b2d67.json).

## `2.5 bpw mcg` `recipe-harness` Qualification Gate (`20261215-004137-quick` + `20261215-004734-prefill`)

Live interactive results: **[Run `20261215-004137-quick` Dossier](https://recipes.c21r.com/target/dsv41-1214-exl3-2p5bpw-mcg-m5/20261215-004137-quick/)** | **[128K Prefill Gate](https://recipes.c21r.com/target/dsv41-1214-exl3-2p5bpw-mcg-m5/20261215-004734-prefill/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/)**

### 10-question logic gate (Thinking Off vs Thinking On)

- **Thinking Off** (`max_tokens=16,384`): **10/10 (100.0%)** | **64.6 tok/s** | 4,860 completion tokens | 75.2s total | 0 truncated
- **Thinking On** (`max_tokens=50,176`): **10/10 (100.0%)** | **55.6 tok/s** | 3,578 completion tokens | 10,118 reasoning chars | 64.3s total | 0 truncated | 0 `<think>` leaks

| # | Question | Dimension | Ground Truth | Thinking Off | Thinking On | Delta | Trace |
|---:|---|---|---:|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 44.2 tok/s, 16.36s, 723 tok) | **PASS** (`3`, 53.6 tok/s, 20.63s, 1,106 tok, 4,044c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/river-capacity/) |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 56.9 tok/s, 4.04s, 230 tok) | **PASS** (`C`, 49.2 tok/s, 3.48s, 171 tok, 468c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/syllogism/) |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 60.5 tok/s, 9.94s, 602 tok) | **PASS** (`Bob`, 46.7 tok/s, 7.28s, 340 tok, 895c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/knights-knaves/) |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 60.1 tok/s, 7.63s, 459 tok) | **PASS** (`Delta`, 51.5 tok/s, 5.54s, 285 tok, 788c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/scheduling-csp/) |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 77.3 tok/s, 2.83s, 219 tok) | **PASS** (`25`, 57.3 tok/s, 3.11s, 178 tok, 336c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/bayes-base-rate/) |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 68.9 tok/s, 4.32s, 298 tok) | **PASS** (`23`, 49.0 tok/s, 2.76s, 135 tok, 337c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/state-tracking/) |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 80.9 tok/s, 7.39s, 598 tok) | **PASS** (`68`, 75.9 tok/s, 4.24s, 322 tok, 552c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/code-trace/) |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 74.1 tok/s, 12.08s, 895 tok) | **PASS** (`21`, 55.6 tok/s, 8.72s, 485 tok, 1,489c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/adversarial-pigeonhole/) |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 82.9 tok/s, 7.41s, 614 tok) | **PASS** (`58`, 65.9 tok/s, 5.89s, 388 tok, 805c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/modular-crt/) |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 69.5 tok/s, 3.19s, 222 tok) | **PASS** (`100`, 63.2 tok/s, 2.66s, 168 tok, 404c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-2p5bpw-mcg-m5/dedup-invariant/) |

### Speculative Decoding, Vision, Ruler, 128K Prefill & Agentic Checks

- **1-Stream Ruler (fresh / after):** prose **98.1 / 100.0**, code **177.2 / 179.0**, structured **120.7 / 121.5**, list **135.7 / 138.0 tok/s**
- **Speculative Decoding (`DSpark + copies` vs `draft=false`):** **122.2 vs 57.3 tok/s (2.13x)** (`prose` 1.51x EXACT, `code` 2.43x EXACT @ **140.2 tok/s**, `list` 1.89x EXACT, `structured` 2.70x @ **152.4 tok/s** DIFF@588; `6.25 tok/rnd`, `84%` accept)
- **Built-in Vision:** **6/6 (100.0%)** (5.3s total)
- **GSM8K-50:** **50/50 (100.0%)** at **59.4 tok/s** (37s)
- **Stratified MMLU-57:** **49/57 (86.0%)** at **38.8 tok/s** (34s)
- **Cold Prefill Gate (`20261215-004734-prefill`, `2K` to `128K`):**
  - Thinking Off: `2K` **2,179.8** / `8K` **3,130.7** / `32K` **3,533.4** (`9.28s`) / **`128K` (`131,096` tok) `3,515.1 tok/s` (`37.30s`)**
  - Thinking On: `2K` **2,091.7** / `8K` **3,088.4** / `32K` **3,507.1** (`9.36s`) / **`128K` (`131,120` tok) `3,496.3 tok/s` (`37.50s`)**
- **Agentic Hermes (`12K -> 22K`):** **PASS** (4/4 modules, 0 repeats, turn 1 **2,879.6 tok/s**, 88.8% warm cache, 10.7s)
- **Serving & Stability:** `ttft-hello` PASS (cold `251 ms`, warm `4 ms`), `chain` PASS 4/4, `story` PASS (`75.2 / 78.7 tok/s`), `sampling` PASS 9/9, `tools` PASS 1/1 (`structured` not yet wired in `dsv41_metal`), `turns` PASS, `urls` PASS.

### 3D Voxel Diorama & Z-Fighting Benchmarks (`voxel` + `voxel-coral`)

| Scene | Mode | Themes | Dup Voxels | Coplanar Pairs | Max Z-Fight (px) | Orbit Delta | Tokens / Decode | Live Links |
|---|---|---:|---:|---:|---:|---:|---:|---|
| **Terraced Aqueduct & Botanical Glasshouse** | `direct` | **6/6** | 1 | 1 | **0 px** | 31.0 | `14,121` @ **117.1 tok/s** | [3D Scene](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/terraced-aqueduct-glasshouse.direct.scene.html) \| [Turntable](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/terraced-aqueduct-glasshouse.direct.turntable.png) |
| **Terraced Aqueduct & Botanical Glasshouse** | `thinking` | **6/6** | **0** | **0** | 48 px (3 patches) | 24.5 | `123,880` @ **77.4 tok/s** | [3D Scene](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/terraced-aqueduct-glasshouse.thinking.scene.html) \| [Turntable](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/terraced-aqueduct-glasshouse.thinking.turntable.png) |
| **The Sunken Coral Metro Station** | `direct` | **6/6** | 1,024 | 1,024 | **18 px** (<= 32 px) | 43.8 | `10,904` @ **115.3 tok/s** | [3D Scene](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/sunken-coral-metro.direct.scene.html) \| [Turntable](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/sunken-coral-metro.direct.turntable.png) |
| **The Sunken Coral Metro Station** | `thinking` | **6/6** | **0** | **0** | 32 px (3 patches) | 32.0 | `99,974` @ **82.1 tok/s** | [3D Scene](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/sunken-coral-metro.thinking.scene.html) \| [Turntable](https://recipes.c21r.com/voxel/dsv41-1214-exl3-2p5bpw-mcg-m5/sunken-coral-metro.thinking.turntable.png) |

## `3.0 bpw mcg` Flagship Tier (512 GB Apple M5 Ultra)

For **512 GB** Macs (`M3 Ultra` / `M5 Ultra`), [`BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-dense6bpw-mcg`](https://huggingface.co/BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-dense6bpw-mcg) (`207.0 GiB` on disk; `199.0 GiB` weights + `5.4 GiB` NAX + `27.1 GiB` full `8 x 1M` KV + `8.1 GiB` DSpark) delivers near-lossless fidelity (`+0.815%` overall Delta PPL, **`-0.091%` Code Delta PPL**, **`96.08%` Code Top-1**, `0.0462` FP64 KL):

```bash
# Download 3.0 bpw mcg checkpoint
hf download BobClawblaw/DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-dense6bpw-mcg \
  --local-dir "$HOME/models/DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-dense6bpw-mcg"

# Serve on 0.0.0.0:8888 (full 8 x 1M KV slots, 32 GiB prompt cache, DSpark + vision)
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

### `3.0 bpw mcg` `recipe-harness` Qualification (`20261214-225417-quick`, 512 GB M5 Ultra)

Live interactive results: **[Run `20261214-225417-quick` Dossier](https://recipes.c21r.com/target/dsv41-1214-exl3-3bpw-mcg-m5-ultra/20261214-225417-quick/)** | **[10-Question Logic Gate](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/)**

- **Thinking Off** (`max_tokens=16,384`): **10/10 (100.0%)** | **58.1 tok/s** | 5,577 completion tokens | 95.9s total | 0 truncated
- **Thinking On** (`max_tokens=50,176`): **10/10 (100.0%)** | **50.9 tok/s** | 4,177 completion tokens | 11,681 reasoning chars | 82.0s total | 0 truncated | 0 `<think>` leaks

| # | Question | Dimension | Ground Truth | Thinking Off | Thinking On | Delta | Trace |
|---:|---|---|---:|---|---|---|---|
| 1 | `river-capacity` | Premise faithfulness (anti-memorization) | `3` | **PASS** (`3`, 42.7 tok/s, 16.60s, 708 tok) | **PASS** (`3`, 62.5 tok/s, 29.62s, 1,852 tok, 6,322c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/river-capacity/) |
| 2 | `syllogism` | Formal quantifier and syllogistic logic | `C` | **PASS** (`C`, 48.4 tok/s, 6.26s, 303 tok) | **PASS** (`C`, 38.8 tok/s, 4.46s, 173 tok, 507c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/syllogism/) |
| 3 | `knights-knaves` | Self-referential truth-table deduction | `Bob` | **PASS** (`Bob`, 54.6 tok/s, 11.83s, 646 tok) | **PASS** (`Bob`, 39.7 tok/s, 8.74s, 347 tok, 822c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/knights-knaves/) |
| 4 | `scheduling-csp` | Constraint satisfaction and ordering | `Delta` | **PASS** (`Delta`, 49.0 tok/s, 8.59s, 421 tok) | **PASS** (`Delta`, 45.7 tok/s, 4.97s, 227 tok, 604c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/scheduling-csp/) |
| 5 | `bayes-base-rate` | Conditional probability (base-rate Bayes) | `25` | **PASS** (`25`, 57.4 tok/s, 5.06s, 290 tok) | **PASS** (`25`, 46.6 tok/s, 3.22s, 150 tok, 289c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/bayes-base-rate/) |
| 6 | `state-tracking` | Sequential state tracking and mutation | `23` | **PASS** (`23`, 55.3 tok/s, 6.13s, 339 tok) | **PASS** (`23`, 37.9 tok/s, 4.80s, 182 tok, 519c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/state-tracking/) |
| 7 | `code-trace` | Algorithmic control-flow simulation | `68` | **PASS** (`68`, 70.0 tok/s, 7.65s, 536 tok) | **PASS** (`68`, 62.4 tok/s, 5.55s, 346 tok, 496c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/code-trace/) |
| 8 | `adversarial-pigeonhole` | Adversarial worst-case combinatorics | `21` | **PASS** (`21`, 71.7 tok/s, 20.35s, 1,458 tok) | **PASS** (`21`, 40.6 tok/s, 9.37s, 380 tok, 1,184c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/adversarial-pigeonhole/) |
| 9 | `modular-crt` | Modular arithmetic (staggered schedules) | `58` | **PASS** (`58`, 73.8 tok/s, 8.47s, 625 tok) | **PASS** (`58`, 49.5 tok/s, 7.05s, 349 tok, 536c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/modular-crt/) |
| 10 | `dedup-invariant` | Non-linear ratio conservation invariant | `100` | **PASS** (`100`, 50.4 tok/s, 4.98s, 251 tok) | **PASS** (`100`, 40.5 tok/s, 4.23s, 171 tok, 402c think) | both pass | [Before/After](https://recipes.c21r.com/logic/dsv41-1214-exl3-3bpw-mcg-m5-ultra/dedup-invariant/) |

- **Additional `quick` checks (`53602de30`):** **GSM8K-50 `49/50 (98.0%)`**, **MMLU-57 `50/57 (87.7%)`**, **Vision `6/6 (100%)`**, **Agentic Hermes `PASS`** (`4/4` modules, `0` repeats, `88.8%` warm cache, `14.7s`), **ASM `4/4`** (`109.4 tok/s`), **Chain `4/4`** (`120.4 tok/s` story), **Story `PASS`** (`71.3` direct / `68.3 tok/s` thinking narrative prose), **Sampling `9/9`**, **Tools `1/1`**, **URLs `PASS`**, **Speculative `101.5 vs 49.9 tok/s (2.03x)`**.
- **`bench_dsv41.py` (`results/bench_3p0_mcg.json`):** `c=1` `83.65` tech essay / `128.2` code / `157.3` JSON / `125.7` code-thinking; `c=4` **`240.3 tok/s`**; `c=8` **`282.5 tok/s`**; Cold prefill `12.9K` **`2,498.9 tok/s`** / `51.5K` **`2,633.0 tok/s`** (`128.2 tok/s` post-prefill decode).

## Repository Contents

- [`recipe.toml`](recipe.toml) - Pinned HF model revision, TensorFold branch/commit, and serving defaults
- [`serve_target.sh`](serve_target.sh) / [`serve_target_3p0.sh`](serve_target_3p0.sh) - Ready-to-run `up` / `down` / `status` server launchers (`0.0.0.0:8888`)
- [`bench_dsv41.py`](bench_dsv41.py) - Standardized single-stream, concurrency (`c=4`/`c=8`), and long-prefill benchmark
- [`targets/dsv41-1214-exl3-2p5bpw-mcg-m5.toml`](targets/dsv41-1214-exl3-2p5bpw-mcg-m5.toml) / [`targets/dsv41-1214-exl3-3bpw-mcg-m5-ultra.toml`](targets/dsv41-1214-exl3-3bpw-mcg-m5-ultra.toml) - `recipe-harness` target definitions
- [`results/`](results/) & [`evidence/`](evidence/) - Raw JSON receipts and scrubbed qualification bundles (`quick-3p0-mcg/`)
- [`social-card.png`](social-card.png) - High-resolution benchmark summary card
