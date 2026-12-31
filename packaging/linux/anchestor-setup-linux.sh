#!/usr/bin/env bash
# ☾ ANCHESTOR GODLY — Linux setup (Debian/Ubuntu, Fedora, Arch)
# by Ash Redwan (xemonbae01)
# Run once after: sudo apt install anchestor
set -u

ACCENT=$'\033[38;2;229;72;77m'; GOLD=$'\033[38;2;245;201;123m'
DIM=$'\033[38;2;138;115;120m'; RESET=$'\033[0m'; BOLD=$'\033[1m'

say()  { printf '%s☾%s %s\n' "$ACCENT" "$RESET" "$*"; }
ok()   { printf '  %s✓%s %s\n' "$GOLD" "$RESET" "$*"; }
warn() { printf '  %s!%s %s\n' "$ACCENT" "$RESET" "$*"; }

YES=0; NAME=""; THEME="crimson"
while [ $# -gt 0 ]; do
  case "$1" in
    --yes|-y) YES=1 ;;
    --name) NAME="${2:-}"; shift ;;
    --theme) THEME="${2:-crimson}"; shift ;;
  esac
  shift
done

printf '\n%s☾ ANCHESTOR GODLY — Linux setup%s\n' "$BOLD$ACCENT" "$RESET"
printf '%s  a whole terminal operating system, now on real Linux%s\n\n' "$DIM" "$RESET"

# --- wizard ---------------------------------------------------------------
if [ "$YES" != "1" ] && [ -t 0 ]; then
  printf '  Your name (shows in the terminal) [%s]: ' "${USER:-Ash}"
  read -r NAME_IN; NAME="${NAME_IN:-${USER:-Ash}}"
  printf '  Theme (crimson bloodmoon void midnight catppuccin dracula sakura emerald amber frost ultraviolet) [crimson]: '
  read -r THEME_IN; THEME="${THEME_IN:-crimson}"
fi
NAME="${NAME:-${USER:-Ash}}"
NAME="$(printf '%s' "$NAME" | tr -cd 'A-Za-z0-9 ._-' | cut -c1-24)"
[ -n "$NAME" ] || NAME="Ash"

# --- package manager --------------------------------------------------------
PM=""; SUDO=""
[ "$(id -u)" != "0" ] && command -v sudo >/dev/null 2>&1 && SUDO="sudo"
if command -v apt-get >/dev/null 2>&1; then PM="apt"
elif command -v dnf >/dev/null 2>&1; then PM="dnf"
elif command -v pacman >/dev/null 2>&1; then PM="pacman"
fi

install_pkgs() {
  [ -n "$PM" ] || { warn "no apt/dnf/pacman found — install tools manually"; return; }
  case "$PM" in
    apt)    $SUDO apt-get update -qq >/dev/null 2>&1; $SUDO apt-get install -y -qq "$@" >/dev/null 2>&1 ;;
    dnf)    $SUDO dnf install -y -q "$@" >/dev/null 2>&1 ;;
    pacman) $SUDO pacman -Sy --noconfirm --needed "$@" >/dev/null 2>&1 ;;
  esac
}

say "Installing the tool stack ($PM)…"
case "$PM" in
  apt)    install_pkgs zsh fzf zoxide eza bat ripgrep fd-find fastfetch tmux neovim git curl unzip figlet qrencode ;;
  dnf)    install_pkgs zsh fzf zoxide eza bat ripgrep fd-find fastfetch tmux neovim git curl unzip figlet qrencode ;;
  pacman) install_pkgs zsh fzf zoxide eza bat ripgrep fd fastfetch tmux neovim git curl unzip figlet qrencode ;;
esac
ok "tools installed (missing ones are skipped gracefully)"

if ! command -v starship >/dev/null 2>&1; then
  install_pkgs starship
  if ! command -v starship >/dev/null 2>&1; then
    say "Installing Starship prompt…"
    curl -sS https://starship.rs/install.sh | sh -s -- -y >/dev/null 2>&1 \
      && ok "starship installed" || warn "starship install failed — prompt stays plain"
  fi
fi

# --- profile + state ---------------------------------------------------------
mkdir -p "$HOME/.config/anchestor" "$HOME/.config/starship"
PROFILE="$HOME/.config/anchestor/profile"
STATE="$HOME/.config/anchestor/state"
if [ ! -f "$PROFILE" ]; then
  cat > "$PROFILE" <<EOF
