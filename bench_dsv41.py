#!/usr/bin/env python3
"""Standardized M5 Ultra TensorFold benchmark for DeepSeek-V4.1-Flash-1017 (FP8 baseline vs EXL3 3.0/3.5 bpw)."""
from __future__ import annotations

import argparse
import concurrent.futures
import json
import time
import urllib.request
from pathlib import Path
from typing import Any


def post_chat(url: str, payload: dict[str, Any], timeout: int = 300) -> dict[str, Any]:
    data = json.dumps(payload).encode()
    req = urllib.request.Request(
        f"{url.rstrip('/')}/v1/chat/completions",
        data=data,
        headers={"Content-Type": "application/json"},
    )
    t0 = time.monotonic()
    ttft = None
    chunks = 0
    content_parts: list[str] = []
    reason_parts: list[str] = []
    usage: dict[str, Any] = {}
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        if payload.get("stream"):
            for raw in resp:
                line = raw.decode("utf-8", errors="replace").strip()
                if not line.startswith("data:"):
                    continue
                body = line[5:].strip()
                if body == "[DONE]":
                    break
                obj = json.loads(body)
                if "usage" in obj and obj["usage"]:
                    usage = obj["usage"]
                choices = obj.get("choices") or []
                if choices:
                    delta = choices[0].get("delta") or {}
                    c = delta.get("content") or ""
                    r = delta.get("reasoning_content") or ""
                    if (c or r) and ttft is None:
                        ttft = time.monotonic() - t0
                    if c:
                        content_parts.append(c)
                    if r:
                        reason_parts.append(r)
                    chunks += 1
        else:
            obj = json.loads(resp.read().decode("utf-8"))
            ttft = time.monotonic() - t0
            usage = obj.get("usage") or {}
            msg = (obj.get("choices") or [{}])[0].get("message") or {}
            content_parts.append(msg.get("content") or "")
            reason_parts.append(msg.get("reasoning_content") or "")
    wall = time.monotonic() - t0
    comp_toks = int(usage.get("completion_tokens") or chunks)
    prompt_toks = int(usage.get("prompt_tokens") or 0)
    gen_s = max(wall - (ttft or 0.0), 1e-6)
    return {
        "prompt_tokens": prompt_toks,
        "completion_tokens": comp_toks,
        "ttft_s": round(ttft or wall, 4),
        "wall_s": round(wall, 4),
        "decode_tok_s": round((max(comp_toks - 1, 1)) / gen_s, 2),
        "e2e_tok_s": round(comp_toks / max(wall, 1e-6), 2),
        "prefill_tok_s": round(prompt_toks / max(ttft or wall, 1e-6), 1) if prompt_toks else 0.0,
        "content_preview": "".join(content_parts)[:160],
        "reasoning_len": len("".join(reason_parts)),
    }


