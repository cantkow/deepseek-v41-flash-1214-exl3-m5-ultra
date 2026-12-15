#!/bin/zsh
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
STATE_DIR="${STATE_DIR:-$HOME/.cache/dsv41-1214-exl3-m5}"
MEM_BYTES="$(sysctl -n hw.memsize 2>/dev/null || echo 549755813888)"

export MODEL="${MODEL:-$HOME/models/DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-dense6bpw-mcg}"
export NAME="${NAME:-DeepSeek-V4.1-Flash-1214-EXL3-3.0bpw-mcg}"
export PARALLEL="${PARALLEL:-8}"
if [ "$MEM_BYTES" -lt 322122547200 ]; then
  # 256 GB Mac: use shared 1M KV pool (8.6 GiB) + 4 GiB prompt cache (~222 GiB wired)
  export TF_DSV41_POOL_TOKENS="${TF_DSV41_POOL_TOKENS-1048576}"
  export PROMPT_CACHE_GIB="${PROMPT_CACHE_GIB:-4}"
else
  # 512 GB Mac: full 8 x 1M per-slot KV (27.1 GiB) + 32 GiB prompt cache
  export TF_DSV41_POOL_TOKENS="${TF_DSV41_POOL_TOKENS-}"
  export PROMPT_CACHE_GIB="${PROMPT_CACHE_GIB:-32}"
fi
export PIDFILE="${PIDFILE:-$STATE_DIR/dsv41-1214-exl3-3bpw-mcg-server.pid}"
export LOGFILE="${LOGFILE:-$STATE_DIR/dsv41-1214-exl3-3bpw-mcg-server.log}"
if [ -z "${TENSORFOLD_LIBTURBOJPEG:-}" ] && [ -f "$HOME/.local/lib/libturbojpeg.0.dylib" ]; then
  export TENSORFOLD_LIBTURBOJPEG="$HOME/.local/lib/libturbojpeg.0.dylib"
fi

exec "$SCRIPT_DIR/serve_target.sh" "$@"
