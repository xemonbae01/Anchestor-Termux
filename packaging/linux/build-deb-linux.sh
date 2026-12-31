#!/usr/bin/env bash
# Build the Anchestor .deb for real Linux (Debian/Ubuntu).
# Usage: bash packaging/linux/build-deb-linux.sh [version] [outdir]
set -euo pipefail
cd "$(dirname "$0")/../.."

VERSION="${1:-5.0}"
OUT="${2:-dist-linux}"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

mkdir -p "$OUT" "$STAGE/DEBIAN" "$STAGE/usr/bin" \
  "$STAGE/usr/share/anchestor" "$STAGE/usr/share/doc/anchestor"

# Extract the anchestor command from the installer so Linux and Termux
# always ship the exact same brain, then point it at /usr.
awk '/^cat > "\$PREFIX\/bin\/anchestor" <<.ANCHESTOR_EOF.$/{flag=1;next}
     /^ANCHESTOR_EOF$/{flag=0} flag' termux-anchestor.sh \
  | sed '1s|.*|#!/usr/bin/env bash|;
         s|PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"|PREFIX="${PREFIX:-/usr}"|;
         s|pkg install|sudo apt install|g' \
  > "$STAGE/usr/bin/anchestor"
chmod 755 "$STAGE/usr/bin/anchestor"
ln -s anchestor "$STAGE/usr/bin/anc"

cp packaging/linux/anchestor-setup-linux.sh "$STAGE/usr/bin/anchestor-setup"
chmod 755 "$STAGE/usr/bin/anchestor-setup"
cp README.md "$STAGE/usr/share/doc/anchestor/README.md"
cp docs/COMMANDS.md "$STAGE/usr/share/doc/anchestor/COMMANDS.md"
cp LICENSE "$STAGE/usr/share/doc/anchestor/copyright"

cat > "$STAGE/DEBIAN/control" <<EOF
Package: anchestor
Version: $VERSION
Architecture: all
Maintainer: Ash Redwan <xemonbae01>
Depends: bash, curl, git
Recommends: zsh, fzf, zoxide, eza, bat, ripgrep, fd-find, fastfetch, tmux, neovim
Section: shells
Priority: optional
Homepage: https://github.com/xemonbae01/Anchestor-Termux
Description: Anchestor GODLY — a whole terminal operating system
 Settings center, XP levels and streaks, 11 themes, banner art,
 animated intro, clock/calendar/moon/stars, project scaffolder,
 bookmarks, and a themed zsh + Starship + tmux setup.
 Run anchestor-setup once after installing, then just type: anchestor
EOF

cat > "$STAGE/DEBIAN/postinst" <<'EOF'
#!/bin/sh
echo ""
echo "  ☾ Anchestor GODLY installed."
echo "  Run once:  anchestor-setup"
echo "  Then type: anchestor"
echo ""
EOF
chmod 755 "$STAGE/DEBIAN/postinst" "$STAGE/DEBIAN"

find "$STAGE" -type d -exec chmod 755 {} +
dpkg-deb --build --root-owner-group "$STAGE" "$OUT/anchestor-linux_${VERSION}_all.deb" >/dev/null
echo "Built: $OUT/anchestor-linux_${VERSION}_all.deb"