def make_long_prompt(target_tokens: int, salt: str) -> str:
    para = (
        f"Technical log section {salt}: The distributed storage engine replicates write-ahead segments "
        "across NVMe namespaces using deterministic checksums, ring buffers, and lock-free epoch reclamation. "
        "Each shard tracks sequence watermarks, bloom filter offsets, and compaction thresholds.\n"
    )
    # ~42 tokens per paragraph
    reps = max(1, target_tokens // 42)
    return (
        f"Read the following technical specification carefully (ID {salt}). "
        "At the very end, summarize the three core mechanisms in two concise sentences.\n\n"
        + (para * reps)
        + "\nNow provide the two-sentence summary."
    )


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--url", default="http://127.0.0.1:8895")
    ap.add_argument("--model", default="DeepSeek-V4.1-Flash-Abyss1")
    ap.add_argument("--label", required=True)
    ap.add_argument("--out", required=True, type=Path)
    args = ap.parse_args()

    out: dict[str, Any] = {"label": args.label, "model": args.model, "single": {}, "concurrent": {}, "prefill": {}}

    # Warmup
    print(f"[{args.label}] Warmup...", flush=True)
    _ = post_chat(
        args.url,
        {
            "model": args.model,
            "messages": [{"role": "user", "content": "Reply with OK."}],
            "max_tokens": 16,
            "temperature": 0.0,
            "stream": True,
            "stream_options": {"include_usage": True},
            "chat_template_kwargs": {"enable_thinking": False},
        },
    )

    workloads = [
        (
            "prose_off",
            "Write a clear 450-word technical essay explaining how Apple Silicon unified memory bandwidth governs Mixture-of-Experts LLM decode latency.",
            512,
            0.0,
            False,
        ),
        (
            "code_off",
            "Write a complete, well-commented Python 3 implementation of a thread-safe LRU cache with TTL expiration, O(1) get/put using a doubly linked list, and 6 unit tests.",
            512,
            0.0,
            False,
        ),
        (
            "json_off",
            "Output ONLY a valid JSON object containing an array named 'services' of 12 detailed microservice definitions (each with id, name, port, cpu_limit, mem_mib, endpoints array, and health_check object).",
            512,
            0.0,
            False,
        ),
        (
            "code_on_sampled",
            "Write a concise Zig 0.17 function implementing a lock-free ring buffer with power-of-two capacity and explain memory ordering.",
            512,
            1.0,
            True,
        ),
    ]

    for name, prompt, max_tok, temp, think in workloads:
        payload: dict[str, Any] = {
            "model": args.model,
            "messages": [{"role": "user", "content": prompt}],
            "max_tokens": max_tok,
            "temperature": temp,
            "top_p": 1.0,
            "stream": True,
            "stream_options": {"include_usage": True},
            "chat_template_kwargs": {"enable_thinking": think},
        }
        r = post_chat(args.url, payload)
        out["single"][name] = r
        print(
            f"  [c=1 {name}] decode={r['decode_tok_s']} tok/s | ttft={r['ttft_s']*1000:.0f}ms | toks={r['completion_tokens']}",
            flush=True,
        )

    # Concurrent code decode (c=4, c=8)
    for conc in (4, 8):
        prompts = [
            f"Write a self-contained Python module #{i} implementing a priority job scheduler with retry backoff, dead-letter queue, and metrics counters. No prose."
            for i in range(conc)
        ]
        t0 = time.monotonic()
        with concurrent.futures.ThreadPoolExecutor(max_workers=conc) as ex:
            futs = [
                ex.submit(
                    post_chat,
                    args.url,
                    {
                        "model": args.model,
                        "messages": [{"role": "user", "content": pr}],
                        "max_tokens": 384,
                        "temperature": 0.0,
                        "stream": True,
                        "stream_options": {"include_usage": True},
                        "chat_template_kwargs": {"enable_thinking": False},
                    },
                )
                for pr in prompts
            ]
            res = [f.result() for f in futs]
        wall = time.monotonic() - t0
        tot_toks = sum(r["completion_tokens"] for r in res)
        agg = round(tot_toks / max(wall, 1e-6), 2)
        out["concurrent"][f"c{conc}_code_off"] = {
            "streams": conc,
            "total_tokens": tot_toks,
            "wall_s": round(wall, 3),
            "agg_tok_s": agg,
            "per_stream_tok_s": round(agg / conc, 2),
            "max_ttft_s": max(r["ttft_s"] for r in res),
        }
        print(
            f"  [c={conc} code_off] agg={agg} tok/s ({agg/conc:.1f}/stream) | max_ttft={max(r['ttft_s'] for r in res)*1000:.0f}ms",
            flush=True,
        )

    # Cold prefill (8K, 32K)
    for depth in (8192, 32768):
        pr = make_long_prompt(depth, salt=f"{args.label}-{depth}-{int(time.time())}")
        r = post_chat(
            args.url,
            {
                "model": args.model,
                "messages": [{"role": "user", "content": pr}],
                "max_tokens": 64,
                "temperature": 0.0,
                "stream": True,
                "stream_options": {"include_usage": True},
                "chat_template_kwargs": {"enable_thinking": False},
            },
        )
        out["prefill"][f"cold_{depth}"] = r
        print(
            f"  [prefill {depth}] prompt_toks={r['prompt_tokens']} | ttft={r['ttft_s']:.2f}s | prefill={r['prefill_tok_s']} tok/s | decode={r['decode_tok_s']} tok/s",
            flush=True,
        )

    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(out, indent=2) + "\n")
    print(f"Saved benchmark receipt -> {args.out}", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
