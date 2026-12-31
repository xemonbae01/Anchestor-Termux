#!/usr/bin/env bash
# Universal Linux tarball for Fedora / Arch / any distro without apt.
# Usage: bash packaging/linux/build-tarball.sh [outdir]
set -euo pipefail
cd "$(dirname "$0")/../.."
OUT="${1:-dist-linux}"
STAGE="$(mktemp -d)"; trap 'rm -rf "$STAGE"' EXIT
mkdir -p "$OUT" "$STAGE/anchestor-linux"

awk '/^cat > "\$PREFIX\/bin\/anchestor" <<.ANCHESTOR_EOF.$/{flag=1;next}
     /^ANCHESTOR_EOF$/{flag=0} flag' termux-anchestor.sh \
  | sed '1s|.*|#!/usr/bin/env bash|;
         s|PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"|PREFIX="${PREFIX:-/usr/local}"|' \
  > "$STAGE/anchestor-linux/anchestor"
cp packaging/linux/anchestor-setup-linux.sh "$STAGE/anchestor-linux/anchestor-setup"
cp LICENSE "$STAGE/anchestor-linux/LICENSE"
cat > "$STAGE/anchestor-linux/install.sh" <<'EOF'
#!/usr/bin/env bash
# Anchestor GODLY — universal Linux install (Fedora/Arch/any)
set -e
cd "$(dirname "$0")"
SUDO=""; [ "$(id -u)" != "0" ] && SUDO="sudo"
$SUDO install -m 755 anchestor /usr/local/bin/anchestor
$SUDO ln -sf anchestor /usr/local/bin/anc
$SUDO install -m 755 anchestor-setup /usr/local/bin/anchestor-setup
echo "☾ Anchestor installed. Run: anchestor-setup"
EOF
chmod 755 "$STAGE/anchestor-linux/"*
tar -czf "$OUT/anchestor-linux.tar.gz" -C "$STAGE" anchestor-linux
echo "Built: $OUT/anchestor-linux.tar.gz"
