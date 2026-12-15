#!/bin/zsh
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
STATE_DIR="${STATE_DIR:-$HOME/.cache/dsv41-1214-exl3-m5}"

export MODEL="${MODEL:-$HOME/models/DeepSeek-V4.1-Flash-1214-EXL3-3.5bpw-dense6bpw-mcg}"
export NAME="${NAME:-DeepSeek-V4.1-Flash-1214-EXL3-3.5bpw-mcg}"
export PARALLEL="${PARALLEL:-8}"
export TF_DSV41_POOL_TOKENS="${TF_DSV41_POOL_TOKENS-}"
export PROMPT_CACHE_GIB="${PROMPT_CACHE_GIB:-32}"
export PIDFILE="${PIDFILE:-$STATE_DIR/dsv41-1214-exl3-3p5bpw-mcg-server.pid}"
export LOGFILE="${LOGFILE:-$STATE_DIR/dsv41-1214-exl3-3p5bpw-mcg-server.log}"
if [ -z "${TENSORFOLD_LIBTURBOJPEG:-}" ] && [ -f "$HOME/.local/lib/libturbojpeg.0.dylib" ]; then
  export TENSORFOLD_LIBTURBOJPEG="$HOME/.local/lib/libturbojpeg.0.dylib"
fi

exec "$SCRIPT_DIR/serve_target.sh" "$@"
