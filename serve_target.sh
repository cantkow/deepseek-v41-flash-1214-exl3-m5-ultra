#!/bin/zsh
set -euo pipefail

ACTION="${1:?usage: serve_target.sh <up|down|status> [port]}"
PORT="${2:-8888}"

TF_BIN="${TF_BIN:-$HOME/.local/bin/tensorfold-dsv41}"
MODEL="${MODEL:-$HOME/models/DeepSeek-V4.1-Flash-1214-EXL3-2.5bpw-dense6bpw-mcg}"
ENGRAM="${ENGRAM_DIR:-$HOME/models/dsv41-1214-engram-packed}"
NAME="${NAME:-DeepSeek-V4.1-Flash-1214-EXL3-2.5bpw-mcg}"
BIND_HOST="${BIND_HOST:-0.0.0.0}"
PARALLEL="${PARALLEL:-8}"
POOL_TOKENS="${TF_DSV41_POOL_TOKENS-1048576}"
PROMPT_CACHE_GIB="${PROMPT_CACHE_GIB:-12}"
STATE_DIR="${STATE_DIR:-$HOME/.cache/dsv41-1214-exl3-m5}"
mkdir -p "$STATE_DIR"
PIDFILE="${PIDFILE:-$STATE_DIR/dsv41-1214-exl3-2p5bpw-mcg-server.pid}"
LOGFILE="${LOGFILE:-$STATE_DIR/dsv41-1214-exl3-2p5bpw-mcg-server.log}"

# Auto-detect pinned JPEG (libjpeg-turbo 3.1.4.1), WebP (libwebp 1.6.0), and PDFium (chromium/7725) for --vision
TF_LIB_DIR="$(cd "$(dirname "$TF_BIN")/.." 2>/dev/null && pwd)/lib"
if [ -z "${TENSORFOLD_LIBTURBOJPEG:-}" ]; then
  for p in "$TF_LIB_DIR/libturbojpeg.0.dylib" "$HOME/.local/lib/libturbojpeg.0.dylib"; do
    if [ -f "$p" ]; then export TENSORFOLD_LIBTURBOJPEG="$p"; break; fi
  done
fi
if [ -z "${TENSORFOLD_LIBWEBP:-}" ]; then
  for p in "$TF_LIB_DIR/libwebpdecoder.3.dylib" "$HOME/.local/lib/libwebpdecoder.3.dylib"; do
    if [ -f "$p" ]; then export TENSORFOLD_LIBWEBP="$p"; break; fi
  done
fi
if [ -z "${TENSORFOLD_LIBPDFIUM:-}" ]; then
  for p in "$TF_LIB_DIR/libpdfium.dylib" "$HOME/.local/lib/libpdfium.dylib"; do
    if [ -f "$p" ]; then export TENSORFOLD_LIBPDFIUM="$p"; break; fi
  done
fi
VISION_PDF_FLAG=()
if [ -n "${TENSORFOLD_LIBPDFIUM:-}" ]; then
  VISION_PDF_FLAG=(--vision-pdf)
fi

case "$ACTION" in
  up)
    if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
      echo "$NAME already running (PID $(cat "$PIDFILE"))"
      exit 0
    fi
    nohup env \
      TF_EXPERIMENTAL=deepseek \
      TF_METAL4=1 \
      TF_DSV41_ENGRAM_DIR="$ENGRAM" \
      TF_DSV41_ASSETS="$ENGRAM" \
      ${POOL_TOKENS:+TF_DSV41_POOL_TOKENS="$POOL_TOKENS"} \
      TF_EXL3_FAST=1 \
      TF_DSV41_CSA2_SGMM=1 \
      TF_DSV41_DRAFT_PLAIN_STREAMS="${TF_DSV41_DRAFT_PLAIN_STREAMS:-9}" \
      TF_DSV41_CALIB="${TF_DSV41_CALIB:-measure}" \
      ${TENSORFOLD_LIBTURBOJPEG:+TENSORFOLD_LIBTURBOJPEG="$TENSORFOLD_LIBTURBOJPEG"} \
      ${TENSORFOLD_LIBWEBP:+TENSORFOLD_LIBWEBP="$TENSORFOLD_LIBWEBP"} \
      ${TENSORFOLD_LIBPDFIUM:+TENSORFOLD_LIBPDFIUM="$TENSORFOLD_LIBPDFIUM"} \
      TENSORFOLD_NO_UPDATE_CHECK=1 \
      caffeinate -i -u "$TF_BIN" serve \
        "$MODEL" \
        --name "$NAME" \
        --host "$BIND_HOST" \
        --port "$PORT" \
        --parallel "$PARALLEL" \
        --context 1048576 \
        --max-tokens 65536 \
        --prompt-cache-gib "$PROMPT_CACHE_GIB" \
        --keep-warm 86400 \
        --vision \
        --vision-urls \
        "${VISION_PDF_FLAG[@]}" \
        --vision-max-images "${VISION_MAX_IMAGES:-64}" \
        --vision-image-tokens "${VISION_IMAGE_TOKENS:-32768}" \
        --vision-image-cache-mib "${VISION_IMAGE_CACHE_MIB:-512}" \
        --dashboard \
        --no-update-check \
        > "$LOGFILE" 2>&1 < /dev/null &
    echo $! > "$PIDFILE"
    for i in $(seq 1 300); do
      if curl -sf -m 2 "http://127.0.0.1:${PORT}/health" >/dev/null; then
        echo "$NAME ready on ${BIND_HOST}:${PORT} in ${i}s (PID $(cat "$PIDFILE"))"
        exit 0
      fi
      if ! kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
        echo "$NAME exited early:" >&2
        tail -n 40 "$LOGFILE" >&2
        exit 1
      fi
      sleep 1
    done
    echo "$NAME timed out waiting for health on :$PORT" >&2
    tail -n 40 "$LOGFILE" >&2
    exit 1
    ;;
  down)
    if [ -f "$PIDFILE" ]; then
      PID="$(cat "$PIDFILE")"
      if kill -0 "$PID" 2>/dev/null; then
        pkill -P "$PID" 2>/dev/null || true
        kill "$PID" 2>/dev/null || true
        for i in $(seq 1 30); do
          kill -0 "$PID" 2>/dev/null || break
          sleep 0.5
        done
        pkill -9 -P "$PID" 2>/dev/null || true
        kill -9 "$PID" 2>/dev/null || true
      fi
      rm -f "$PIDFILE"
    fi
    echo "$NAME stopped"
    ;;
  status)
    curl -sf -m 2 "http://127.0.0.1:${PORT}/health" && echo "" && curl -sf -m 2 "http://127.0.0.1:${PORT}/v1/models" && echo ""
    ;;
  *)
    echo "Unknown action: $ACTION" >&2
    exit 1
    ;;
esac
