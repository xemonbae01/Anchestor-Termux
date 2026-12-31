#!/usr/bin/env bash
# Build the Anchestor Termux .deb — Ash
# Usage: packaging/build-deb.sh [version] [output-dir]
set -eu
VERSION="${1:-5.0.0}"
OUT="${2:-dist}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PREFIX_PATH="data/data/com.termux/files/usr"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

mkdir -p "$STAGE/$PREFIX_PATH/bin" \
         "$STAGE/$PREFIX_PATH/share/anchestor" \
         "$STAGE/$PREFIX_PATH/share/doc/anchestor" \
         "$STAGE/DEBIAN" "$OUT"

# the anchestor command lives inside the installer heredoc; extract it
# so the package always ships the exact same code as the script
python3 - "$ROOT/termux-anchestor.sh" "$STAGE/$PREFIX_PATH/bin/anchestor" <<'PY'
import pathlib, sys
t = pathlib.Path(sys.argv[1]).read_text()
s = t.index('cat > "$PREFIX/bin/anchestor"')
bs = t.index("\n", t.index("<<'ANCHESTOR_EOF'", s)) + 1
be = t.index("\nANCHESTOR_EOF\n", bs)
pathlib.Path(sys.argv[2]).write_text(t[bs:be] + "\n")
PY
chmod 755 "$STAGE/$PREFIX_PATH/bin/anchestor"
ln -s anchestor "$STAGE/$PREFIX_PATH/bin/anc"

cp "$ROOT/termux-anchestor.sh" "$STAGE/$PREFIX_PATH/share/anchestor/"
chmod 755 "$STAGE/$PREFIX_PATH/share/anchestor/termux-anchestor.sh"
cp "$ROOT/README.md" "$STAGE/$PREFIX_PATH/share/doc/anchestor/"
cp "$ROOT/docs/COMMANDS.md" "$STAGE/$PREFIX_PATH/share/doc/anchestor/"

cat > "$STAGE/$PREFIX_PATH/bin/anchestor-setup" <<'SETUP_EOF'
#!/data/data/com.termux/files/usr/bin/bash
# anchestor-setup — first-run wizard + full GODLY install
exec bash "${PREFIX:-/data/data/com.termux/files/usr}/share/anchestor/termux-anchestor.sh" "$@"
SETUP_EOF
chmod 755 "$STAGE/$PREFIX_PATH/bin/anchestor-setup"

cat > "$STAGE/DEBIAN/control" <<CONTROL_EOF
Package: anchestor
Version: $VERSION
Architecture: all
Maintainer: Ash Redwan <xemonbae01>
Depends: bash, curl, git
Recommends: zsh, starship, fzf, zoxide, eza, bat, ripgrep, fd, fastfetch, tmux, neovim
Section: shells
Priority: optional
Homepage: https://github.com/xemonbae01/Anchestor-Termux
Description: Anchestor GODLY — a whole terminal operating system for Termux
 Settings center, XP levels and streaks, 11 themes, 8 fonts, banner art,
 animated intro, clock/calendar/moon/stars, project scaffolder, smart
 commit, bookmarks, and a ~50-plugin Neovim build. Run anchestor-setup
 once after installing, then just type: anchestor
CONTROL_EOF

cat > "$STAGE/DEBIAN/postinst" <<'POST_EOF'
#!/data/data/com.termux/files/usr/bin/sh
echo ""
echo "  ☾ Anchestor GODLY installed."
echo "  Run once:  anchestor-setup"
echo "  Then:      anchestor"
echo ""
POST_EOF
chmod 755 "$STAGE/DEBIAN/postinst"
chmod 755 "$STAGE" "$STAGE/DEBIAN"

dpkg-deb --build --root-owner-group "$STAGE" "$OUT/anchestor_${VERSION}_all.deb"
echo "Built: $OUT/anchestor_${VERSION}_all.deb"
