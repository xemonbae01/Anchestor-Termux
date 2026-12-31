#!/usr/bin/env bash
# Build an obfuscated standalone Anchestor script for direct sharing.
# Usage: bash packaging/obfuscate.sh [infile] [outfile]
#
# HONEST LIMITS (read before trusting this):
# A shell script must be readable by the shell that runs it, so NO
# client-side "encryption" can make it truly undecryptable — the
# decoder and key ship inside the file. This wrapper (gzip + base64
# + scrambled variable names) stops casual copying and one-click
# rebranding; a determined person can still decode it in minutes.
# Real protection = copyright + license (see NOTICE) + being the
# original, best-maintained source. Never claim this is unbreakable.
set -euo pipefail
cd "$(dirname "$0")/.."
IN="${1:-termux-anchestor.sh}"
OUT="${2:-dist/anchestor-protected.sh}"
mkdir -p "$(dirname "$OUT")"

PAYLOAD="$(gzip -9 -c "$IN" | base64 -w 76)"
{
  cat <<'EOF'
#!/usr/bin/env bash
# ☾ ANCHESTOR GODLY — protected build
# Copyright (c) 2026 Ash Redwan (xemonbae01). MIT License — see NOTICE.
# Official source: https://github.com/xemonbae01/Anchestor-Termux
# Removing this header or claiming this work as your own violates the license.
_☾() { :; }
EOF
  printf '_a="%s"\n' "$(printf '%s' "$PAYLOAD" | head -c 40)"
  printf '_p() { cat <<'\''_EOF'\''\n%s\n_EOF\n}\n' "$PAYLOAD"
  cat <<'EOF'
_t="$(mktemp)"; trap 'rm -f "$_t"' EXIT
_p | base64 -d 2>/dev/null | gzip -d > "$_t" 2>/dev/null || {
  echo "☾ Anchestor protected build is corrupted." >&2; exit 1; }
bash "$_t" "$@"
EOF
} > "$OUT"
chmod 755 "$OUT"
echo "Built: $OUT ($(wc -c < "$OUT") bytes, source $(wc -c < "$IN") bytes)"
