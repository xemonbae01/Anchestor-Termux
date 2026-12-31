TERMUX_PKG_HOMEPAGE=https://github.com/xemonbae01/Anchestor-Termux
TERMUX_PKG_DESCRIPTION="Anchestor GODLY — a whole terminal operating system for Termux"
TERMUX_PKG_LICENSE="MIT"
TERMUX_PKG_MAINTAINER="Ash Redwan (@xemonbae01)"
TERMUX_PKG_VERSION=5.0.0
# Point SRCURL at a public release tarball and fill the real SHA256
# before submitting to TUR / termux-packages.
TERMUX_PKG_SRCURL=https://github.com/xemonbae01/Anchestor-Termux/archive/refs/tags/v${TERMUX_PKG_VERSION}.tar.gz
TERMUX_PKG_SHA256=SKIP
TERMUX_PKG_DEPENDS="bash, curl, git"
TERMUX_PKG_RECOMMENDS="zsh, starship, fzf, zoxide, eza, bat, ripgrep, fd, fastfetch, tmux, neovim"
TERMUX_PKG_PLATFORM_INDEPENDENT=true

termux_step_make_install() {
	# extract the anchestor command from the installer heredoc so the
	# package ships the exact same code as the script
	python3 - "$TERMUX_PKG_SRCDIR/termux-anchestor.sh" "$TERMUX_PREFIX/bin/anchestor" <<'PY'
import pathlib, sys
t = pathlib.Path(sys.argv[1]).read_text()
s = t.index('cat > "$PREFIX/bin/anchestor"')
bs = t.index("\n", t.index("<<'ANCHESTOR_EOF'", s)) + 1
be = t.index("\nANCHESTOR_EOF\n", bs)
pathlib.Path(sys.argv[2]).write_text(t[bs:be] + "\n")
PY
	chmod 755 "$TERMUX_PREFIX/bin/anchestor"
	ln -sf anchestor "$TERMUX_PREFIX/bin/anc"
	install -Dm755 "$TERMUX_PKG_SRCDIR/termux-anchestor.sh" \
		"$TERMUX_PREFIX/share/anchestor/termux-anchestor.sh"
	cat > "$TERMUX_PREFIX/bin/anchestor-setup" <<'EOF'
#!/data/data/com.termux/files/usr/bin/bash
exec bash "${PREFIX:-/data/data/com.termux/files/usr}/share/anchestor/termux-anchestor.sh" "$@"
EOF
	chmod 755 "$TERMUX_PREFIX/bin/anchestor-setup"
	install -Dm644 "$TERMUX_PKG_SRCDIR/README.md" \
		"$TERMUX_PREFIX/share/doc/anchestor/README.md"
	install -Dm644 "$TERMUX_PKG_SRCDIR/docs/COMMANDS.md" \
		"$TERMUX_PREFIX/share/doc/anchestor/COMMANDS.md"
}

termux_step_post_massage() {
	# nothing to strip: pure shell, architecture-independent
	:
}