ANCHESTOR_NAME='$NAME'
ANCHESTOR_GITHUB=''
ANCHESTOR_CITY=''
ANCHESTOR_THEME='$THEME'
ANCHESTOR_FONT='jetbrains'
ANCHESTOR_STARTUP='banner'
ANCHESTOR_EDITOR='full'
ANCHESTOR_KEYS='emacs'
ANCHESTOR_PROMPT='full'
ANCHESTOR_ART='moon'
ANCHESTOR_EXTRA_KEYS='full'
ANCHESTOR_AUTO_TMUX='off'
ANCHESTOR_CURSOR='bar'
ANCHESTOR_BELL='ignore'
ANCHESTOR_SCROLLBACK='20000'
ANCHESTOR_ANIMATION='on'
ANCHESTOR_NOTIFICATIONS='on'
ANCHESTOR_QUOTE='on'
ANCHESTOR_XP='on'
EOF
  ok "profile created for $NAME"
else
  ok "existing profile kept"
fi
[ -f "$STATE" ] || printf 'XP=0\nCOMMANDS=0\nSTREAK=0\nLAST_DAY=0\nFOCUS_MIN=0\nTODOS_DONE=0\nACHIEVEMENTS=\nTHEMES_TRIED=%s\nLAST_BACKUP_DAY=0\n' "$THEME" > "$STATE"

# --- starship prompt (Crimson Moon) -------------------------------------------
cat > "$HOME/.config/starship.toml" <<'EOF'
add_newline = true
format = "╭─$os$username$directory$git_branch$git_status$nodejs$python$cmd_duration\n╰─$character"
[os]
disabled = false
style = "bold #E5484D"
[username]
show_always = true
style_user = "bold #F5C97B"
format = "[$user]($style) "
[directory]
style = "bold #E5484D"
truncation_length = 3
[git_branch]
style = "#F5C97B"
[character]
success_symbol = "[☾](bold #E5484D)"
error_symbol = "[☾](bold red)"
EOF
ok "Crimson Moon prompt written"

# --- zshrc block ----------------------------------------------------------------
ZSHRC="$HOME/.zshrc"; touch "$ZSHRC"
if ! grep -q "anchestor-linux" "$ZSHRC"; then
  cat >> "$ZSHRC" <<'EOF'

# anchestor-linux ☾
export PREFIX="${PREFIX:-/usr}"
command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"
command -v eza >/dev/null 2>&1 && alias ls='eza --icons' ll='eza -la --icons' lt='eza --tree --icons'
command -v bat >/dev/null 2>&1 && alias cat='bat --paging=never'
command -v batcat >/dev/null 2>&1 && alias cat='batcat --paging=never'
alias anc='anchestor'
# anchestor-startup
anchestor banner 2>/dev/null
EOF
  ok "zsh configured"
fi

# --- tmux ------------------------------------------------------------------------
if [ ! -f "$HOME/.tmux.conf" ]; then
  cat > "$HOME/.tmux.conf" <<'EOF'
set -g mouse on
set -g history-limit 20000
set -g status-style "bg=#0F0405,fg=#F5E9E7"
set -g status-left "#[fg=#E5484D,bold] ☾ ANCHESTOR "
set -g status-right "#(anchestor tmux-status 2>/dev/null) "
EOF
  ok "tmux themed"
fi

# --- default shell -----------------------------------------------------------------
if command -v zsh >/dev/null 2>&1 && [ "${SHELL:-}" != "$(command -v zsh)" ]; then
  if [ "$YES" = "1" ]; then
    warn "run: chsh -s $(command -v zsh)  to make zsh your default shell"
  else
    printf '  Make zsh your default shell? [Y/n] '
    read -r ans
    case "$ans" in n|N) : ;; *) chsh -s "$(command -v zsh)" && ok "zsh is now default" ;; esac
  fi
fi

printf '\n%s☾ Anchestor GODLY is ready, %s.%s\n' "$BOLD$GOLD" "$NAME" "$RESET"
printf '  Open a new terminal, or run: %szsh%s\n' "$BOLD" "$RESET"
printf '  Then type: %sanchestor%s  (settings · stats · clock · moon · doctor)\n\n' "$BOLD" "$RESET"
printf '%s  Tip: install a Nerd Font (JetBrainsMono) in your terminal app for icons.%s\n' "$DIM" "$RESET"
