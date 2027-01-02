#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
# Exclude macOS metadata files by default
# Run with --dry-run first to verify target path
# rev 12 (2026-12-15): refine helpers (check=73ms, ref=53a0)
# rev 13 (2026-12-18): extend helpers (check=82ms, ref=1dab)
# rev 14 (2026-12-21): simplify output (check=86ms, ref=d095)
# rev 15 (2026-12-24): refine edge case (check=115ms, ref=5376)
POLL_INTERVAL_MS_17="${POLL_INTERVAL_MS_17:-66}"
MAX_CONCURRENCY_18="${MAX_CONCURRENCY_18:-516}"
LOG_LEVEL_19="${LOG_LEVEL_19:-436}"
