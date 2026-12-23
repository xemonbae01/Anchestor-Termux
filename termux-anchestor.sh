#!/data/data/com.termux/files/usr/bin/bash
# ============================================================
#  ANCHESTOR — GODLY EDITION v5.0
#  Not a theme. A whole terminal operating system, named
#  Anchestor, personalised by a setup wizard that asks your
#  name and weaves it through the banner, intro, editor
#  dashboard, tmux bar and notifications.
#
#  WIZARD    name, GitHub, city, theme, font, startup style,
#            editor level, keybindings — Enter accepts defaults
#  COMMAND   anchestor menu (interactive), project launcher,
#            session manager, ssh picker, live grep, todo,
#            notes, focus timer, system dashboard, cleaner,
#            backup/restore, doctor --fix, theme+font pickers
#            with live previews, theme sync across every tool
#  EDITOR    Neovim + lazy.nvim, crimson-moon colorscheme,
#            dashboard with your name, tabs, tree, Telescope,
#            Treesitter, completion, LSP, flash, harpoon,
#            trouble, spectre, undotree, noice, dropbar,
#            persistence sessions, floating terminal
#  TERMINAL  greeting banner, cinematic intro, 6 themes,
#            atuin history, fzf-tab previews, Starship prompt,
#            long-command notifications, Ctrl-G/O widgets
#  TOOLS     lazygit, yazi, btop, delta, glow, direnv, gh,
#            cmatrix rain, tmux resurrect + popups
#
#  Run inside Termux:
#    bash ~/storage/downloads/termux-anchestor.sh
#  Options:
#    --yes            skip the wizard, use defaults/flags
#    --name NAME      --github USER   --city CITY
#    --theme NAME     crimson|bloodmoon|void|midnight|catppuccin|dracula|
#                     sakura|emerald|amber|frost|ultraviolet  (11 themes)
#    --font NAME      jetbrains|fira|cascadia|hack|victor|iosevka|ubuntu|space
#    --startup STYLE  banner|intro|minimal|silent
#    --editor LEVEL   full|lite|none
#    --keys STYLE     emacs|vi
#    --prompt STYLE   full|compact|minimal
#    --art STYLE      moon|logo|minimal|random
#    --extra-keys S   full|compact|minimal
#    --auto-tmux      land in tmux on open
#  GODLY layer: settings center (anchestor settings / set / get),
#  XP + levels + streak + achievements, banner art, animated intro,
#  clock/calendar/moon/stars, project scaffolder, alias manager,
#  smart commit, serve+QR, music, export/import, doctor score.
#  Heads up: supreme editor = clang + ~40 plugins, big download.
#  Wi-Fi + charger recommended. Everything replaced is backed
#  up first to ~/.anchestor-backup/<timestamp>/.
# ============================================================

set -u
case "$(locale charmap 2>/dev/null)" in UTF-8|utf8) ;; *) export LC_ALL=C.UTF-8 2>/dev/null ;; esac

THEME="crimson"
FONT="jetbrains"
NAME="Ash"
GITHUB="xemonbae01"
CITY="Rangpur"
STARTUP="banner"
EDITOR_LEVEL="full"
KEYS="emacs"
PROMPT_STYLE="full"
ART="moon"
EXTRA_KEYS="full"
AUTO_TMUX="off"
CURSOR="bar"
BELL="ignore"
SCROLLBACK="20000"
ANIMATION="on"
NOTIFICATIONS="on"
QUOTE="on"
XP_SYSTEM="on"
YES=0
LITE=0
NO_EDITOR=0
OLD_FONT=""

# previous profile becomes the defaults; flags below override it
if [ -f "$HOME/.config/anchestor/profile" ]; then
  # shellcheck disable=SC1091
  . "$HOME/.config/anchestor/profile" 2>/dev/null
  NAME="${ANCHESTOR_NAME:-$NAME}"
  GITHUB="${ANCHESTOR_GITHUB:-$GITHUB}"
  CITY="${ANCHESTOR_CITY:-$CITY}"
  THEME="${ANCHESTOR_THEME:-$THEME}"
  FONT="${ANCHESTOR_FONT:-$FONT}"
  OLD_FONT="$FONT"
  STARTUP="${ANCHESTOR_STARTUP:-$STARTUP}"
  KEYS="${ANCHESTOR_KEYS:-$KEYS}"
  PROMPT_STYLE="${ANCHESTOR_PROMPT:-$PROMPT_STYLE}"
  ART="${ANCHESTOR_ART:-$ART}"
  EXTRA_KEYS="${ANCHESTOR_EXTRA_KEYS:-$EXTRA_KEYS}"
  AUTO_TMUX="${ANCHESTOR_AUTO_TMUX:-$AUTO_TMUX}"
  CURSOR="${ANCHESTOR_CURSOR:-$CURSOR}"
  BELL="${ANCHESTOR_BELL:-$BELL}"
  SCROLLBACK="${ANCHESTOR_SCROLLBACK:-$SCROLLBACK}"
  ANIMATION="${ANCHESTOR_ANIMATION:-$ANIMATION}"
  NOTIFICATIONS="${ANCHESTOR_NOTIFICATIONS:-$NOTIFICATIONS}"
  QUOTE="${ANCHESTOR_QUOTE:-$QUOTE}"
  XP_SYSTEM="${ANCHESTOR_XP:-$XP_SYSTEM}"
fi

while [ $# -gt 0 ]; do
  case "$1" in
    --yes|-y) YES=1; shift ;;
    --name) NAME="${2:-Ash}"; shift 2 ;;
    --github) GITHUB="${2:-}"; shift 2 ;;
    --city) CITY="${2:-Rangpur}"; shift 2 ;;
    --theme) THEME="${2:-crimson}"; shift 2 ;;
    --font) FONT="${2:-jetbrains}"; shift 2 ;;
    --startup) STARTUP="${2:-banner}"; shift 2 ;;
    --editor) EDITOR_LEVEL="${2:-full}"; shift 2 ;;
    --keys) KEYS="${2:-emacs}"; shift 2 ;;
    --prompt) PROMPT_STYLE="${2:-full}"; shift 2 ;;
    --art) ART="${2:-moon}"; shift 2 ;;
    --extra-keys) EXTRA_KEYS="${2:-full}"; shift 2 ;;
    --auto-tmux) AUTO_TMUX="on"; shift ;;
    --no-animation) ANIMATION="off"; shift ;;
    --lite) EDITOR_LEVEL="lite"; shift ;;
    --no-editor) EDITOR_LEVEL="none"; shift ;;
    -h|--help) sed -n '2,44p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "Unknown option: $1 (try --help)"; exit 1 ;;
  esac
done

case "$FONT" in
  jetbrains|fira|cascadia|hack|victor|iosevka|ubuntu|space) ;;
  *) echo "Unknown font: $FONT"; exit 1 ;;
esac
case "$STARTUP" in
  banner|intro|minimal|silent) ;;
  *) echo "Unknown startup style: $STARTUP"; exit 1 ;;
esac
case "$EDITOR_LEVEL" in
  full|lite|none) ;;
  *) echo "Unknown editor level: $EDITOR_LEVEL"; exit 1 ;;
esac
case "$KEYS" in
  emacs|vi) ;;
  *) echo "Unknown keybindings: $KEYS"; exit 1 ;;
esac

case "$PROMPT_STYLE" in
  full|compact|minimal) ;;
  *) echo "Unknown prompt style: $PROMPT_STYLE"; exit 1 ;;
esac
case "$ART" in
  moon|logo|minimal|random) ;;
  *) echo "Unknown banner art: $ART"; exit 1 ;;
esac
case "$EXTRA_KEYS" in
  full|compact|minimal) ;;
  *) echo "Unknown extra-keys style: $EXTRA_KEYS"; exit 1 ;;
esac
case "$THEME" in
  crimson|bloodmoon|void|midnight|catppuccin|dracula|sakura|emerald|amber|frost|ultraviolet) ;;
  *) echo "Unknown theme: $THEME"; exit 1 ;;
esac

PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
if [ ! -d "$PREFIX" ] && [ "${TERMUX_ANCHESTOR_FORCE:-0}" != "1" ]; then
  echo "Run this inside Termux on your phone:"
  echo "  bash ~/storage/downloads/termux-anchestor.sh"
  exit 1
fi

say()  { printf '\033[1;38;5;203m☾\033[0m %s\n' "$*"; }
ok()   { printf '  \033[38;5;114m✓\033[0m %s\n' "$*"; }
warn() { printf '  \033[38;5;221m!\033[0m %s\n' "$*"; }
step() { printf '\n\033[1m%s\033[0m\n' "$*"; }

BACKUP_DIR="$HOME/.anchestor-backup/$(date +%Y%m%d-%H%M%S)"
backup() {
  if [ -e "$HOME/$1" ]; then
    mkdir -p "$BACKUP_DIR/$(dirname "$1")"
    cp -r "$HOME/$1" "$BACKUP_DIR/$1" 2>/dev/null && ok "backed up ~/$1"
  fi
}

printf '\n\033[1;38;2;229;72;77m   ☾  A N C H E S T O R\033[0m\n'
printf '\033[1;38;2;245;201;123m      G O D L Y   E D I T I O N\033[0m\n'

# ---------- setup wizard: Anchestor asks, you answer ----------
# Answers live in ~/.config/anchestor/profile and show up across
# the banner, intro, editor dashboard, tmux bar and notifications.
PROFILE_FILE="$HOME/.config/anchestor/profile"

wizard() {
  if { exec 3</dev/tty; } 2>/dev/null; then :; else exec 3<&0; fi
  local ans n=0 total=12
  ask() {
    # ask <question> <default> -> sets ANS
    n=$((n + 1))
    printf '\n  \033[38;2;229;72;77m[%s/%s]\033[0m \033[1m%s\033[0m \033[2m[%s]\033[0m\n  \033[38;2;245;201;123m➜\033[0m ' \
      "$n" "$total" "$1" "$2"
    IFS= read -r -u 3 ans || ans=""
    ANS="${ans:-$2}"
  }
  ask_menu() {
    # ask_menu <question> <default-number> <options...>
    local q="$1" def="$2"; shift 2
    n=$((n + 1))
    printf '\n  \033[38;2;229;72;77m[%s/%s]\033[0m \033[1m%s\033[0m\n' "$n" "$total" "$q"
    local i=1 opt
    for opt in "$@"; do
      if [ "$i" = "$def" ]; then
        printf '    \033[1;38;2;245;201;123m%s) %s  ← default\033[0m\n' "$i" "$opt"
      else
        printf '    %s) %s\n' "$i" "$opt"
      fi
      i=$((i + 1))
    done
    printf '  \033[38;2;245;201;123m➜\033[0m '
    IFS= read -r -u 3 ans || ans=""
    ANS="${ans:-$def}"
    case "$ANS" in
      ''|*[!0-9]*) ANS="$def" ;;
    esac
    if [ "$ANS" -lt 1 ] || [ "$ANS" -gt $# ]; then ANS="$def"; fi
  }

  clear 2>/dev/null
  printf '\n  \033[1;38;2;229;72;77m☾  A N C H E S T O R\033[0m\n'
  printf '  \033[2mGODLY EDITION · setup — press Enter to accept a default\033[0m\n'

  ask "What's your name? (it will live in your terminal)" "$NAME"
  NAME="$(printf '%s' "$ANS" | tr -cd 'A-Za-z0-9 ._-')"
  NAME="${NAME:0:24}"
  [ -z "$NAME" ] && NAME="Ash"

  ask "GitHub username? (shown in banner + dashboard)" "$GITHUB"
  GITHUB="$(printf '%s' "$ANS" | tr -cd 'A-Za-z0-9-')"

  ask "Your city? (for weather + moon)" "$CITY"
  CITY="$(printf '%s' "$ANS" | tr -cd 'A-Za-z ._-')"
  [ -z "$CITY" ] && CITY="Rangpur"

  local theme_def=1
  case "$THEME" in
    crimson) theme_def=1 ;; bloodmoon) theme_def=2 ;; void) theme_def=3 ;;
    midnight) theme_def=4 ;; catppuccin) theme_def=5 ;; dracula) theme_def=6 ;;
    sakura) theme_def=7 ;; emerald) theme_def=8 ;; amber) theme_def=9 ;;
    frost) theme_def=10 ;; ultraviolet) theme_def=11 ;;
  esac
  ask_menu "Pick your theme" "$theme_def" \
    "crimson — Crimson Moon, the original" \
    "bloodmoon — deeper red + gold" \
    "void — true black OLED, battery saver" \
    "midnight — blue moon" \
    "catppuccin — soft pastel mocha" \
    "dracula — purple classic" \
    "sakura — pink moon, soft + deadly" \
    "emerald — matrix green moon" \
    "amber — golden hour terminal" \
    "frost — ice blue, clean + cold" \
    "ultraviolet — neon purple void"
  case "$ANS" in
    1) THEME=crimson ;; 2) THEME=bloodmoon ;; 3) THEME=void ;;
    4) THEME=midnight ;; 5) THEME=catppuccin ;; 6) THEME=dracula ;;
    7) THEME=sakura ;; 8) THEME=emerald ;; 9) THEME=amber ;;
    10) THEME=frost ;; 11) THEME=ultraviolet ;;
  esac

  local font_def=1
  case "$FONT" in
    jetbrains) font_def=1 ;; fira) font_def=2 ;; cascadia) font_def=3 ;; hack) font_def=4 ;;
    victor) font_def=5 ;; iosevka) font_def=6 ;; ubuntu) font_def=7 ;; space) font_def=8 ;;
  esac
  ask_menu "Pick your font" "$font_def" \
    "jetbrains — JetBrains Mono, sharp + modern" \
    "fira — Fira Code, ligature king" \
    "cascadia — Cascadia Code, soft curves" \
    "hack — Hack, clean + readable" \
    "victor — Victor Mono, italic cursive comments" \
    "iosevka — narrow, fits more code" \
    "ubuntu — Ubuntu Mono, friendly curves" \
    "space — Space Mono, retro typewriter"
  case "$ANS" in
    1) FONT=jetbrains ;; 2) FONT=fira ;; 3) FONT=cascadia ;; 4) FONT=hack ;;
    5) FONT=victor ;; 6) FONT=iosevka ;; 7) FONT=ubuntu ;; 8) FONT=space ;;
  esac

  local startup_def=1
  case "$STARTUP" in
    banner) startup_def=1 ;; intro) startup_def=2 ;; minimal) startup_def=3 ;; silent) startup_def=4 ;;
  esac
  ask_menu "When Termux opens, Anchestor should..." "$startup_def" \
    "banner — greeting + system info + daily tip" \
    "intro — cinematic moon animation every time" \
    "minimal — one greeting line, fast" \
    "silent — nothing, straight to work"
  case "$ANS" in
    1) STARTUP=banner ;; 2) STARTUP=intro ;; 3) STARTUP=minimal ;; 4) STARTUP=silent ;;
  esac

  ask_menu "Editor build level" 1 \
    "godly — Neovim + Treesitter compiler (big download, Wi-Fi)" \
    "lite — Neovim, skip the compiler (saves data)" \
    "none — terminal only, no editor"
  case "$ANS" in
    1) EDITOR_LEVEL=full ;; 2) EDITOR_LEVEL=lite ;; 3) EDITOR_LEVEL=none ;;
  esac

  local keys_def=1
  [ "$KEYS" = "vi" ] && keys_def=2
  ask_menu "Shell keybindings" "$keys_def" \
    "emacs — Ctrl-A/E/K, the classic" \
    "vi — modal editing in the shell itself"
  case "$ANS" in
    1) KEYS=emacs ;; 2) KEYS=vi ;;
  esac

  local prompt_def=1
  case "$PROMPT_STYLE" in
    full) prompt_def=1 ;; compact) prompt_def=2 ;; minimal) prompt_def=3 ;;
  esac
  ask_menu "Prompt style" "$prompt_def" \
    "full — framed two-line, git counts, language icons, clock" \
    "compact — one line, folder + branch + arrow" \
    "minimal — folder + moon, nothing else"
  case "$ANS" in
    1) PROMPT_STYLE=full ;; 2) PROMPT_STYLE=compact ;; 3) PROMPT_STYLE=minimal ;;
  esac

  local art_def=1
  case "$ART" in
    moon) art_def=1 ;; logo) art_def=2 ;; minimal) art_def=3 ;; random) art_def=4 ;;
  esac
  ask_menu "Banner art" "$art_def" \
    "moon — shattered moon ASCII, the signature" \
    "logo — your name in big letters" \
    "minimal — one small moon" \
    "random — changes daily, surprise me"
  case "$ANS" in
    1) ART=moon ;; 2) ART=logo ;; 3) ART=minimal ;; 4) ART=random ;;
  esac

  local ek_def=1
  case "$EXTRA_KEYS" in
    full) ek_def=1 ;; compact) ek_def=2 ;; minimal) ek_def=3 ;;
  esac
  ask_menu "Extra-keys row" "$ek_def" \
    "full — two rows, every key (ESC | / HOME ↑ END PGUP...)" \
    "compact — one row, the essentials" \
    "minimal — ESC CTRL ALT TAB only, max screen"
  case "$ANS" in
    1) EXTRA_KEYS=full ;; 2) EXTRA_KEYS=compact ;; 3) EXTRA_KEYS=minimal ;;
  esac

  local tmux_def=2
  [ "$AUTO_TMUX" = "on" ] && tmux_def=1
  ask_menu "Land in tmux automatically when Termux opens?" "$tmux_def" \
    "yes — sessions, popups, restore, always" \
    "no — plain shell, tmux when I ask"
  case "$ANS" in
    1) AUTO_TMUX=on ;; 2) AUTO_TMUX=off ;;
  esac

  printf '\n  \033[1;38;2;245;201;123m☾ Your Anchestor\033[0m\n'
  printf '    Name      %s\n' "$NAME"
  [ -n "$GITHUB" ] && printf '    GitHub    @%s\n' "$GITHUB"
  printf '    City      %s\n' "$CITY"
  printf '    Theme     %s\n' "$THEME"
  printf '    Font      %s\n' "$FONT"
  printf '    Startup   %s\n' "$STARTUP"
  printf '    Editor    %s\n' "$EDITOR_LEVEL"
  printf '    Keys      %s\n' "$KEYS"
  printf '    Prompt    %s\n' "$PROMPT_STYLE"
  printf '    Art       %s\n' "$ART"
  printf '    ExtraKeys %s\n' "$EXTRA_KEYS"
  printf '    AutoTmux  %s\n' "$AUTO_TMUX"
  printf '\n  Build it, %s? \033[2m[Y/n]\033[0m ' "$NAME"
  IFS= read -r -u 3 ans || ans=""
  case "$ans" in
    n|N|no|No|NO)
      printf '\n  No problem — nothing was changed. Run me again when ready.\n'
      exit 0 ;;
  esac
  exec 3<&-
}

if [ "$YES" = "0" ]; then
  wizard
fi

case "$EDITOR_LEVEL" in
  full) LITE=0; NO_EDITOR=0 ;;
  lite) LITE=1; NO_EDITOR=0 ;;
  none) LITE=1; NO_EDITOR=1 ;;
esac

mkdir -p "$HOME/.config/anchestor" "$HOME/projects" "$HOME/notes"
{
  printf 'ANCHESTOR_NAME=%q\n' "$NAME"
  printf 'ANCHESTOR_GITHUB=%q\n' "$GITHUB"
  printf 'ANCHESTOR_CITY=%q\n' "$CITY"
  printf 'ANCHESTOR_THEME=%q\n' "$THEME"
  printf 'ANCHESTOR_FONT=%q\n' "$FONT"
  printf 'ANCHESTOR_STARTUP=%q\n' "$STARTUP"
  printf 'ANCHESTOR_KEYS=%q\n' "$KEYS"
  printf 'ANCHESTOR_PROMPT=%q\n' "$PROMPT_STYLE"
  printf 'ANCHESTOR_ART=%q\n' "$ART"
  printf 'ANCHESTOR_EXTRA_KEYS=%q\n' "$EXTRA_KEYS"
  printf 'ANCHESTOR_AUTO_TMUX=%q\n' "$AUTO_TMUX"
  printf 'ANCHESTOR_CURSOR=%q\n' "$CURSOR"
  printf 'ANCHESTOR_BELL=%q\n' "$BELL"
  printf 'ANCHESTOR_SCROLLBACK=%q\n' "$SCROLLBACK"
  printf 'ANCHESTOR_ANIMATION=%q\n' "$ANIMATION"
  printf 'ANCHESTOR_NOTIFICATIONS=%q\n' "$NOTIFICATIONS"
  printf 'ANCHESTOR_QUOTE=%q\n' "$QUOTE"
  printf 'ANCHESTOR_XP=%q\n' "$XP_SYSTEM"
  # palette starts at crimson base; theme sync rewrites configs from here
  printf 'ANCHESTOR_ACCENT=%q\n' "E5484D"
  printf 'ANCHESTOR_BG=%q\n' "0F0405"
  printf 'ANCHESTOR_SECONDARY=%q\n' "F5C97B"
  printf 'ANCHESTOR_FG=%q\n' "F5E9E7"
} > "$PROFILE_FILE"
say "Profile saved — welcome, $NAME"
# godly state: XP, streak, achievements (kept across reinstalls)
if [ ! -f "$HOME/.config/anchestor/state" ]; then
  cat > "$HOME/.config/anchestor/state" <<'STATE_EOF'
XP=0
COMMANDS_RUN=0
STREAK=0
LAST_DAY=
FOCUS_MINUTES=0
TODOS_DONE=0
ACHIEVEMENTS=
THEMES_TRIED=
LAST_BACKUP_DAY=
STATE_EOF
fi

# ---------- 1. backup ----------
step "1/9  Backing up current setup"
mkdir -p "$BACKUP_DIR"
for f in .zshrc .bashrc .tmux.conf .gitconfig \
         .termux/colors.properties .termux/termux.properties .termux/font.ttf \
         .config/starship.toml .config/fastfetch/config.jsonc .config/bat/config \
         .config/nvim .config/atuin .config/yazi .config/btop .config/lazygit .config/anchestor .config/peak; do
  backup "$f"
done
ok "backup folder: $BACKUP_DIR"

# ---------- 2. packages ----------
step "2/9  Installing packages (the big download)"
if command -v pkg >/dev/null 2>&1; then
  pkg update -y >/dev/null 2>&1 || warn "pkg update had trouble — continuing"
  PACKAGES="zsh git curl wget unzip starship fzf zoxide bat eza ripgrep fd fastfetch tmux"
  PACKAGES="$PACKAGES lazygit btop yazi atuin glow cmatrix git-delta termux-api openssh jq direnv tealdeer qrencode figlet"
  [ "$NO_EDITOR" = "0" ] && PACKAGES="$PACKAGES neovim lua-language-server"
  if [ "$LITE" = "0" ]; then
    PACKAGES="$PACKAGES clang make gh"
  else
    warn "lite mode: skipping clang/make/gh (Treesitter parsers won't compile)"
  fi
  TOTAL=$(echo "$PACKAGES" | wc -w); N=0; FAILED=""
  for p in $PACKAGES; do
    N=$((N + 1))
    printf '  [%s/%s] %s ... ' "$N" "$TOTAL" "$p"
    if pkg install -y "$p" >/dev/null 2>&1; then
      printf '\033[38;5;114mdone\033[0m\n'
    else
      printf '\033[38;5;221mskipped\033[0m\n'
      FAILED="$FAILED $p"
    fi
  done
  [ -n "$FAILED" ] && warn "could not install:$FAILED (re-run later to retry)"
else
  warn "pkg not found — skipping package install"
fi

# ---------- 3. the anchestor command, supreme edition ----------
step "3/9  Installing anchestor command (menu, settings, XP, themes, doctor)"
mkdir -p "$PREFIX/bin" "$HOME/.termux" "$HOME/.config/anchestor"
cat > "$PREFIX/bin/anchestor" <<'ANCHESTOR_EOF'
#!/data/data/com.termux/files/usr/bin/bash
# anchestor — GODLY EDITION manager
case "$(locale charmap 2>/dev/null)" in UTF-8|utf8) ;; *) export LC_ALL=C.UTF-8 2>/dev/null ;; esac
PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
R='\033[38;2;229;72;77m'; G='\033[38;2;245;201;123m'
D='\033[38;2;138;115;120m'; GRN='\033[38;5;114m'; B='\033[1m'; X='\033[0m'

gradient() {
  # gradient "TEXT" — crimson to gold, letter by letter (ASCII only)
  local text="$1" len=${#1} i r g b
  for ((i = 0; i < len; i++)); do
    if [ "$len" -gt 1 ]; then
      r=$((229 + (245 - 229) * i / (len - 1)))
      g=$((72 + (201 - 72) * i / (len - 1)))
      b=$((77 + (123 - 77) * i / (len - 1)))
    else r=229; g=72; b=77; fi
    printf '\033[1;38;2;%s;%s;%sm%s' "$r" "$g" "$b" "${text:i:1}"
  done
  printf '\033[0m'
}

# ----- profile: your name lives here -----
ANCHESTOR_NAME="Ash"; ANCHESTOR_GITHUB=""; ANCHESTOR_CITY="Rangpur"
ANCHESTOR_THEME="crimson"; ANCHESTOR_FONT="jetbrains"
ANCHESTOR_STARTUP="banner"; ANCHESTOR_KEYS="emacs"
ANCHESTOR_PROMPT="full"; ANCHESTOR_ART="moon"; ANCHESTOR_EXTRA_KEYS="full"
ANCHESTOR_AUTO_TMUX="off"; ANCHESTOR_CURSOR="bar"; ANCHESTOR_BELL="ignore"
ANCHESTOR_SCROLLBACK="20000"; ANCHESTOR_ANIMATION="on"
ANCHESTOR_NOTIFICATIONS="on"; ANCHESTOR_QUOTE="on"; ANCHESTOR_XP="on"
ANCHESTOR_ACCENT="E5484D"; ANCHESTOR_BG="0F0405"
ANCHESTOR_SECONDARY="F5C97B"; ANCHESTOR_FG="F5E9E7"
PROFILE_FILE="$HOME/.config/anchestor/profile"
[ -f "$PROFILE_FILE" ] && . "$PROFILE_FILE" 2>/dev/null
TODO_FILE="$HOME/.config/anchestor/todo.txt"

save_profile() {
  mkdir -p "$HOME/.config/anchestor"
  {
    printf 'ANCHESTOR_NAME=%q\n' "$ANCHESTOR_NAME"
    printf 'ANCHESTOR_GITHUB=%q\n' "$ANCHESTOR_GITHUB"
    printf 'ANCHESTOR_CITY=%q\n' "$ANCHESTOR_CITY"
    printf 'ANCHESTOR_THEME=%q\n' "$ANCHESTOR_THEME"
    printf 'ANCHESTOR_FONT=%q\n' "$ANCHESTOR_FONT"
    printf 'ANCHESTOR_STARTUP=%q\n' "$ANCHESTOR_STARTUP"
    printf 'ANCHESTOR_KEYS=%q\n' "$ANCHESTOR_KEYS"
    printf 'ANCHESTOR_PROMPT=%q\n' "${ANCHESTOR_PROMPT:-full}"
    printf 'ANCHESTOR_ART=%q\n' "${ANCHESTOR_ART:-moon}"
    printf 'ANCHESTOR_EXTRA_KEYS=%q\n' "${ANCHESTOR_EXTRA_KEYS:-full}"
    printf 'ANCHESTOR_AUTO_TMUX=%q\n' "${ANCHESTOR_AUTO_TMUX:-off}"
    printf 'ANCHESTOR_CURSOR=%q\n' "${ANCHESTOR_CURSOR:-bar}"
    printf 'ANCHESTOR_BELL=%q\n' "${ANCHESTOR_BELL:-ignore}"
    printf 'ANCHESTOR_SCROLLBACK=%q\n' "${ANCHESTOR_SCROLLBACK:-20000}"
    printf 'ANCHESTOR_ANIMATION=%q\n' "${ANCHESTOR_ANIMATION:-on}"
    printf 'ANCHESTOR_NOTIFICATIONS=%q\n' "${ANCHESTOR_NOTIFICATIONS:-on}"
    printf 'ANCHESTOR_QUOTE=%q\n' "${ANCHESTOR_QUOTE:-on}"
    printf 'ANCHESTOR_XP=%q\n' "${ANCHESTOR_XP:-on}"
    printf 'ANCHESTOR_ACCENT=%q\n' "$ANCHESTOR_ACCENT"
    printf 'ANCHESTOR_BG=%q\n' "$ANCHESTOR_BG"
    printf 'ANCHESTOR_SECONDARY=%q\n' "$ANCHESTOR_SECONDARY"
    printf 'ANCHESTOR_FG=%q\n' "$ANCHESTOR_FG"
  } > "$PROFILE_FILE"
}

palette_for() {
  case "$1" in
    crimson)    PAL_ACCENT=E5484D; PAL_BG=0F0405; PAL_SECONDARY=F5C97B; PAL_FG=F5E9E7 ;;
    bloodmoon)  PAL_ACCENT=FF2E3F; PAL_BG=0A0203; PAL_SECONDARY=FFB347; PAL_FG=F3E2D8 ;;
    void)       PAL_ACCENT=E5484D; PAL_BG=000000; PAL_SECONDARY=F5C97B; PAL_FG=EDE6E4 ;;
    midnight)   PAL_ACCENT=7AA2F7; PAL_BG=070B18; PAL_SECONDARY=E0AF68; PAL_FG=DCE6FF ;;
    catppuccin) PAL_ACCENT=F38BA8; PAL_BG=1E1E2E; PAL_SECONDARY=F9E2AF; PAL_FG=CDD6F4 ;;
    dracula)    PAL_ACCENT=BD93F9; PAL_BG=282A36; PAL_SECONDARY=F1FA8C; PAL_FG=F8F8F2 ;;
    sakura)     PAL_ACCENT=FF8FAB; PAL_BG=140A10; PAL_SECONDARY=FFC2D4; PAL_FG=FCE8EE ;;
    emerald)    PAL_ACCENT=2EE66B; PAL_BG=04120A; PAL_SECONDARY=B6F09C; PAL_FG=E2F5E4 ;;
    amber)      PAL_ACCENT=FFB000; PAL_BG=140D02; PAL_SECONDARY=FFD166; PAL_FG=F7ECD2 ;;
    frost)      PAL_ACCENT=6EE7FF; PAL_BG=06121C; PAL_SECONDARY=A5F3FC; PAL_FG=E6F6FF ;;
    ultraviolet) PAL_ACCENT=B26BFF; PAL_BG=0D0518; PAL_SECONDARY=FF6BFF; PAL_FG=F0E6FF ;;
    *) return 1 ;;
  esac
}

# theme sync: recolour prompt, tmux, btop, lazygit, yazi, atuin,
# fastfetch and the editor to match the terminal theme
sync_theme_palette() {
  palette_for "$1" || return 1
  local files=(
    "$HOME/.config/starship.toml" "$HOME/.tmux.conf"
    "$HOME/.config/btop/themes/crimson-moon.theme"
    "$HOME/.config/lazygit/config.yml" "$HOME/.config/yazi/theme.toml"
    "$HOME/.config/atuin/themes/crimson.toml"
    "$HOME/.config/fastfetch/config.jsonc"
    "$HOME/.config/nvim/colors/crimson-moon.lua"
  )
  local pair old new f
  for pair in "$ANCHESTOR_ACCENT $PAL_ACCENT" "$ANCHESTOR_BG $PAL_BG" \
              "$ANCHESTOR_SECONDARY $PAL_SECONDARY" "$ANCHESTOR_FG $PAL_FG"; do
    old="${pair%% *}"; new="${pair##* }"
    if [ "$old" != "$new" ]; then
      for f in "${files[@]}"; do
        [ -f "$f" ] && sed -i "s/#$old/#$new/gI" "$f" 2>/dev/null
      done
    fi
  done
  ANCHESTOR_ACCENT="$PAL_ACCENT"; ANCHESTOR_BG="$PAL_BG"
  ANCHESTOR_SECONDARY="$PAL_SECONDARY"; ANCHESTOR_FG="$PAL_FG"
  ANCHESTOR_THEME="$1"
  save_profile
  state_load
  case ",$THEMES_TRIED," in
    *",$1,"*) ;;
    *) THEMES_TRIED="${THEMES_TRIED:+$THEMES_TRIED,}$1"; check_achievements; state_save ;;
  esac
}

theme_preview() {
  palette_for "$1" || return 1
  local a="${PAL_ACCENT}" b="${PAL_BG}" s="${PAL_SECONDARY}" fg="${PAL_FG}"
  printf '\n  \033[1m%s\033[0m\n\n' "$1"
  printf '  \033[48;2;%d;%d;%dm      \033[0m accent    #%s\n' \
    "0x${a:0:2}" "0x${a:2:2}" "0x${a:4:2}" "$a"
  printf '  \033[48;2;%d;%d;%dm      \033[0m secondary #%s\n' \
    "0x${s:0:2}" "0x${s:2:2}" "0x${s:4:2}" "$s"
  printf '  \033[48;2;%d;%d;%dm      \033[0m background #%s\n' \
    "0x${b:0:2}" "0x${b:2:2}" "0x${b:4:2}" "$b"
  printf '  \033[48;2;%d;%d;%dm      \033[0m foreground #%s\n\n' \
    "0x${fg:0:2}" "0x${fg:2:2}" "0x${fg:4:2}" "$fg"
  printf '  \033[38;2;%d;%d;%dm☾ %s\033[0m \033[2m· anchestor\033[0m\n' \
    "0x${a:0:2}" "0x${a:2:2}" "0x${a:4:2}" "$ANCHESTOR_NAME"
}

pick_theme() {
  if command -v fzf >/dev/null 2>&1; then
    local choice
    choice="$(printf '%s\n' crimson bloodmoon void midnight catppuccin dracula sakura emerald amber frost ultraviolet | \
      fzf --prompt='☾ theme ' --height 60% --layout=reverse --border=rounded \
          --header="current: $ANCHESTOR_THEME" \
          --preview 'anchestor __theme_preview {}' --preview-window=right:55%)"
    [ -n "$choice" ] && write_theme "$choice"
  else
    echo "Themes: crimson bloodmoon void midnight catppuccin dracula sakura emerald amber frost ultraviolet"
    echo "Usage: anchestor theme <name>"
  fi
}

pick_font() {
  if command -v fzf >/dev/null 2>&1; then
    local choice
    choice="$(printf '%s\n' jetbrains fira cascadia hack victor iosevka ubuntu space | \
      fzf --prompt='☾ font ' --height 40% --layout=reverse --border=rounded \
          --header="current: $ANCHESTOR_FONT")"
    [ -n "$choice" ] && set_font "$choice"
  else
    echo "Fonts: jetbrains fira cascadia hack victor iosevka ubuntu space"
    echo "Usage: anchestor font <name>"
  fi
}

greeting() {
  local hour
  hour="$(date +%H)"
  hour=$((10#$hour))
  if [ "$hour" -lt 5 ]; then echo "Burning the midnight oil"
  elif [ "$hour" -lt 12 ]; then echo "Good morning"
  elif [ "$hour" -lt 17 ]; then echo "Good afternoon"
  elif [ "$hour" -lt 21 ]; then echo "Good evening"
  else echo "Good night"; fi
}

apply_startup_to_zshrc() {
  [ -f "$HOME/.zshrc" ] || return 0
  local cmd="anchestor banner"
  case "$ANCHESTOR_STARTUP" in
    intro) cmd="anchestor intro" ;;
    minimal) cmd="anchestor banner --minimal" ;;
    silent) cmd=":" ;;
    *) cmd="anchestor banner" ;;
  esac
  sed -i "s|.*# anchestor-startup|  command -v anchestor >/dev/null 2>\&1 \&\& $cmd 2>/dev/null # anchestor-startup|" \
    "$HOME/.zshrc" 2>/dev/null
  local km="bindkey -e"
  [ "$ANCHESTOR_KEYS" = "vi" ] && km="bindkey -v"
  sed -i "s|.*# anchestor-keys|$km # anchestor-keys|" "$HOME/.zshrc" 2>/dev/null
}

setup_wizard() {
  if { exec 3</dev/tty; } 2>/dev/null; then :; else exec 3<&0; fi
  local ans
  ask_one() {
    printf '  \033[1m%s\033[0m \033[2m[%s]\033[0m\n  \033[38;2;245;201;123m➜\033[0m ' "$1" "$2"
    IFS= read -r -u 3 ans || ans=""
    ANS="${ans:-$2}"
  }
  printf '\n  %b☾ Anchestor setup%b %b— Enter keeps current%b\n\n' "$R" "$X" "$D" "$X"
  ask_one "What's your name?" "$ANCHESTOR_NAME"
  ANCHESTOR_NAME="$(printf '%s' "$ANS" | tr -cd 'A-Za-z0-9 ._-')"
  ANCHESTOR_NAME="${ANCHESTOR_NAME:0:24}"
  [ -z "$ANCHESTOR_NAME" ] && ANCHESTOR_NAME="Ash"
  ask_one "GitHub username?" "$ANCHESTOR_GITHUB"
  ANCHESTOR_GITHUB="$(printf '%s' "$ANS" | tr -cd 'A-Za-z0-9-')"
  ask_one "Your city?" "$ANCHESTOR_CITY"
  ANCHESTOR_CITY="$(printf '%s' "$ANS" | tr -cd 'A-Za-z ._-')"
  ask_one "Theme (11 themes — anchestor theme for previews)" "$ANCHESTOR_THEME"
  case "$ANS" in
    crimson|bloodmoon|void|midnight|catppuccin|dracula|sakura|emerald|amber|frost|ultraviolet) NEW_THEME="$ANS" ;;
    *) NEW_THEME="$ANCHESTOR_THEME" ;;
  esac
  ask_one "Font (jetbrains/fira/cascadia/hack/victor/iosevka/ubuntu/space)" "$ANCHESTOR_FONT"
  case "$ANS" in
    jetbrains|fira|cascadia|hack|victor|iosevka|ubuntu|space) NEW_FONT="$ANS" ;;
    *) NEW_FONT="$ANCHESTOR_FONT" ;;
  esac
  ask_one "Startup (banner/intro/minimal/silent)" "$ANCHESTOR_STARTUP"
  case "$ANS" in
    banner|intro|minimal|silent) ANCHESTOR_STARTUP="$ANS" ;;
  esac
  ask_one "Keybindings (emacs/vi)" "$ANCHESTOR_KEYS"
  case "$ANS" in
    emacs|vi) ANCHESTOR_KEYS="$ANS" ;;
  esac
  ask_one "Prompt (full/compact/minimal)" "${ANCHESTOR_PROMPT:-full}"
  case "$ANS" in full|compact|minimal) ANCHESTOR_PROMPT="$ANS" ;; esac
  ask_one "Banner art (moon/logo/minimal/random)" "${ANCHESTOR_ART:-moon}"
  case "$ANS" in moon|logo|minimal|random) ANCHESTOR_ART="$ANS" ;; esac
  ask_one "Extra keys (full/compact/minimal)" "${ANCHESTOR_EXTRA_KEYS:-full}"
  case "$ANS" in full|compact|minimal) ANCHESTOR_EXTRA_KEYS="$ANS" ;; esac
  ask_one "Auto-tmux on open (on/off)" "${ANCHESTOR_AUTO_TMUX:-off}"
  case "$ANS" in on|off) ANCHESTOR_AUTO_TMUX="$ANS" ;; esac
  exec 3<&-
  save_profile
  apply_startup_to_zshrc
  apply_termux_props
  apply_prompt
  [ "$NEW_THEME" != "$ANCHESTOR_THEME" ] && write_theme "$NEW_THEME"
  [ "$NEW_FONT" != "$ANCHESTOR_FONT" ] && set_font "$NEW_FONT"
  printf '\n  %b✓ Anchestor is yours, %s.%b Restart Termux to feel it.\n\n' "$GRN" "$ANCHESTOR_NAME" "$X"
  banner --minimal
}

rename_user() {
  local new_name="$*"
  if [ -z "$new_name" ]; then
    printf '  New name: '
    IFS= read -r new_name || new_name=""
  fi
  new_name="$(printf '%s' "$new_name" | tr -cd 'A-Za-z0-9 ._-')"
  new_name="${new_name:0:24}"
  [ -z "$new_name" ] && { echo "Name unchanged."; return 1; }
  ANCHESTOR_NAME="$new_name"
  save_profile
  printf '  %b✓ Terminal now belongs to %s%b\n' "$GRN" "$ANCHESTOR_NAME" "$X"
  banner --minimal
}

show_profile() {
  printf '\n  %b☾ %s%b\n' "$R" "$ANCHESTOR_NAME" "$X"
  [ -n "$ANCHESTOR_GITHUB" ] && printf '    GitHub   @%s\n' "$ANCHESTOR_GITHUB"
  printf '    City     %s\n' "$ANCHESTOR_CITY"
  printf '    Theme    %s\n' "$ANCHESTOR_THEME"
  printf '    Font     %s\n' "$ANCHESTOR_FONT"
  printf '    Startup  %s\n' "$ANCHESTOR_STARTUP"
  printf '    Keys     %s\n' "$ANCHESTOR_KEYS"
  printf '    Prompt   %s · Art %s · ExtraKeys %s\n' \
    "${ANCHESTOR_PROMPT:-full}" "${ANCHESTOR_ART:-moon}" "${ANCHESTOR_EXTRA_KEYS:-full}"
  state_load
  printf '    Level    %s — %s · %s XP · %s day streak\n\n' \
    "$(level_for_xp "$XP")" "$(level_title "$(level_for_xp "$XP")")" "$XP" "$STREAK"
}

menu() {
  local actions=(
    "☾  Intro — cinematic banner|intro"
    "◐ Theme picker — live preview|theme"
    "Aa Font picker|font"
    "➜ Project launcher|project"
    "▦ Tmux sessions|session"
    "⌕ Live grep → editor|grep"
    "✓ Todo list|todo"
    "✎  Notes|notes"
    "◷  Focus timer (25m)|focus 25"
    "▥ System dashboard|sys"
    "☁  Weather + moon|weather"
    "⚿ SSH hosts|ssh"
    "✚ Doctor — check everything|doctor"
    "⚒ Doctor --fix — repair missing pieces|doctor --fix"
    "♺ Cleaner — caches + sizes|clean"
    "⤓ Backup configs|backup"
    "↺  Restore backup|restore"
    "⚙  Settings center — every dial|settings"
    "✦ Stats — level, streak, achievements|stats"
    "◷  Clock — big digits|clock"
    "▦ Calendar + quote|calendar"
    "☾ Moon phase|moon"
    "✦ Starfield|stars"
    "➜ New project — scaffold|new"
    "⌨  Alias manager|alias"
    "⎇ Smart commit|commit"
    "⤓ Serve folder + QR|serve"
    "⚙  Setup wizard|setup"
    "⌨  Keys cheat sheet|keys"
    "☂  Crimson rain|matrix"
    "↑  Update everything|update"
  )
  local choice cmd
  if command -v fzf >/dev/null 2>&1; then
    choice="$(printf '%s\n' "${actions[@]}" | cut -d'|' -f1 | \
      fzf --prompt='☾ anchestor ' --height 70% --layout=reverse --border=rounded \
          --header="$(greeting), $ANCHESTOR_NAME · Lv$(state_load; level_for_xp "$XP") · theme $ANCHESTOR_THEME · $ANCHESTOR_FONT")"
    [ -z "$choice" ] && return 0
    local line
    for line in "${actions[@]}"; do
      if [ "${line%%|*}" = "$choice" ]; then cmd="${line##*|}"; break; fi
    done
  else
    printf '\n  %b☾ Anchestor menu%b — %s, %s\n\n' "$R" "$X" "$(greeting)" "$ANCHESTOR_NAME"
    local i=1 line
    for line in "${actions[@]}"; do
      printf '    %2s) %s\n' "$i" "${line%%|*}"
      i=$((i + 1))
    done
    printf '\n  Pick a number: '
    local num
    IFS= read -r num || num=""
    case "$num" in ''|*[!0-9]*) return 0 ;; esac
    [ "$num" -ge 1 ] && [ "$num" -le "${#actions[@]}" ] || return 0
    cmd="${actions[$((num - 1))]##*|}"
  fi
  [ -n "${cmd:-}" ] && eval "anchestor $cmd"
}

project_launcher() {
  command -v fzf >/dev/null 2>&1 || { echo "Need fzf: pkg install fzf"; return 1; }
  mkdir -p "$HOME/projects"
  local dirs dir name
  dirs="$(
    {
      find "$HOME/projects" -mindepth 1 -maxdepth 1 -type d 2>/dev/null
      find "$HOME" -mindepth 1 -maxdepth 2 -type d -name .git 2>/dev/null | sed 's|/\.git$||'
    } | sort -u
  )"
  if [ -z "$dirs" ]; then
    echo "No projects yet. Put folders in ~/projects and they appear here."
    return 0
  fi
  dir="$(printf '%s\n' "$dirs" | fzf --prompt='☾ project ' --height 70% \
    --layout=reverse --border=rounded \
    --header="$ANCHESTOR_NAME's projects — Enter opens editor + terminal + git" \
    --preview 'echo "⎇ $(git -C {} branch --show-current 2>/dev/null)"; git -C {} status -sb 2>/dev/null | head -5; echo; eza --tree --level=2 --icons=auto --color=always {} 2>/dev/null | head -30' \
    --preview-window=right:55%)"
  [ -z "$dir" ] && return 0
  name="$(basename "$dir" | tr '. ' '__')"
  if command -v tmux >/dev/null 2>&1; then
    if ! tmux has-session -t "$name" 2>/dev/null; then
      tmux new-session -d -s "$name" -c "$dir" -n editor
      tmux split-window -h -p 32 -t "$name:editor" -c "$dir"
      tmux send-keys -t "$name:editor.1" "nvim" Enter
      tmux new-window -t "$name" -n git -c "$dir" "lazygit"
      tmux new-window -t "$name" -n shell -c "$dir"
      tmux select-window -t "$name:editor"
      tmux select-pane -t "$name:editor.1"
    fi
    if [ -n "${TMUX:-}" ]; then
      tmux switch-client -t "$name"
    else
      tmux attach-session -t "$name"
    fi
  else
    cd "$dir" && nvim
  fi
}

session_manager() {
  command -v tmux >/dev/null 2>&1 || { echo "Need tmux: pkg install tmux"; return 1; }
  local sessions choice
  sessions="$(tmux list-sessions -F '#{session_name} · #{session_windows} windows · #{?session_attached,attached,detached}' 2>/dev/null)"
  if [ -z "$sessions" ]; then
    echo "No tmux sessions. Start one: anchestor project"
    return 0
  fi
  if [ "${1:-}" = "kill" ]; then
    choice="$(printf '%s\n' "$sessions" | fzf --prompt='☾ kill session ' --height 50% \
      --layout=reverse --border=rounded | cut -d' ' -f1)"
    [ -n "$choice" ] && tmux kill-session -t "$choice" && echo "Killed: $choice"
    return 0
  fi
  choice="$(printf '%s\n' "$sessions" | fzf --prompt='☾ session ' --height 50% \
    --layout=reverse --border=rounded | cut -d' ' -f1)"
  [ -z "$choice" ] && return 0
  if [ -n "${TMUX:-}" ]; then tmux switch-client -t "$choice";
  else tmux attach-session -t "$choice"; fi
}

ssh_picker() {
  local hosts choice
  hosts="$(grep -iE '^[[:space:]]*Host[[:space:]]+' "$HOME/.ssh/config" 2>/dev/null | \
    awk '{for (i=2;i<=NF;i++) if ($i !~ /[*?]/) print $i}' | sort -u)"
  if [ -z "$hosts" ]; then
    echo "No hosts in ~/.ssh/config yet."
    echo "Add one, then anchestor ssh picks it from a menu."
    return 0
  fi
  choice="$(printf '%s\n' "$hosts" | fzf --prompt='☾ ssh ' --height 50% \
    --layout=reverse --border=rounded --header="$ANCHESTOR_NAME's servers")"
  [ -n "$choice" ] && ssh "$choice"
}

live_grep() {
  command -v rg >/dev/null 2>&1 && command -v fzf >/dev/null 2>&1 || {
    echo "Need ripgrep + fzf"; return 1; }
  local query="${*:-}" selection file line
  selection="$(rg --line-number --no-heading --color=always --hidden \
      --glob '!.git/*' --glob '!node_modules/*' "${query:-.}" 2>/dev/null | \
    fzf --ansi --prompt='☾ grep ' --height 80% --layout=reverse --border=rounded \
      --delimiter ':' \
      --preview 'bat --color=always --style=numbers --highlight-line {2} --line-range {2}:+30 {1} 2>/dev/null' \
      --preview-window=right:60%:+{2}-5)"
  [ -z "$selection" ] && return 0
  file="$(printf '%s' "$selection" | cut -d: -f1)"
  line="$(printf '%s' "$selection" | cut -d: -f2)"
  nvim "+$line" "$file"
}

todo_cmd() {
  mkdir -p "$(dirname "$TODO_FILE")"
  touch "$TODO_FILE"
  case "${1:-list}" in
    add)
      shift
      [ -z "${*:-}" ] && { echo "Usage: anchestor todo add <text>"; return 1; }
      printf '[ ] %s\n' "$*" >> "$TODO_FILE"
      printf '  %b✓ added:%b %s\n' "$GRN" "$X" "$*" ;;
    done)
      local target="${2:-}" tmp
      if [ -z "$target" ] && command -v fzf >/dev/null 2>&1; then
        target="$(grep -n '^\[ \]' "$TODO_FILE" | \
          fzf --prompt='☾ done ' --height 50% --layout=reverse --border=rounded | cut -d: -f1)"
      fi
      case "$target" in ''|*[!0-9]*) echo "Usage: anchestor todo done <number>"; return 1 ;; esac
      tmp="$(mktemp)"
      awk -v n="$target" 'NR==n{sub(/^\[ \]/,"[x]")} {print}' "$TODO_FILE" > "$tmp" && mv "$tmp" "$TODO_FILE"
      printf '  %b✓ done, %s.%b\n' "$GRN" "$ANCHESTOR_NAME" "$X"
      state_load; TODOS_DONE=$((TODOS_DONE + 1)); state_save; xp_add 10 ;;
    clear)
      local tmp; tmp="$(mktemp)"
      grep -v '^\[x\]' "$TODO_FILE" > "$tmp" || true
      mv "$tmp" "$TODO_FILE"
      echo "Cleared completed todos." ;;
    *)
      printf '\n  %b☾ %s'\''s todos%b\n\n' "$R" "$ANCHESTOR_NAME" "$X"
      if [ -s "$TODO_FILE" ]; then
        local i=1 line
        while IFS= read -r line; do
          case "$line" in
            '[x]'*) printf '    %2s. %b%s%b\n' "$i" "$D" "$line" "$X" ;;
            *)      printf '    %2s. %s\n' "$i" "$line" ;;
          esac
          i=$((i + 1))
        done < "$TODO_FILE"
      else
        printf '    Nothing yet. anchestor todo add <text>\n'
      fi
      printf '\n' ;;
  esac
}

note_cmd() {
  mkdir -p "$HOME/notes"
  local name="${1:-$(date +%Y-%m-%d)}"
  name="$(printf '%s' "$name" | tr -cd 'A-Za-z0-9._-')"
  nvim "$HOME/notes/$name.md"
}

notes_picker() {
  mkdir -p "$HOME/notes"
  local file
  file="$(find "$HOME/notes" -type f -name '*.md' 2>/dev/null | sort -r | \
    fzf --prompt='☾ notes ' --height 70% --layout=reverse --border=rounded \
      --preview 'bat --color=always --style=plain {} 2>/dev/null || cat {}' \
      --preview-window=right:60%)"
  [ -n "$file" ] && nvim "$file"
}

focus_timer() {
  local minutes="${1:-25}" label="${2:-focus}"
  case "$minutes" in ''|*[!0-9]*) minutes=25 ;; esac
  local total=$((minutes * 60)) elapsed=0 width=30
  printf '\n  %b☾ Focus, %s%b — %s · %s min · Ctrl-C to stop\n\n' \
    "$R" "$ANCHESTOR_NAME" "$X" "$label" "$minutes"
  trap 'printf "\n  Focus cancelled.\n"; return 130' INT
  while [ "$elapsed" -lt "$total" ]; do
    local remain=$((total - elapsed))
    local filled=$((elapsed * width / total))
    local bar="" i
    for ((i = 0; i < width; i++)); do
      if [ "$i" -lt "$filled" ]; then bar="${bar}█"; else bar="${bar}░"; fi
    done
    printf '\r  \033[38;2;229;72;77m%s\033[0m %02d:%02d left ' \
      "$bar" $((remain / 60)) $((remain % 60))
    sleep 1
    elapsed=$((elapsed + 1))
  done
  trap - INT
  printf '\r  \033[38;5;114m%s\033[0m done — %s min of %s. Well done, %s.\n\n' \
    "$(printf '█%.0s' $(seq 1 $width))" "$minutes" "$label" "$ANCHESTOR_NAME"
  state_load; FOCUS_MINUTES=$((FOCUS_MINUTES + minutes)); state_save
  xp_add $((minutes * 2))
  command -v termux-vibrate >/dev/null 2>&1 && termux-vibrate -d 400 2>/dev/null
  command -v termux-notification >/dev/null 2>&1 && \
    termux-notification --title "Anchestor focus done" \
      --content "$minutes min of $label complete, $ANCHESTOR_NAME" 2>/dev/null
  printf '\a'
}

sys_dashboard() {
  local key=""
  while true; do
    clear 2>/dev/null
    printf '\n  %b☾ ANCHESTOR SYS%b %b· %s · %s%b\n\n' \
      "$R" "$X" "$D" "$ANCHESTOR_NAME" "$(date '+%a %d %b %H:%M:%S')" "$X"
    printf '  %bMemory%b\n' "$G" "$X"
    free -h 2>/dev/null | sed 's/^/    /'
    printf '\n  %bStorage%b\n' "$G" "$X"
    df -h "$HOME" 2>/dev/null | tail -1 | \
      awk '{printf "    used %s / %s (%s)\n", $3, $2, $5}'
    printf '\n  %bLoad%b  %s\n' "$G" "$X" "$(cut -d' ' -f1-3 /proc/loadavg 2>/dev/null)"
    if command -v termux-battery-status >/dev/null 2>&1; then
      local batt
      batt="$(timeout 2 termux-battery-status 2>/dev/null | \
        grep -o '"percentage": [0-9]*' | grep -o '[0-9]*')"
      [ -n "$batt" ] && printf '  %bBattery%b  %s%%\n' "$G" "$X" "$batt"
    fi
    printf '\n  %bTop processes%b\n' "$G" "$X"
    ps -eo pid,comm,%cpu,%mem --sort=-%cpu 2>/dev/null | head -9 | sed 's/^/    /'
    printf '\n  %bq to quit · refreshes every 2s%b' "$D" "$X"
    IFS= read -r -s -n 1 -t 2 key || key=""
    [ "$key" = "q" ] && break
  done
  printf '\n'
}

cleaner() {
  printf '\n  %b☾ Anchestor cleaner%b\n\n' "$R" "$X"
  local targets=(
    "$HOME/.cache" "$HOME/.local/share/nvim/shada"
    "$HOME/.zcompdump" "$PREFIX/var/cache/apt/archives"
  )
  local t
  for t in "${targets[@]}"; do
    [ -e "$t" ] && printf '    %-45s %s\n' "${t/#$HOME/\~}" "$(du -sh "$t" 2>/dev/null | cut -f1)"
  done
  printf '\n  Clear these caches? [y/N] '
  local ans
  IFS= read -r ans || ans=""
  case "$ans" in
    y|Y|yes)
      rm -rf "$HOME/.cache"/* 2>/dev/null
      rm -f "$HOME/.zcompdump" 2>/dev/null
      command -v pkg >/dev/null 2>&1 && pkg clean >/dev/null 2>&1
      printf '  %b✓ Clean, %s.%b\n\n' "$GRN" "$ANCHESTOR_NAME" "$X" ;;
    *) printf '  Nothing touched.\n\n' ;;
  esac
}

backup_configs() {
  local dest_dir="$HOME/storage/downloads"
  [ -d "$dest_dir" ] || dest_dir="$HOME"
  local dest="$dest_dir/anchestor-backup-$(date +%Y%m%d-%H%M%S).tar.gz"
  local items=() item
  for item in .config/anchestor .config/nvim .config/starship.toml \
              .config/fastfetch .config/atuin .config/yazi .config/btop \
              .config/lazygit .config/bat .termux .zshrc .zshrc.local \
              .tmux.conf .gitconfig; do
    [ -e "$HOME/$item" ] && items+=("$item")
  done
  if tar czf "$dest" -C "$HOME" "${items[@]}" 2>/dev/null; then
    printf '  %b✓ Backup saved:%b %s (%s)\n' "$GRN" "$X" "$dest" \
      "$(du -h "$dest" | cut -f1)"
    state_load; LAST_BACKUP_DAY="$(date +%F)"; state_save; xp_add 5
  else
    echo "Backup failed."
    return 1
  fi
}

restore_configs() {
  local search_dir="$HOME/storage/downloads"
  [ -d "$search_dir" ] || search_dir="$HOME"
  local file
  file="$(find "$search_dir" -maxdepth 1 -name 'anchestor-backup-*.tar.gz' 2>/dev/null | \
    sort -r | fzf --prompt='☾ restore ' --height 50% --layout=reverse --border=rounded)"
  [ -z "$file" ] && { echo "No backup chosen."; return 0; }
  printf '  Restore %s over current configs? [y/N] ' "$(basename "$file")"
  local ans
  IFS= read -r ans || ans=""
  case "$ans" in
    y|Y|yes)
      tar xzf "$file" -C "$HOME" && \
        command -v termux-reload-settings >/dev/null 2>&1 && termux-reload-settings
      printf '  %b✓ Restored. Restart Termux.%b\n' "$GRN" "$X" ;;
    *) echo "  Nothing touched." ;;
  esac
}

weather_cmd() {
  local city="${ANCHESTOR_CITY:-Rangpur}"
  printf '\n  %b☾ %s%b\n' "$R" "$city" "$X"
  curl -s --max-time 8 "wttr.in/${city}?format=  %c %C · %t (feels %f) · humidity %h · wind %w\n" \
    || echo "  Weather unavailable (connection?)"
  curl -s --max-time 8 "wttr.in/${city}?format=  Moon: %m %M · Sunrise %S · Sunset %s\n"
  printf '\n'
}

doctor_fix() {
  printf '\n  %b☾ anchestor doctor --fix%b — repairing, %s\n\n' "$R" "$X" "$ANCHESTOR_NAME"
  local pair cmd pkg_name
  for pair in "zsh zsh" "starship starship" "fzf fzf" "zoxide zoxide" \
              "eza eza" "bat bat" "atuin atuin" "nvim neovim" \
              "lazygit lazygit" "yazi yazi" "btop btop" "delta git-delta" \
              "tmux tmux" "rg ripgrep" "fd fd" "fastfetch fastfetch" \
              "glow glow" "cmatrix cmatrix" "direnv direnv" "jq jq"; do
    cmd="${pair%% *}"; pkg_name="${pair##* }"
    if ! command -v "$cmd" >/dev/null 2>&1; then
      printf '  installing %s...\n' "$pkg_name"
      pkg install -y "$pkg_name" >/dev/null 2>&1 \
        && printf '  %b✓%b %s\n' "$GRN" "$X" "$pkg_name" \
        || printf '  \033[38;5;221m!%b %s failed\n' "$X" "$pkg_name"
    fi
  done
  mkdir -p "$HOME/.zsh" "$HOME/.tmux/plugins" "$HOME/projects" "$HOME/notes"
  local repo name
  for repo in zsh-users/zsh-autosuggestions zsh-users/zsh-syntax-highlighting \
              zsh-users/zsh-completions zsh-users/zsh-history-substring-search \
              Aloxaf/fzf-tab; do
    name="$(basename "$repo")"
    [ -d "$HOME/.zsh/$name" ] || \
      git clone --depth 1 -q "https://github.com/$repo" "$HOME/.zsh/$name" 2>/dev/null
  done
  for repo in tmux-plugins/tmux-resurrect tmux-plugins/tmux-continuum tmux-plugins/tmux-yank; do
    name="$(basename "$repo")"
    [ -d "$HOME/.tmux/plugins/$name" ] || \
      git clone --depth 1 -q "https://github.com/$repo" "$HOME/.tmux/plugins/$name" 2>/dev/null
  done
  [ -f "$HOME/.termux/font.ttf" ] || set_font "$ANCHESTOR_FONT"
  doctor
}


# ============================================================
#  GODLY layer — settings center, XP/levels/streak/achievements,
#  banner art, clock/calendar/moon/stars, project scaffolder,
#  aliases, smart commit, serve+QR, music, export/import
# ============================================================
ANCHESTOR_VERSION="5.0 GODLY"
STATE_FILE="$HOME/.config/anchestor/state"
XP=0; COMMANDS_RUN=0; STREAK=0; LAST_DAY=""; FOCUS_MINUTES=0
TODOS_DONE=0; ACHIEVEMENTS=""; THEMES_TRIED=""; LAST_BACKUP_DAY=""

state_load() {
  [ -f "$STATE_FILE" ] && . "$STATE_FILE" 2>/dev/null
  XP="${XP:-0}"; COMMANDS_RUN="${COMMANDS_RUN:-0}"; STREAK="${STREAK:-0}"
  FOCUS_MINUTES="${FOCUS_MINUTES:-0}"; TODOS_DONE="${TODOS_DONE:-0}"
}
state_save() {
  mkdir -p "$HOME/.config/anchestor"
  {
    printf 'XP=%q\n' "$XP"
    printf 'COMMANDS_RUN=%q\n' "$COMMANDS_RUN"
    printf 'STREAK=%q\n' "$STREAK"
    printf 'LAST_DAY=%q\n' "$LAST_DAY"
    printf 'FOCUS_MINUTES=%q\n' "$FOCUS_MINUTES"
    printf 'TODOS_DONE=%q\n' "$TODOS_DONE"
    printf 'ACHIEVEMENTS=%q\n' "$ACHIEVEMENTS"
    printf 'THEMES_TRIED=%q\n' "$THEMES_TRIED"
    printf 'LAST_BACKUP_DAY=%q\n' "$LAST_BACKUP_DAY"
  } > "$STATE_FILE"
}
level_for_xp() {
  local xp="${1:-0}" lvl=1
  while [ "$xp" -ge $((50 * lvl * lvl)) ]; do lvl=$((lvl + 1)); done
  echo "$lvl"
}
level_title() {
  case "$1" in
    1) echo "Newbie" ;; 2) echo "Wanderer" ;; 3) echo "Moonwalker" ;;
    4) echo "Night Owl" ;; 5) echo "Crimson Adept" ;; 6) echo "Shadow Coder" ;;
    7) echo "Moon Knight" ;; 8) echo "Eclipse" ;; 9) echo "Shattered Moon" ;;
    10) echo "Anchestor Prime" ;; 11) echo "Voidwalker" ;; 12) echo "Godly" ;;
    13) echo "Beyond Godly" ;; 14) echo "MAXIMUM" ;; *) echo "MAXIMUM+" ;;
  esac
}
xp_bar() {
  local xp="${1:-0}" width="${2:-20}" lvl cur next filled bar="" i
  lvl="$(level_for_xp "$xp")"
  cur=$((50 * (lvl - 1) * (lvl - 1)))
  next=$((50 * lvl * lvl))
  filled=$(( (xp - cur) * width / (next - cur) ))
  for ((i = 0; i < width; i++)); do
    if [ "$i" -lt "$filled" ]; then bar="${bar}█"; else bar="${bar}░"; fi
  done
  printf '%s' "$bar"
}
unlock() {
  # unlock <id> <name>
  case ",$ACHIEVEMENTS," in
    *",$1,"*) return 0 ;;
  esac
  ACHIEVEMENTS="${ACHIEVEMENTS:+$ACHIEVEMENTS,}$1"
  XP=$((XP + 50))
  printf '\n  %b✦ ACHIEVEMENT UNLOCKED%b %b%s%b %b+50 XP%b\n' \
    "$G" "$X" "$B" "$2" "$X" "$D" "$X"
  if [ "${ANCHESTOR_NOTIFICATIONS:-on}" = "on" ] && \
     command -v termux-notification >/dev/null 2>&1; then
    termux-notification --title "Anchestor achievement" \
      --content "$2 unlocked, $ANCHESTOR_NAME" >/dev/null 2>&1 &
  fi
}
check_achievements() {
  [ "$COMMANDS_RUN" -ge 10 ] && unlock first_steps "First Steps — 10 commands"
  [ "$COMMANDS_RUN" -ge 100 ] && unlock centurion "Centurion — 100 commands"
  [ "$COMMANDS_RUN" -ge 1000 ] && unlock thousand "Thousand Blades — 1000 commands"
  [ "$COMMANDS_RUN" -ge 10000 ] && unlock ten_k "MAXIMUM Grind — 10000 commands"
  [ "$STREAK" -ge 3 ] && unlock streak3 "Warming Up — 3 day streak"
  [ "$STREAK" -ge 7 ] && unlock streak7 "Unbroken — 7 day streak"
  [ "$STREAK" -ge 30 ] && unlock streak30 "Eternal Moon — 30 day streak"
  [ "$FOCUS_MINUTES" -ge 25 ] && unlock focus_first "Deep Work — first focus session"
  [ "$FOCUS_MINUTES" -ge 500 ] && unlock focus_500 "Monk Mode — 500 focus minutes"
  [ "$TODOS_DONE" -ge 10 ] && unlock todo10 "Getting Things Done — 10 todos"
  [ "$TODOS_DONE" -ge 50 ] && unlock todo50 "Todo Slayer — 50 todos"
  local theme_count=0
  [ -n "$THEMES_TRIED" ] && theme_count="$(printf '%s' "$THEMES_TRIED" | tr ',' '\n' | wc -l | tr -d ' ')"
  [ "$theme_count" -ge 5 ] && unlock theme_hopper "Chameleon — tried 5 themes"
  [ "$theme_count" -ge 11 ] && unlock theme_all "Every Moon — tried all 11 themes"
  local hour; hour=$((10#$(date +%H)))
  [ "$hour" -lt 4 ] && unlock night_owl "Night Owl — coding past midnight"
}
xp_add() {
  [ "${ANCHESTOR_XP:-on}" = "on" ] || return 0
  state_load
  local before; before="$(level_for_xp "$XP")"
  XP=$((XP + ${1:-1}))
  check_achievements
  local after; after="$(level_for_xp "$XP")"
  state_save
  if [ "$after" -gt "$before" ]; then
    printf '\n  %b☾ LEVEL UP, %s!%b Level %s — %s\n\n' \
      "$G" "$ANCHESTOR_NAME" "$X" "$after" "$(level_title "$after")"
    command -v termux-vibrate >/dev/null 2>&1 && termux-vibrate -d 200 2>/dev/null
  fi
}
touch_streak() {
  state_load
  local today yesterday
  today="$(date +%F)"
  yesterday="$(date -d yesterday +%F 2>/dev/null || date -v-1d +%F 2>/dev/null || echo "")"
  if [ "$LAST_DAY" != "$today" ]; then
    if [ "$LAST_DAY" = "$yesterday" ]; then
      STREAK=$((STREAK + 1))
    else
      STREAK=1
    fi
    LAST_DAY="$today"
    XP=$((XP + 25))
    check_achievements
    state_save
  fi
}
battery_pct() {
  command -v termux-battery-status >/dev/null 2>&1 || return 1
  timeout 2 termux-battery-status 2>/dev/null | \
    grep -o '"percentage": [0-9]*' | grep -o '[0-9]*' | head -1
}
bar_pct() {
  # bar_pct <percent> <width>
  local pct="${1:-0}" width="${2:-16}" filled bar="" i
  case "$pct" in ''|*[!0-9]*) pct=0 ;; esac
  [ "$pct" -gt 100 ] && pct=100
  filled=$((pct * width / 100))
  for ((i = 0; i < width; i++)); do
    if [ "$i" -lt "$filled" ]; then bar="${bar}█"; else bar="${bar}░"; fi
  done
  printf '%s' "$bar"
}
quote_of_day() {
  local quotes=(
    "Ship it. Perfect is the enemy of deployed."
    "The moon does not ask permission to rise."
    "Read the error. The error is the documentation."
    "Small commits, big moons."
    "Discipline beats motivation on the days motivation sleeps in."
    "Your future self is watching you right now through memories."
    "Make it work, make it right, make it beautiful — in that order."
    "Every expert was once a beginner who refused to quit."
    "Code like the next person to read it is you at 3am."
    "Consistency is a superpower disguised as boring."
    "The terminal rewards the curious."
    "Break it, learn it, rebuild it better."
    "Focus is saying no to a hundred good ideas."
    "Debugging is just detective work with stack traces."
    "Own your tools and they will never own you."
    "One more commit. Then sleep. Probably."
    "Shattered moons still shine."
    "Write the README you wish existed."
    "Slow is smooth, smooth is fast."
    "The best time to start was yesterday. Second best: now."
    "Grind in silence, deploy in public."
    "Curiosity compounds like interest."
    "Your setup is your sword. Sharpen it daily."
    "MAXIMUM is a direction, not a destination."
  )
  local idx=$(( 10#$(date +%j) % ${#quotes[@]} ))
  printf '%s' "${quotes[$idx]}"
}

# ----- banner art -----
art_moon() {
  printf '  %b        _.._%b\n' "$G" "$X"
  printf '  %b      .:::::.%b     %b✦%b\n' "$G" "$X" "$D" "$X"
  printf '  %b     ::::::::%b\n' "$R" "$X"
  printf '  %b     ::::::::  %b✦%b\n' "$R" "$D" "$X"
  printf '  %b     %s::::::%s%b\n' "$R" "'" "'" "$X"
  printf '  %b       %s..%s%b   %b☾ shattered, still shining%b\n' "$G" "''" "''" "$X" "$D" "$X"
}
art_logo() {
  if command -v figlet >/dev/null 2>&1; then
    figlet -f small "$ANCHESTOR_NAME" 2>/dev/null | sed 's/^/  /' | head -6
  else
    printf '  '
    gradient "$(printf '%s' "$ANCHESTOR_NAME" | tr '[:lower:]' '[:upper:]' | sed 's/./& /g')"
    printf '\n'
  fi
}
banner_art() {
  case "${ANCHESTOR_ART:-moon}" in
    logo) art_logo ;;
    minimal) printf '  %b☾%b\n' "$R" "$X" ;;
    random)
      case $(( 10#$(date +%j) % 3 )) in
        0) art_moon ;; 1) art_logo ;; *) printf '  %b☾%b\n' "$R" "$X" ;;
      esac ;;
    *) art_moon ;;
  esac
}

# ----- settings center -----
SETTING_KEYS="theme font startup keys prompt art cursor bell extra-keys scrollback animation notifications auto-tmux quote xp"
setting_value() {
  case "$1" in
    theme) echo "$ANCHESTOR_THEME" ;; font) echo "$ANCHESTOR_FONT" ;;
    startup) echo "$ANCHESTOR_STARTUP" ;; keys) echo "$ANCHESTOR_KEYS" ;;
    prompt) echo "${ANCHESTOR_PROMPT:-full}" ;; art) echo "${ANCHESTOR_ART:-moon}" ;;
    cursor) echo "${ANCHESTOR_CURSOR:-bar}" ;; bell) echo "${ANCHESTOR_BELL:-ignore}" ;;
    extra-keys) echo "${ANCHESTOR_EXTRA_KEYS:-full}" ;;
    scrollback) echo "${ANCHESTOR_SCROLLBACK:-20000}" ;;
    animation) echo "${ANCHESTOR_ANIMATION:-on}" ;;
    notifications) echo "${ANCHESTOR_NOTIFICATIONS:-on}" ;;
    auto-tmux) echo "${ANCHESTOR_AUTO_TMUX:-off}" ;;
    quote) echo "${ANCHESTOR_QUOTE:-on}" ;; xp) echo "${ANCHESTOR_XP:-on}" ;;
  esac
}
setting_options() {
  case "$1" in
    theme) echo "crimson bloodmoon void midnight catppuccin dracula sakura emerald amber frost ultraviolet" ;;
    font) echo "jetbrains fira cascadia hack victor iosevka ubuntu space" ;;
    startup) echo "banner intro minimal silent" ;;
    keys) echo "emacs vi" ;;
    prompt) echo "full compact minimal" ;;
    art) echo "moon logo minimal random" ;;
    cursor) echo "bar block underline" ;;
    bell) echo "ignore vibrate beep" ;;
    extra-keys) echo "full compact minimal" ;;
    scrollback) echo "5000 10000 20000 50000 100000" ;;
    animation|notifications|auto-tmux|quote|xp) echo "on off" ;;
  esac
}
apply_termux_props() {
  mkdir -p "$HOME/.termux"
  local keys_line
  case "${ANCHESTOR_EXTRA_KEYS:-full}" in
    compact) keys_line="extra-keys = [['ESC','TAB','CTRL','ALT','LEFT','DOWN','UP','RIGHT']]" ;;
    minimal) keys_line="extra-keys = [['ESC','CTRL','ALT','TAB']]" ;;
    *) keys_line="extra-keys = [['ESC','|','/','HOME','UP','END','PGUP'],['TAB','CTRL','ALT','LEFT','DOWN','RIGHT','PGDN']]" ;;
  esac
  {
    printf '# Anchestor GODLY — %s\n' "$ANCHESTOR_NAME"
    printf '%s\n' "$keys_line"
    printf 'terminal-cursor-style = %s\n' "${ANCHESTOR_CURSOR:-bar}"
    printf 'terminal-cursor-blink-rate = 500\n'
    printf 'terminal-transcript-rows = %s\n' "${ANCHESTOR_SCROLLBACK:-20000}"
    printf 'bell-character = %s\n' "${ANCHESTOR_BELL:-ignore}"
    printf 'use-black-ui = false\n'
  } > "$HOME/.termux/termux.properties"
  command -v termux-reload-settings >/dev/null 2>&1 && termux-reload-settings
}
apply_prompt() {
  mkdir -p "$HOME/.config"
  local a="#${ANCHESTOR_ACCENT}" s="#${ANCHESTOR_SECONDARY}"
  case "${ANCHESTOR_PROMPT:-full}" in
    compact)
      cat > "$HOME/.config/starship.toml" <<EOF2
# Starship compact — Anchestor GODLY
add_newline = false
format = "[\$directory\$git_branch\$git_status](\$style) [➜](bold $a) "
[directory]
style = "bold $s"
format = "[ \$path](\$style) "
truncation_length = 2
truncate_to_repo = true
home_symbol = "⌂"
[git_branch]
symbol = " "
style = "bold #E879A6"
format = "[\$symbol \$branch](\$style) "
[git_status]
style = "#FF6B6F"
format = "([\$all_status\$ahead_behind](\$style) )"
[character]
success_symbol = ""
error_symbol = "[✘](bold #FF3B30) "
EOF2
      ;;
    minimal)
      cat > "$HOME/.config/starship.toml" <<EOF2
# Starship minimal — Anchestor GODLY
add_newline = false
format = "[\$directory](\$style)[☾](bold $a) "
[directory]
style = "$s"
format = "[\$path](\$style) "
truncation_length = 1
home_symbol = "⌂"
[character]
success_symbol = ""
error_symbol = "[✘](bold #FF3B30) "
EOF2
      ;;
    *)
      # full prompt is regenerated by the installer; keep existing file
      [ -f "$HOME/.config/starship.toml" ] || apply_prompt_compact_fallback
      ;;
  esac
}
apply_prompt_compact_fallback() {
  ANCHESTOR_PROMPT="compact" apply_prompt
  ANCHESTOR_PROMPT="full"
}
set_setting() {
  local key="$1" value="$2" options opt valid=0
  options="$(setting_options "$key")"
  [ -z "$options" ] && { echo "Unknown setting: $key"; echo "Settings: $SETTING_KEYS"; return 1; }
  for opt in $options; do [ "$opt" = "$value" ] && valid=1; done
  [ "$valid" = "0" ] && { echo "Invalid value '$value' for $key. Options: $options"; return 1; }
  case "$key" in
    theme) write_theme "$value"; return $? ;;
    font) set_font "$value"; return $? ;;
    startup) ANCHESTOR_STARTUP="$value"; save_profile; apply_startup_to_zshrc ;;
    keys) ANCHESTOR_KEYS="$value"; save_profile; apply_startup_to_zshrc ;;
    prompt) ANCHESTOR_PROMPT="$value"; save_profile; apply_prompt ;;
    art) ANCHESTOR_ART="$value"; save_profile ;;
    cursor) ANCHESTOR_CURSOR="$value"; save_profile; apply_termux_props ;;
    bell) ANCHESTOR_BELL="$value"; save_profile; apply_termux_props ;;
    extra-keys) ANCHESTOR_EXTRA_KEYS="$value"; save_profile; apply_termux_props ;;
    scrollback) ANCHESTOR_SCROLLBACK="$value"; save_profile; apply_termux_props ;;
    animation) ANCHESTOR_ANIMATION="$value"; save_profile ;;
    notifications) ANCHESTOR_NOTIFICATIONS="$value"; save_profile ;;
    auto-tmux) ANCHESTOR_AUTO_TMUX="$value"; save_profile ;;
    quote) ANCHESTOR_QUOTE="$value"; save_profile ;;
    xp) ANCHESTOR_XP="$value"; save_profile ;;
  esac
  printf '  %b✓%b %s = %s\n' "$GRN" "$X" "$key" "$value"
}
settings_list() {
  printf '\n  %b☾ Anchestor settings%b %b· %s%b\n\n' "$R" "$X" "$D" "$ANCHESTOR_NAME" "$X"
  local key
  for key in $SETTING_KEYS; do
    printf '    %-14s %b%s%b %b(%s)%b\n' "$key" "$G" "$(setting_value "$key")" "$X" \
      "$D" "$(setting_options "$key")" "$X"
  done
  printf '\n  Change: anchestor set <key> <value> · or anchestor settings\n\n'
}
settings_menu() {
  while true; do
    local key value
    if command -v fzf >/dev/null 2>&1; then
      key="$(for k in $SETTING_KEYS; do printf '%s = %s\n' "$k" "$(setting_value "$k")"; done | \
        fzf --prompt='☾ settings ' --height 70% --layout=reverse --border=rounded \
            --header="Anchestor settings — $ANCHESTOR_NAME · Esc to exit" | cut -d' ' -f1)"
      [ -z "$key" ] && return 0
      value="$(setting_options "$key" | tr ' ' '\n' | \
        fzf --prompt="☾ $key " --height 50% --layout=reverse --border=rounded \
            --header="current: $(setting_value "$key")")"
      [ -n "$value" ] && set_setting "$key" "$value"
    else
      settings_list
      printf '  Setting to change (blank to exit): '
      IFS= read -r key || key=""
      [ -z "$key" ] && return 0
      printf '  Options: %s\n  New value: ' "$(setting_options "$key")"
      IFS= read -r value || value=""
      [ -n "$value" ] && set_setting "$key" "$value"
    fi
  done
}

# ----- stats / achievements -----
stats_cmd() {
  touch_streak
  state_load
  local lvl; lvl="$(level_for_xp "$XP")"
  printf '\n  %b☾ %s%b %b· Level %s — %s%b\n\n' \
    "$R" "$ANCHESTOR_NAME" "$X" "$G" "$lvl" "$(level_title "$lvl")" "$X"
  printf '    XP         %b%s%b %s XP\n' "$R" "$(xp_bar "$XP" 24)" "$X" "$XP"
  printf '    Streak     %s day(s)\n' "$STREAK"
  printf '    Commands   %s\n' "$COMMANDS_RUN"
  printf '    Focus      %s minutes\n' "$FOCUS_MINUTES"
  printf '    Todos done %s\n' "$TODOS_DONE"
  printf '\n  %bAchievements%b\n' "$G" "$X"
  local defs=(
    "first_steps|First Steps|10 commands" "centurion|Centurion|100 commands"
    "thousand|Thousand Blades|1000 commands" "ten_k|MAXIMUM Grind|10000 commands"
    "streak3|Warming Up|3 day streak" "streak7|Unbroken|7 day streak"
    "streak30|Eternal Moon|30 day streak" "focus_first|Deep Work|25 focus minutes"
    "focus_500|Monk Mode|500 focus minutes" "todo10|Getting Things Done|10 todos"
    "todo50|Todo Slayer|50 todos" "theme_hopper|Chameleon|try 5 themes"
    "theme_all|Every Moon|try all 11 themes" "night_owl|Night Owl|code past midnight"
  )
  local def id name desc
  for def in "${defs[@]}"; do
    id="${def%%|*}"; name="$(printf '%s' "$def" | cut -d'|' -f2)"; desc="${def##*|}"
    case ",$ACHIEVEMENTS," in
      *",$id,"*) printf '    %b✦%b %-22s %b%s%b\n' "$G" "$X" "$name" "$D" "$desc" "$X" ;;
      *) printf '    %b·%b %-22s %b%s%b\n' "$D" "$X" "$name" "$D" "$desc" "$X" ;;
    esac
  done
  printf '\n'
}

# ----- clock / calendar / moon / stars -----
clock_cmd() {
  local glyphs=(
    " ### |#   #|#   #|#   #| ### "
    "  #  | ##  |  #  |  #  |#####"
    " ### |#   #|   ##|  #  |#####"
    " ### |#   #|  ## |#   #| ### "
    "   # |  ## | # # |#####|   # "
    "#####|#    |#### |    #|#### "
    " ### |#    |#### |#   #| ### "
    "#####|    #|   # |  #  |  #  "
    " ### |#   #| ### |#   #| ### "
    " ### |#   #| ####|    #| ### "
  )
  draw_clock() {
    local t row d out glyph
    t="$(date +%H%M%S)"
    printf '\n  %b☾ %s%b %b· %s%b\n\n' "$R" "$ANCHESTOR_NAME" "$X" "$D" "$(date '+%a %d %b %Y')" "$X"
    for row in 0 1 2 3 4; do
      out=""
      local pos
      for pos in 0 1 2 3 4 5; do
        d="${t:$pos:1}"
        glyph="$(printf '%s' "${glyphs[$d]}" | cut -d'|' -f$((row + 1)))"
        out="${out}${glyph} "
        if [ "$pos" = "1" ] || [ "$pos" = "3" ]; then
          case "$row" in 1|3) out="${out} # " ;; *) out="${out}   " ;; esac
        fi
      done
      printf '  %b%s%b\n' "$R" "${out//#/█}" "$X"
    done
    printf '\n'
  }
  if [ "${1:-}" = "--once" ]; then draw_clock; return 0; fi
  printf '  %bCtrl-C to exit%b\n' "$D" "$X"
  while true; do
    clear 2>/dev/null
    draw_clock
    sleep 1
  done
}
calendar_cmd() {
  touch_streak; state_load
  printf '\n  %b☾ %s%b %b· streak %s day(s) · Level %s%b\n\n' \
    "$R" "$(date '+%B %Y')" "$X" "$D" "$STREAK" "$(level_for_xp "$XP")" "$X"
  if command -v cal >/dev/null 2>&1; then
    cal | sed "s/\\b$(date +%-d)\\b/$(printf '\\033[1;38;2;229;72;77m')$(date +%-d)$(printf '\\033[0m')/" | sed 's/^/  /'
  else
    date '+  Today: %A %d %B %Y'
  fi
  printf '\n  %b“%s”%b\n\n' "$D" "$(quote_of_day)" "$X"
}
moon_cmd() {
  # phase from a known new moon: 2000-01-06 18:14 UTC, synodic 29.53059d
  local now phase age illum name art
  now="$(date +%s)"
  age="$(awk -v n="$now" 'BEGIN{d=(n-947182440)/86400; a=d-int(d/29.53059)*29.53059; printf "%.1f", a}')"
  illum="$(awk -v a="$age" 'BEGIN{pi=3.14159265; printf "%d", (1-cos(2*pi*a/29.53059))/2*100}')"
  phase="$(awk -v a="$age" 'BEGIN{printf "%d", a/29.53059*8}')"
  case "$phase" in
    0) name="New Moon"; art="      _.._\n    .'    '.\n   /        \\\n   \\        /\n    '.    .'\n      ''..''" ;;
    1) name="Waxing Crescent"; art="      _.._\n    .'  _)'.\n   /   /    \\\n   \\   \\    /\n    '.  ‾).'\n      ''..''" ;;
    2) name="First Quarter"; art="      _.._\n    .'  ███'.\n   /    ████\\\n   \\    ████/\n    '.  ███.'\n      ''..''" ;;
    3) name="Waxing Gibbous"; art="      _.._\n    .' █████'.\n   /  ██████\\\n   \\  ██████/\n    '. █████.'\n      ''..''" ;;
    4) name="Full Moon"; art="      _.._\n    .'█████'.\n   /████████\\\n   \\████████/\n    '.█████.'\n      ''..''" ;;
    5) name="Waning Gibbous"; art="      _.._\n    .'█████ '.\n   /██████  \\\n   \\██████  /\n    '.█████ .'\n      ''..''" ;;
    6) name="Last Quarter"; art="      _.._\n    .'███  '.\n   /████    \\\n   \\████    /\n    '.███  .'\n      ''..''" ;;
    *) name="Waning Crescent"; art="      _.._\n    .'(_  '.\n   /    \\   \\\n   \\    /   /\n    '.(‾  .'\n      ''..''" ;;
  esac
  printf '\n  %b☾ Moon over %s%b\n\n' "$R" "$ANCHESTOR_CITY" "$X"
  printf '%b\n' "$art" | sed 's/^/  /'
  printf '\n    %b%s%b · %s%% lit · %s days old\n' "$G" "$name" "$X" "$illum" "$age"
  curl -s --max-time 6 "wttr.in/${ANCHESTOR_CITY}?format=    Moon %m %M · Sunrise %S · Sunset %s\n" 2>/dev/null
  printf '\n'
}
stars_cmd() {
  local cols rows frame i x y line
  cols="$(tput cols 2>/dev/null || echo 60)"; rows="$(tput lines 2>/dev/null || echo 20)"
  [ "$cols" -gt 100 ] && cols=100; [ "$rows" -gt 30 ] && rows=30
  draw_stars() {
    local r c out ch
    for ((r = 0; r < rows - 3; r++)); do
      out=""
      for ((c = 0; c < cols; c++)); do
        if [ $((RANDOM % 90)) -eq 0 ]; then
          case $((RANDOM % 4)) in
            0) ch="✦" ;; 1) ch="·" ;; 2) ch="*" ;; *) ch="☾" ;;
          esac
          out="${out}${ch}"
        else
          out="${out} "
        fi
      done
      printf '%b%s%b\n' "$D" "$out" "$X"
    done
  }
  if [ "${1:-}" = "--once" ]; then draw_stars; return 0; fi
  printf '  %b☾ starfield — Ctrl-C to exit%b\n' "$D" "$X"
  while true; do
    clear 2>/dev/null
    draw_stars
    sleep 0.6
  done
}

# ----- project scaffolder -----
new_project() {
  local template="${1:-}" name="${2:-}"
  if [ -z "$template" ] || [ -z "$name" ]; then
    echo "Usage: anchestor new <node|python|web|bash|kotlin> <name>"
    return 1
  fi
  name="$(printf '%s' "$name" | tr -cd 'A-Za-z0-9._-')"
  local dir="$HOME/projects/$name"
  [ -e "$dir" ] && { echo "Already exists: $dir"; return 1; }
  mkdir -p "$dir"
  case "$template" in
    node)
      mkdir -p "$dir/src"
      cat > "$dir/package.json" <<EOF2
{
  "name": "$name",
  "version": "1.0.0",
  "description": "$name — built by $ANCHESTOR_NAME",
  "main": "src/index.js",
  "scripts": { "start": "node src/index.js", "dev": "node --watch src/index.js" }
}
EOF2
      printf 'console.log("☾ %s is alive");\n' "$name" > "$dir/src/index.js"
      printf 'node_modules/\n.env\n' > "$dir/.gitignore" ;;
    python)
      mkdir -p "$dir/src" "$dir/tests"
      printf 'def main():\n    print("☾ %s is alive")\n\n\nif __name__ == "__main__":\n    main()\n' "$name" > "$dir/src/main.py"
      printf '# %s\n' "$name" > "$dir/requirements.txt"
      printf '__pycache__/\n.venv/\n.env\n' > "$dir/.gitignore" ;;
    web)
      mkdir -p "$dir/css" "$dir/js"
      cat > "$dir/index.html" <<EOF2
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>$name</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
  <h1>☾ $name</h1>
  <script src="js/main.js"></script>
</body>
</html>
EOF2
      printf 'body { background: #0F0405; color: #F5E9E7; font-family: sans-serif; }\n' > "$dir/css/style.css"
      printf 'console.log("☾ %s");\n' "$name" > "$dir/js/main.js" ;;
    bash)
      printf '#!/data/data/com.termux/files/usr/bin/bash\n# %s — %s\necho "☾ %s"\n' \
        "$name" "$ANCHESTOR_NAME" "$name" > "$dir/$name.sh"
      chmod +x "$dir/$name.sh" ;;
    kotlin)
      mkdir -p "$dir/src/main/kotlin"
      printf 'fun main() {\n    println("☾ %s is alive")\n}\n' "$name" > "$dir/src/main/kotlin/Main.kt" ;;
    *) echo "Templates: node python web bash kotlin"; rm -rf "$dir"; return 1 ;;
  esac
  printf '# %s\n\nBuilt by %s · Anchestor GODLY\n' "$name" "$ANCHESTOR_NAME" > "$dir/README.md"
  if command -v git >/dev/null 2>&1; then
    git -C "$dir" init -q 2>/dev/null
    git -C "$dir" add -A 2>/dev/null
    git -C "$dir" -c user.name="$ANCHESTOR_NAME" commit -qm "☾ $name: first commit" 2>/dev/null
  fi
  printf '  %b✓%b %s project created: %s\n' "$GRN" "$X" "$template" "$dir"
  printf '  Open it: anchestor project  (or cd %s)\n' "$dir"
  xp_add 20
}

# ----- alias manager -----
alias_cmd() {
  local file="$HOME/.zshrc.local"
  touch "$file"
  case "${1:-list}" in
    add)
      local name="${2:-}"; shift 2 2>/dev/null || true
      [ -z "$name" ] || [ -z "${*:-}" ] && { echo "Usage: anchestor alias add <name> <command>"; return 1; }
      name="$(printf '%s' "$name" | tr -cd 'A-Za-z0-9_-')"
      sed -i "/^alias $name=/d" "$file"
      printf "alias %s='%s'\n" "$name" "$*" >> "$file"
      printf '  %b✓%b alias %s -> %s (restart shell or: source ~/.zshrc.local)\n' "$GRN" "$X" "$name" "$*" ;;
    remove|rm)
      sed -i "/^alias ${2:-}=/d" "$file"
      echo "Removed alias: ${2:-}" ;;
    *)
      printf '\n  %b☾ %s aliases%b\n\n' "$R" "$ANCHESTOR_NAME" "$X"
      grep '^alias ' "$file" | sed 's/^/    /' || echo "    none yet — anchestor alias add <name> <command>"
      printf '\n' ;;
  esac
}

# ----- smart commit -----
commit_cmd() {
  git rev-parse --is-inside-work-tree >/dev/null 2>&1 || { echo "Not a git repo."; return 1; }
  local changed
  changed="$(git status --porcelain | wc -l | tr -d ' ')"
  [ "$changed" = "0" ] && { echo "Clean tree — nothing to commit."; return 0; }
  git status -sb
  printf '\n  %bChanged files:%b\n' "$G" "$X"
  git status --porcelain | head -20 | sed 's/^/    /'
  local type="feat"
  git status --porcelain | grep -qiE 'test|spec' && type="test"
  git status --porcelain | grep -qiE '\.md|readme|docs' && type="docs"
  git status --porcelain | grep -qiE 'fix|bug' && type="fix"
  printf '\n  Suggested type: %b%s%b\n' "$G" "$type" "$X"
  printf '  Commit message [%s: update]: ' "$type"
  local msg
  IFS= read -r msg || msg=""
  [ -z "$msg" ] && msg="$type: update"
  case "$msg" in *": "*) ;; *) msg="$type: $msg" ;; esac
  git add -A && git commit -m "$msg" && xp_add 10
}

# ----- serve + QR + music -----
qr_cmd() {
  [ -z "${*:-}" ] && { echo "Usage: anchestor qr <text or url>"; return 1; }
  if command -v qrencode >/dev/null 2>&1; then
    qrencode -t ANSIUTF8 "$*"
  else
    echo "Need qrencode: pkg install qrencode"
    return 1
  fi
}
serve_cmd() {
  local port="${1:-8000}" ip
  ip="$(ip -4 addr show wlan0 2>/dev/null | grep -oE 'inet [0-9.]+' | cut -d' ' -f2 | head -1)"
  [ -z "$ip" ] && ip="$(hostname -I 2>/dev/null | awk '{print $1}')"
  printf '\n  %b☾ Anchestor serve%b — %s\n' "$R" "$X" "$PWD"
  printf '    Local:  http://127.0.0.1:%s\n' "$port"
  [ -n "$ip" ] && printf '    Phone/LAN: http://%s:%s\n' "$ip" "$port"
  if [ -n "$ip" ] && command -v qrencode >/dev/null 2>&1; then
    qrencode -t ANSIUTF8 "http://$ip:$port"
  fi
  printf '  %bCtrl-C to stop%b\n\n' "$D" "$X"
  python3 -m http.server "$port" 2>/dev/null || python -m http.server "$port"
}
music_cmd() {
  command -v termux-media-player >/dev/null 2>&1 || {
    echo "Need Termux:API app + pkg install termux-api"; return 1; }
  case "${1:-info}" in
    play) termux-media-player play "${2:-}" ;;
    pause) termux-media-player pause ;;
    resume) termux-media-player play ;;
    stop) termux-media-player stop ;;
    info) termux-media-player info ;;
    *) echo "Usage: anchestor music [play <file>|pause|resume|stop|info]" ;;
  esac
}

# ----- export / import / version / selftest -----
export_cmd() {
  local dest="${1:-$HOME/storage/downloads/anchestor-profile-$(date +%Y%m%d).tar.gz}"
  [ -d "$(dirname "$dest")" ] || dest="$HOME/anchestor-profile-$(date +%Y%m%d).tar.gz"
  tar czf "$dest" -C "$HOME" .config/anchestor/profile .config/anchestor/state \
    .config/anchestor/todo.txt 2>/dev/null
  printf '  %b✓%b Anchestor profile exported: %s\n' "$GRN" "$X" "$dest"
}
import_cmd() {
  [ -f "${1:-}" ] || { echo "Usage: anchestor import <anchestor-profile.tar.gz>"; return 1; }
  tar xzf "$1" -C "$HOME" && printf '  %b✓%b Profile imported. Restart Termux.\n' "$GRN" "$X"
}
version_cmd() {
  state_load
  printf '\n  %b☾ ANCHESTOR%b %b%s%b\n' "$R" "$X" "$G" "$ANCHESTOR_VERSION" "$X"
  printf '    Owner    %s\n' "$ANCHESTOR_NAME"
  printf '    Theme    %s · Font %s · Prompt %s\n' \
    "$ANCHESTOR_THEME" "$ANCHESTOR_FONT" "${ANCHESTOR_PROMPT:-full}"
  printf '    Level    %s — %s (%s XP)\n\n' \
    "$(level_for_xp "$XP")" "$(level_title "$(level_for_xp "$XP")")" "$XP"
}
selftest_cmd() {
  local pass=0 fail=0
  t() {
    if eval "$2" >/dev/null 2>&1; then
      printf '  %b✓%b %s\n' "$GRN" "$X" "$1"; pass=$((pass + 1))
    else
      printf '  \033[38;5;221m✗%b %s\n' "$X" "$1"; fail=$((fail + 1))
    fi
  }
  printf '\n  %b☾ anchestor selftest%b\n' "$R" "$X"
  t "profile loads" "[ -n \"\$ANCHESTOR_NAME\" ]"
  t "palette resolves" "palette_for \"\$ANCHESTOR_THEME\""
  t "settings valid" "setting_options theme | grep -qw \"\$ANCHESTOR_THEME\""
  t "state writable" "state_load && state_save"
  t "xp curve" "[ \"\$(level_for_xp 0)\" = 1 ] && [ \"\$(level_for_xp 50)\" = 2 ]"
  t "quote of the day" "[ -n \"\$(quote_of_day)\" ]"
  t "termux props" "[ -f \"\$HOME/.termux/termux.properties\" ]"
  t "starship config" "[ -f \"\$HOME/.config/starship.toml\" ]"
  printf '\n  %b%s passed, %s failed%b\n\n' "$G" "$pass" "$fail" "$X"
  [ "$fail" = "0" ]
}
tmux_status() {
  state_load
  local batt
  batt="$(battery_pct 2>/dev/null)"
  printf 'Lv%s' "$(level_for_xp "$XP")"
  [ "$STREAK" -gt 1 ] && printf ' · %sd streak' "$STREAK"
  [ -n "$batt" ] && printf ' · %s%%' "$batt"
  printf ' · %s' "$(date +%H:%M)"
}

write_theme() {
  mkdir -p "$HOME/.termux" "$HOME/.config/anchestor"
  case "$1" in
    crimson) cat > "$HOME/.termux/colors.properties" <<'EOF'
# Crimson Moon — Ash
background=#0F0405
foreground=#F5E9E7
cursor=#E5484D
color0=#1A0A0C
color1=#E5484D
color2=#7EE0A3
color3=#F5C97B
color4=#7AA2F7
color5=#E879A6
color6=#67E8F9
color7=#E8DAD8
color8=#5C4A4D
color9=#FF6B6F
color10=#95F2B8
color11=#FFD98A
color12=#9DB8FF
color13=#F0A6C8
color14=#8FF0FF
color15=#FFF5F2
EOF
      ;;
    bloodmoon) cat > "$HOME/.termux/colors.properties" <<'EOF'
# Blood Moon — deeper, darker, gold
background=#0A0203
foreground=#F3E2D8
cursor=#FF2E3F
color0=#160507
color1=#FF2E3F
color2=#8FE388
color3=#FFB347
color4=#6E8CFF
color5=#FF5C8A
color6=#4DE3FF
color7=#EAD9CE
color8=#4A2A2E
color9=#FF5C66
color10=#B2F5A9
color11=#FFCC7A
color12=#93A8FF
color13=#FF8FB0
color14=#8FF0FF
color15=#FFF3E8
EOF
      ;;
    void) cat > "$HOME/.termux/colors.properties" <<'EOF'
# Void — true black OLED, crimson accent
background=#000000
foreground=#EDE6E4
cursor=#E5484D
color0=#0D0D0D
color1=#E5484D
color2=#7EE0A3
color3=#F5C97B
color4=#7AA2F7
color5=#E879A6
color6=#67E8F9
color7=#D8D2D0
color8=#3A3A3A
color9=#FF6B6F
color10=#95F2B8
color11=#FFD98A
color12=#9DB8FF
color13=#F0A6C8
color14=#8FF0FF
color15=#FFFFFF
EOF
      ;;
    midnight) cat > "$HOME/.termux/colors.properties" <<'EOF'
# Midnight Moon
background=#070B18
foreground=#DCE6FF
cursor=#7AA2F7
color0=#0D1428
color1=#F7768E
color2=#9ECE6A
color3=#E0AF68
color4=#7AA2F7
color5=#BB9AF7
color6=#7DCFFF
color7=#C0CAF5
color8=#3B4261
color9=#FF9EAF
color10=#B9F27D
color11=#FFC777
color12=#9DB8FF
color13=#D0A6FF
color14=#A5E8FF
color15=#FFFFFF
EOF
      ;;
    catppuccin) cat > "$HOME/.termux/colors.properties" <<'EOF'
# Catppuccin Mocha
background=#1E1E2E
foreground=#CDD6F4
cursor=#F5E0DC
color0=#45475A
color1=#F38BA8
color2=#A6E3A1
color3=#F9E2AF
color4=#89B4FA
color5=#F5C2E7
color6=#94E2D5
color7=#BAC2DE
color8=#585B70
color9=#F38BA8
color10=#A6E3A1
color11=#F9E2AF
color12=#89B4FA
color13=#F5C2E7
color14=#94E2D5
color15=#A6ADC8
EOF
      ;;
    dracula) cat > "$HOME/.termux/colors.properties" <<'EOF'
# Dracula
background=#282A36
foreground=#F8F8F2
cursor=#F8F8F2
color0=#21222C
color1=#FF5555
color2=#50FA7B
color3=#F1FA8C
color4=#BD93F9
color5=#FF79C6
color6=#8BE9FD
color7=#F8F8F2
color8=#6272A4
color9=#FF6E6E
color10=#69FF94
color11=#FFFFA5
color12=#D6ACFF
color13=#FF92DF
color14=#A4FFFF
color15=#FFFFFF
EOF
      ;;

    sakura) cat > "$HOME/.termux/colors.properties" <<'EOF'
# Sakura Moon — pink, soft + deadly
background=#140A10
foreground=#FCE8EE
cursor=#FF8FAB
color0=#241019
color1=#FF8FAB
color2=#A7E8BD
color3=#FFC2D4
color4=#8EC5FF
color5=#FF6B9D
color6=#7FE7DC
color7=#F5D5DE
color8=#5C3A46
color9=#FFB3C6
color10=#C4F5D2
color11=#FFD6E0
color12=#B3D9FF
color13=#FF8FBF
color14=#A8F0E8
color15=#FFF0F4
EOF
      ;;
    emerald) cat > "$HOME/.termux/colors.properties" <<'EOF'
# Emerald Moon — matrix green
background=#04120A
foreground=#E2F5E4
cursor=#2EE66B
color0=#0A2012
color1=#FF5C66
color2=#2EE66B
color3=#B6F09C
color4=#4DC3FF
color5=#C792EA
color6=#2EE6C8
color7=#CDE8D2
color8=#2A4A34
color9=#FF8A91
color10=#7DFFA8
color11=#D8FFB0
color12=#8AD4FF
color13=#DDB3FF
color14=#7DFFE0
color15=#F0FFF2
EOF
      ;;
    amber) cat > "$HOME/.termux/colors.properties" <<'EOF'
# Amber Moon — golden hour
background=#140D02
foreground=#F7ECD2
cursor=#FFB000
color0=#241A08
color1=#FF6B4A
color2=#B8E986
color3=#FFB000
color4=#6EC3FF
color5=#FF8FAB
color6=#4DE3C2
color7=#EADFC2
color8=#5C4A26
color9=#FF9A7A
color10=#D2F5A9
color11=#FFD166
color12=#9AD4FF
color13=#FFB3C6
color14=#8FF0DC
color15=#FFF8E8
EOF
      ;;
    frost) cat > "$HOME/.termux/colors.properties" <<'EOF'
# Frost Moon — ice blue
background=#06121C
foreground=#E6F6FF
cursor=#6EE7FF
color0=#0E2233
color1=#FF7A93
color2=#7DE8B0
color3=#FFE29A
color4=#6EE7FF
color5=#B79CFF
color6=#5FF2E0
color7=#D2EAF5
color8=#33566B
color9=#FFA3B5
color10=#A8F5C8
color11=#FFF0B8
color12=#A5F3FC
color13=#D0BFFF
color14=#9FFFF2
color15=#F4FCFF
EOF
      ;;
    ultraviolet) cat > "$HOME/.termux/colors.properties" <<'EOF'
# Ultraviolet — neon purple void
background=#0D0518
foreground=#F0E6FF
cursor=#B26BFF
color0=#1B0F30
color1=#FF4D8D
color2=#4DFFA6
color3=#FFE14D
color4=#7A5CFF
color5=#FF6BFF
color6=#4DE8FF
color7=#DECFF5
color8=#4A3570
color9=#FF8FB8
color10=#8AFFC4
color11=#FFF08A
color12=#A88AFF
color13=#FF9CFF
color14=#8AF2FF
color15=#FAF2FF
EOF
      ;;
    *)
      echo "Unknown theme: $1"
      echo "Themes: crimson bloodmoon void midnight catppuccin dracula sakura emerald amber frost ultraviolet"
      return 1 ;;
  esac
  sync_theme_palette "$1"
  command -v termux-reload-settings >/dev/null 2>&1 && termux-reload-settings
  printf 'Theme set: %s (synced across prompt, tmux, editor + tools)\n' "$1"
}

set_font() {
  local name="$1" zip=""
  case "$name" in
    jetbrains) zip="JetBrainsMono" ;;
    fira)      zip="FiraCode" ;;
    cascadia)  zip="CascadiaCode" ;;
    hack)      zip="Hack" ;;
    victor)    zip="VictorMono" ;;
    iosevka)   zip="Iosevka" ;;
    ubuntu)    zip="UbuntuMono" ;;
    space)     zip="SpaceMono" ;;
    *) echo "Fonts: jetbrains fira cascadia hack victor iosevka ubuntu space"; return 1 ;;
  esac
  command -v curl >/dev/null 2>&1 && command -v unzip >/dev/null 2>&1 || {
    echo "Need curl + unzip: pkg install curl unzip"; return 1; }
  local tmp; tmp="$(mktemp -d)"
  echo "Downloading $name Nerd Font..."
  if curl -fL --retry 2 -o "$tmp/font.zip" \
       "https://github.com/ryanoasis/nerd-fonts/releases/download/v3.2.1/$zip.zip" >/dev/null 2>&1 \
     && unzip -q -o "$tmp/font.zip" -d "$tmp" >/dev/null 2>&1; then
    local f
    f="$(find "$tmp" -name '*NerdFontMono-Regular.ttf' | head -n 1)"
    [ -z "$f" ] && f="$(find "$tmp" -name '*Regular.ttf' | head -n 1)"
    if [ -n "$f" ]; then
      mkdir -p "$HOME/.termux"
      cp "$f" "$HOME/.termux/font.ttf"
      ANCHESTOR_FONT="$name"
      save_profile
      command -v termux-reload-settings >/dev/null 2>&1 && termux-reload-settings
      echo "Font set: $name (pinch screen to resize)"
    else
      echo "Font file not found in download."
    fi
  else
    echo "Download failed — check connection and retry."
  fi
  rm -rf "$tmp"
}

banner() {
  local label="ANCHESTOR · CRIMSON MOON"
  case "$ANCHESTOR_THEME" in
    bloodmoon)  label="ANCHESTOR · BLOOD MOON" ;;
    void)       label="ANCHESTOR · VOID" ;;
    midnight)   label="ANCHESTOR · MIDNIGHT MOON" ;;
    catppuccin) label="ANCHESTOR · CATPPUCCIN" ;;
    dracula)    label="ANCHESTOR · DRACULA" ;;
    sakura)     label="ANCHESTOR · SAKURA MOON" ;;
    emerald)    label="ANCHESTOR · EMERALD MOON" ;;
    amber)      label="ANCHESTOR · AMBER MOON" ;;
    frost)      label="ANCHESTOR · FROST MOON" ;;
    ultraviolet) label="ANCHESTOR · ULTRAVIOLET" ;;
  esac
  touch_streak
  state_load
  if [ "${1:-}" = "--minimal" ]; then
    printf '
  %b☾%b %s, %b%s%b %b· Lv%s · %sd streak · %s%b

' \
      "$R" "$X" "$(greeting)" "$B" "$ANCHESTOR_NAME" "$X" \
      "$D" "$(level_for_xp "$XP")" "$STREAK" "$(date '+%H:%M')" "$X"
    return 0
  fi
  printf '
'
  banner_art
  printf '  '
  gradient "$label"
  printf '  %bGODLY%b
' "$G" "$X"
  printf '  %b%s, %b%s%b' "$D" "$(greeting)" "$B" "$ANCHESTOR_NAME" "$X"
  [ -n "$ANCHESTOR_GITHUB" ] && printf ' %b· @%s%b' "$D" "$ANCHESTOR_GITHUB" "$X"
  printf ' %b· %s%b
' "$D" "$(date '+%a %d %b %Y · %H:%M')" "$X"
  # level + streak + battery strip
  local lvl batt
  lvl="$(level_for_xp "$XP")"
  printf '  %bLv%s %s%b %b%s%b %b%s XP · %s day streak%b' \
    "$G" "$lvl" "$(level_title "$lvl")" "$X" "$R" "$(xp_bar "$XP" 16)" "$X" \
    "$D" "$XP" "$STREAK" "$X"
  batt="$(battery_pct 2>/dev/null)"
  [ -n "$batt" ] && printf ' %b· battery %s %s%%%b' "$D" "$(bar_pct "$batt" 8)" "$batt" "$X"
  printf '
'
  if command -v fastfetch >/dev/null 2>&1; then
    fastfetch --config "$HOME/.config/fastfetch/config.jsonc" 2>/dev/null || fastfetch
  fi
  if [ -d .git ] && command -v git >/dev/null 2>&1; then
    local branch dirty
    branch="$(git branch --show-current 2>/dev/null)"
    dirty="$(git status --porcelain -uno 2>/dev/null | wc -l | tr -d ' ')"
    [ -n "$branch" ] && printf '  %b⎇ %s%b %b· %s changed file(s)%b
' \
      "$G" "$branch" "$X" "$D" "$dirty" "$X"
  fi
  if [ -f "$TODO_FILE" ]; then
    local open_todos
    open_todos="$(grep -c '^\[ \]' "$TODO_FILE" 2>/dev/null || true)"
    [ "${open_todos:-0}" -gt 0 ] 2>/dev/null && \
      printf '  %b✦ %s open todo(s) — anchestor todo%b
' "$G" "$open_todos" "$X"
  fi
  # backup reminder when the last snapshot is old
  local today
  today="$(date +%F)"
  if [ -n "$LAST_BACKUP_DAY" ] && [ "$LAST_BACKUP_DAY" != "$today" ]; then
    local days_old
    days_old="$(awk -v a="$(date -d "$LAST_BACKUP_DAY" +%s 2>/dev/null || echo 0)" \
      -v b="$(date +%s)" 'BEGIN{if(a>0) printf "%d", (b-a)/86400; else print 0}')"
    [ "${days_old:-0}" -ge 7 ] 2>/dev/null && \
      printf '  %b✦ last backup %s days ago — anchestor backup%b
' "$G" "$days_old" "$X"
  fi
  [ "${ANCHESTOR_QUOTE:-on}" = "on" ] && \
    printf '  %b“%s”%b
' "$D" "$(quote_of_day)" "$X"
  local tips=(
    "anchestor — the interactive menu"
    "anchestor settings — every dial, live"
    "anchestor stats — level, streak, achievements"
    "anchestor keys — every shortcut in one screen"
    "Ctrl-R — search your whole command history (atuin)"
    "Ctrl-G folder jump · Ctrl-O open file · Alt-M bookmark"
    "mark <name> here, jump <name> anywhere"
    "anchestor new node myapp — scaffold a project"
    "anchestor commit — smart commit helper"
    "anchestor serve — share this folder + QR code"
    "anchestor clock / calendar / moon / stars"
    "anchestor theme — 11 themes, live previews"
    "anchestor focus 25 — deep work, earn XP"
    "In Neovim: Space is leader, Space ff finds files"
    "In tmux: Ctrl-B then a pops the Anchestor menu"
    "anchestor doctor --fix — repairs anything missing"
  )
  local idx=$(( 10#$(date +%j) % ${#tips[@]} ))
  printf '  %b✦ %s%b
' "$D" "${tips[$idx]}" "$X"
}

intro() {
  if [ "${ANCHESTOR_ANIMATION:-on}" != "on" ]; then banner; return 0; fi
  clear 2>/dev/null
  # starfield breathes in
  local i
  for i in 1 2 3; do
    stars_cmd --once 2>/dev/null | head -8
    sleep 0.25
    clear 2>/dev/null
  done
  local frames=("☾" "◐" "●" "◑" "☽" "●" "◐" "☾") f
  printf '
'
  for f in "${frames[@]}"; do
    printf '
  %b%s%b  %bthe moon is rising...%b' "$R" "$f" "$X" "$D" "$X"
    sleep 0.12
  done
  printf '
[K
'
  art_moon
  printf '
  '
  gradient "A N C H E S T O R   ·   G O D L Y"
  printf '
'
  # typewriter greeting
  local msg="$(greeting), $ANCHESTOR_NAME" c
  printf '  %b' "$D"
  for ((i = 0; i < ${#msg}; i++)); do
    printf '%s' "${msg:i:1}"
    sleep 0.03
  done
  printf '%b
' "$X"
  # loading bar
  local width=30 filled bar
  for filled in 0 6 12 18 24 30; do
    bar="$(bar_pct $((filled * 100 / width)) $width)"
    printf '
  %b%s%b %bloading your universe...%b' "$R" "$bar" "$X" "$D" "$X"
    sleep 0.12
  done
  printf '
[K'
  printf '  %b%s · %s · %s%b
' "$D" "$(date '+%a %d %b %Y')" "$(uname -m)" "$ANCHESTOR_VERSION" "$X"
  banner
}

keys() {
  printf '\n  %b☾ ANCHESTOR KEYS%b\n\n' "$R" "$X"
  printf '  %bSHELL%b\n' "$G" "$X"
  cat <<'EOF'
    Ctrl-R        history search (atuin)      Ctrl-T    file picker
    Tab           fuzzy completion menu       z <name>  jump to folder
    ll / lt       icons + git / tree          ff        find file -> editor
    fcd           fuzzy cd                    mkcd <d>  make + enter dir
    extract <f>   unzip/untar anything        y         yazi file manager
    lg            lazygit                     top       btop monitor
    tp            tmux project session        Ctrl-G/O      folder jump / open file
EOF
  printf '\n  %bNEOVIM  (Space = leader)%b\n' "$G" "$X"
  cat <<'EOF'
    Space ff      find files                  Space fg  live grep
    Space fb      buffers                     Space e   file tree
    Ctrl-P        quick open                  s         flash jump anywhere
    gcc           comment line                Ctrl-\    floating terminal
    Ctrl-S        save                        jk        escape insert mode
    Tab/S-Tab     next/prev buffer            Space w/q save / quit
    gd / K        go to definition / hover    Space rn  rename symbol
    Space ca      code action                 [d ]d     prev/next diagnostic
EOF
  printf '\n  %bTMUX  (prefix = Ctrl-B)%b\n' "$G" "$X"
  cat <<'EOF'
    prefix | / -  split pane                  prefix g  lazygit popup
    prefix m      btop popup                  prefix s  session picker
    prefix c      new window                  Shift-←/→ switch window
    Alt-arrows    resize pane                 prefix [  scroll / copy (vi keys)
    Sessions auto-save and restore (resurrect + continuum).
EOF
  printf '\n  %bANCHESTOR%b\n' "$G" "$X"
  cat <<'EOF'
    anchestor                 interactive menu     anchestor setup    wizard again
    anchestor theme           picker + previews    anchestor font     font picker
    anchestor project         launcher             anchestor session  tmux sessions
    anchestor grep            live search          anchestor todo     todo list
    anchestor focus 25        focus timer          anchestor sys      live dashboard
    anchestor doctor --fix    repair everything    anchestor backup   snapshot configs
    anchestor rename <name>   change your name     anchestor matrix   crimson rain
    anchestor settings        settings center      anchestor set prompt compact
    anchestor stats           level + achievements anchestor clock/calendar/moon
    anchestor new node <name> scaffold project     mark/jump    bookmarks
    anchestor commit          smart commit         anchestor serve   folder + QR
EOF
  printf '\n'
}

doctor() {
  if [ "${1:-}" = "--fix" ]; then doctor_fix; return 0; fi
  local pass=0 total=0
  check() {
    total=$((total + 1))
    if eval "$2" >/dev/null 2>&1; then
      pass=$((pass + 1))
      printf '  %b✓%b %s\n' "$GRN" "$X" "$1"
    else
      printf '  \033[38;5;221m✗%b %s\n' "$X" "$1"
    fi
  }
  printf '\n  %b☾ anchestor doctor%b\n' "$R" "$X"
  check "zsh + starship prompt"   "command -v zsh && command -v starship"
  check "nerd font"               "[ -f \"\$HOME/.termux/font.ttf\" ]"
  check "theme file"              "[ -f \"\$HOME/.termux/colors.properties\" ]"
  check "autosuggestions"         "[ -d \"\$HOME/.zsh/zsh-autosuggestions\" ]"
  check "syntax highlighting"     "[ -d \"\$HOME/.zsh/zsh-syntax-highlighting\" ]"
  check "fzf-tab completion"      "[ -d \"\$HOME/.zsh/fzf-tab\" ]"
  check "atuin history"           "command -v atuin"
  check "fzf / zoxide / eza / bat" "command -v fzf && command -v zoxide && command -v eza && command -v bat"
  check "neovim editor"           "command -v nvim"
  check "nvim config"             "[ -f \"\$HOME/.config/nvim/init.lua\" ]"
  check "lazygit"                 "command -v lazygit"
  check "yazi file manager"       "command -v yazi"
  check "btop monitor"            "command -v btop"
  check "delta diffs"             "command -v delta"
  check "tmux + resurrect"        "command -v tmux && [ -d \"\$HOME/.tmux/plugins/tmux-resurrect\" ]"
  check "clang (treesitter)"      "command -v clang"
  local plugins=0 parsers=0
  [ -d "$HOME/.local/share/nvim/lazy" ] && \
    plugins="$(ls "$HOME/.local/share/nvim/lazy" 2>/dev/null | wc -l | tr -d ' ')"
  [ -d "$HOME/.local/share/nvim/lazy/nvim-treesitter/parser" ] && \
    parsers="$(ls "$HOME/.local/share/nvim/lazy/nvim-treesitter/parser"/*.so 2>/dev/null | wc -l | tr -d ' ')"
  printf '  %bnvim plugins: %s · treesitter parsers: %s%b\n' "$D" "$plugins" "$parsers" "$X"
  printf '  %bowner: %s · theme: %s · font: %s · startup: %s%b\n' \
    "$D" "$ANCHESTOR_NAME" "$ANCHESTOR_THEME" "$ANCHESTOR_FONT" "$ANCHESTOR_STARTUP" "$X"
  local pct=0 grade="C"
  [ "$total" -gt 0 ] && pct=$((pass * 100 / total))
  if [ "$pct" -ge 95 ]; then grade="S — GODLY"
  elif [ "$pct" -ge 85 ]; then grade="A"
  elif [ "$pct" -ge 70 ]; then grade="B"
  elif [ "$pct" -ge 50 ]; then grade="C"
  else grade="D — run anchestor doctor --fix"; fi
  printf '  %bScore: %s/%s (%s%%) · Grade %s%b\n\n' "$G" "$pass" "$total" "$pct" "$grade" "$X"
}

update_all() {
  echo "Updating packages..."
  pkg update -y && pkg upgrade -y
  local d
  for d in "$HOME"/.zsh/*/ "$HOME"/.tmux/plugins/*/; do
    [ -d "$d/.git" ] && git -C "$d" pull --ff-only -q 2>/dev/null && echo "updated $(basename "$d")"
  done
  if command -v nvim >/dev/null 2>&1; then
    echo "Updating Neovim plugins..."
    nvim --headless "+Lazy! sync" +qa 2>/dev/null
  fi
  echo "Done."
}

case "${1:-menu}" in
  menu)    menu ;;
  setup)   setup_wizard ;;
  rename)  shift; rename_user "$@" ;;
  profile) show_profile ;;
  theme)   if [ -n "${2:-}" ]; then write_theme "$2"; else pick_theme; fi ;;
  font)    if [ -n "${2:-}" ]; then set_font "$2"; else pick_font; fi ;;
  __theme_preview) theme_preview "${2:-crimson}" ;;
  banner|fetch) shift; banner "$@" ;;
  intro)   intro ;;
  god|supreme|godly|max) intro; doctor ;;
  settings) settings_menu ;;
  set) shift; set_setting "${1:-}" "${2:-}" ;;
  get) setting_value "${2:-}" ;;
  stats|level|achievements) stats_cmd ;;
  quote) printf '\n  %b“%s”%b\n\n' "$D" "$(quote_of_day)" "$X" ;;
  clock) shift; clock_cmd "$@" ;;
  calendar|cal) calendar_cmd ;;
  moonphase) moon_cmd ;;
  stars) shift; stars_cmd "$@" ;;
  new) shift; new_project "$@" ;;
  alias) shift; alias_cmd "$@" ;;
  commit) commit_cmd ;;
  serve) shift; serve_cmd "$@" ;;
  qr) shift; qr_cmd "$*" ;;
  music) shift; music_cmd "$@" ;;
  export) shift; export_cmd "$@" ;;
  import) shift; import_cmd "$@" ;;
  version|--version|-v) version_cmd ;;
  selftest) selftest_cmd ;;
  tmux-status) tmux_status ;;
  rain) case "$ANCHESTOR_THEME" in
          emerald) cmatrix -C green -b ;; midnight|frost) cmatrix -C blue -b ;;
          sakura) cmatrix -C magenta -b ;; amber) cmatrix -C yellow -b ;;
          ultraviolet|dracula) cmatrix -C magenta -b ;; *) cmatrix -C red -b ;;
        esac ;;
  keys)    keys ;;
  doctor)  shift; doctor "$@" ;;
  update)  update_all ;;
  project|projects|open) project_launcher ;;
  session|sessions) shift; session_manager "$@" ;;
  ssh)     ssh_picker ;;
  grep|search) shift; live_grep "$@" ;;
  todo)    shift; todo_cmd "$@" ;;
  note)    shift; note_cmd "$@" ;;
  notes)   notes_picker ;;
  focus)   shift; focus_timer "$@" ;;
  sys|watch) sys_dashboard ;;
  clean)   cleaner ;;
  backup)  backup_configs ;;
  restore) restore_configs ;;
  weather) weather_cmd ;;
  moon) moon_cmd ;;
  matrix)  command -v cmatrix >/dev/null 2>&1 && cmatrix -C red -b || echo "pkg install cmatrix" ;;
  monitor) command -v btop >/dev/null 2>&1 && btop || echo "pkg install btop" ;;
  git)     command -v lazygit >/dev/null 2>&1 && lazygit || echo "pkg install lazygit" ;;
  files)   command -v yazi >/dev/null 2>&1 && yazi || echo "pkg install yazi" ;;
  edit)    command -v nvim >/dev/null 2>&1 && nvim "$HOME/.config/nvim/init.lua" || echo "pkg install neovim" ;;
  help|-h|--help)
    printf '\n  %b☾ anchestor%b %b— GODLY EDITION · %s%b\n\n' "$R" "$X" "$D" "$ANCHESTOR_NAME" "$X"
    cat <<'EOF'
    anchestor                 interactive menu
    anchestor setup           run the wizard again (name, theme, font...)
    anchestor rename <name>   change the name in your terminal
    anchestor profile         show your profile
    anchestor theme [name]    picker with previews, syncs every tool
    anchestor font [name]     8 nerd fonts, picker included
    anchestor project         project launcher (editor+terminal+git)
    anchestor session [kill]  tmux session manager
    anchestor ssh             pick a server from ~/.ssh/config
    anchestor grep [text]     live search, Enter opens editor at line
    anchestor todo [add|done|clear]   todo list
    anchestor note [name]     quick note    anchestor notes   browse notes
    anchestor focus [min]     focus timer with progress bar
    anchestor sys             live system dashboard
    anchestor weather         weather + moon for your city
    anchestor doctor [--fix]  check everything / repair missing pieces
    anchestor clean           cache cleaner with sizes
    anchestor backup|restore  snapshot / restore all configs
    anchestor keys            every shortcut, one screen
    anchestor intro|god       cinematic banner / intro + doctor
    anchestor matrix          crimson rain (Ctrl-C to exit)
    anchestor settings        settings center (theme/font/prompt/art/cursor...)
    anchestor set <key> <val> change one setting   anchestor get <key>
    anchestor stats           level, XP, streak, achievements
    anchestor clock|calendar|moon|stars   immersive screens
    anchestor new <tpl> <name>  scaffold node/python/web/bash/kotlin
    anchestor alias add <n> <cmd>  alias manager   anchestor commit  smart commit
    anchestor serve [port]    share folder + QR    anchestor qr <text>
    anchestor music [play|pause|info]   anchestor export|import  profile
    anchestor version|selftest          anchestor rain  themed matrix
    anchestor update          packages + plugins + editor
EOF
    printf '\n'
    ;;
  *)
    echo "Unknown command: $1 — try: anchestor help"
    exit 1
    ;;
esac
ANCHESTOR_EOF
chmod +x "$PREFIX/bin/anchestor"
ok "anchestor command installed"
bash "$PREFIX/bin/anchestor" theme "$THEME" >/dev/null && ok "theme applied: $THEME"

# termux.properties — extra keys now blend with the theme (no black strip)
case "$EXTRA_KEYS" in
  compact) EK_LINE="extra-keys = [['ESC','TAB','CTRL','ALT','LEFT','DOWN','UP','RIGHT']]" ;;
  minimal) EK_LINE="extra-keys = [['ESC','CTRL','ALT','TAB']]" ;;
  *) EK_LINE="extra-keys = [['ESC','|','/','HOME','UP','END','PGUP'],['TAB','CTRL','ALT','LEFT','DOWN','RIGHT','PGDN']]" ;;
esac
{
  printf '# Anchestor GODLY — %s\n' "$NAME"
  printf '%s\n' "$EK_LINE"
  printf 'terminal-cursor-style = %s\n' "$CURSOR"
  printf 'terminal-cursor-blink-rate = 500\n'
  printf 'terminal-transcript-rows = %s\n' "$SCROLLBACK"
  printf 'bell-character = %s\n' "$BELL"
  printf 'use-black-ui = false\n'
} > "$HOME/.termux/termux.properties"
ok "extra keys ($EXTRA_KEYS) + $SCROLLBACK-line scrollback + $CURSOR cursor"
touch "$HOME/.hushlogin"

# font: install the wizard's choice (skip download if already on it)
if [ ! -f "$HOME/.termux/font.ttf" ] || [ "$FONT" != "$OLD_FONT" ]; then
  bash "$PREFIX/bin/anchestor" font "$FONT" >/dev/null 2>&1 \
    && ok "$FONT Nerd Font installed" \
    || warn "font download failed — run: anchestor font $FONT"
else
  ok "keeping your $FONT Nerd Font (anchestor font to swap)"
fi

# ---------- 4. zsh plugins ----------
step "4/9  zsh plugins (fzf-tab previews, substring search, highlighting)"
mkdir -p "$HOME/.zsh"
if command -v git >/dev/null 2>&1; then
  clone_plugin() {
    # clone_plugin <github-owner/repo> <dir-name>
    if [ -d "$HOME/.zsh/$2" ]; then
      ok "$2 already there"
    elif git clone --depth 1 -q "https://github.com/$1" "$HOME/.zsh/$2" 2>/dev/null; then
      ok "$2"
    else
      warn "$2 clone failed — re-run later"
    fi
  }
  clone_plugin zsh-users/zsh-autosuggestions zsh-autosuggestions
  clone_plugin zsh-users/zsh-syntax-highlighting zsh-syntax-highlighting
  clone_plugin zsh-users/zsh-completions zsh-completions
  clone_plugin zsh-users/zsh-history-substring-search zsh-history-substring-search
  clone_plugin Aloxaf/fzf-tab fzf-tab
else
  warn "git missing — skipping plugins"
fi

# ---------- 5. configs: prompt, banner, tools ----------
step "5/9  Writing configs (prompt, banner art, tool themes)"
mkdir -p "$HOME/.config/fastfetch" "$HOME/.config/bat" \
         "$HOME/.config/atuin/themes" "$HOME/.config/btop/themes" \
         "$HOME/.config/yazi" "$HOME/.config/lazygit"

cat > "$HOME/.config/starship.toml" <<'EOF'
# Starship v2 — Crimson Moon, framed two-line prompt
add_newline = true
format = """
 [╭─](bold #E5484D) $directory$git_branch$git_status$status$jobs$python$nodejs$rust$cmd_duration$time
 [╰─](bold #E5484D) $character"""

[character]
success_symbol = "[➜](bold #E5484D)"
error_symbol = "[✘](bold #FF3B30)"
vimcmd_symbol = "[❮](bold #7EE0A3)"

[directory]
style = "bold #F5C97B"
format = "[ $path]($style)[$read_only]($read_only_style) "
truncation_length = 3
truncate_to_repo = true
home_symbol = "⌂"
read_only = " "
read_only_style = "#E5484D"

[git_branch]
symbol = ""
style = "bold #E879A6"
format = "[$symbol $branch(:$remote_branch)]($style) "

[git_status]
style = "#FF6B6F"
format = "([$all_status$ahead_behind]($style) )"
conflicted = "⚔ "
ahead = "⇡${count} "
behind = "⇣${count} "
diverged = "⇕⇡${ahead_count}⇣${behind_count} "
untracked = "?${count} "
stashed = "⚑${count} "
modified = "!${count} "
staged = "+${count} "
renamed = "»${count} "
deleted = "✘${count} "

[status]
disabled = false
symbol = "✘"
style = "bold #FF3B30"
format = "[$symbol $status]($style) "

[jobs]
symbol = "⚙"
style = "#67E8F9"
format = "[$symbol $number]($style) "
threshold = 1

[python]
symbol = ""
style = "#67E8F9"
format = "[$symbol $version]($style) "
detect_files = ["pyproject.toml", "requirements.txt", "Pipfile", "setup.py"]
detect_extensions = []

[nodejs]
symbol = ""
style = "#7EE0A3"
format = "[$symbol $version]($style) "
detect_files = ["package.json"]
detect_extensions = []
detect_folders = ["node_modules"]

[rust]
symbol = ""
style = "#F5C97B"
format = "[$symbol $version]($style) "
detect_files = ["Cargo.toml"]
detect_extensions = []

[cmd_duration]
min_time = 2000
style = "#8A7378"
format = "took [$duration]($style) "

[time]
disabled = false
time_format = "%H:%M"
style = "#8A7378"
format = "[$time]($style)"
EOF
ok "starship prompt v2 (icons fixed, git counts, exit status)"

cat > "$HOME/.config/fastfetch/config.jsonc" <<'EOF'
{
  "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
  "logo": { "type": "none" },
  "display": {
    "separator": "  ",
    "color": { "keys": "#E5484D", "title": "#F5C97B" },
    "brightColor": true
  },
  "modules": [
    { "type": "host", "key": "  Device" },
    { "type": "os", "key": "  OS" },
    { "type": "uptime", "key": "  Uptime" },
    { "type": "packages", "key": "  Packages" },
    { "type": "custom", "key": "  Shell", "format": "zsh · starship" },
    { "type": "custom", "key": "  Terminal", "format": "Termux · crimson moon" },
    { "type": "cpu", "key": "  CPU", "showPeCoreCount": false },
    { "type": "memory", "key": "  Memory" },
    "break",
    { "type": "colors", "key": "  Colors", "symbol": "circle" }
  ]
}
EOF
ok "fastfetch clean (proper shell/terminal names, no wrapped kernel)"

cat > "$HOME/.config/bat/config" <<'EOF'
--theme="TwoDark"
--style="numbers,changes,header"
--italic-text=always
EOF

cat > "$HOME/.config/atuin/config.toml" <<'EOF'
# Atuin — crimson history search, local only (no account, no sync)
auto_sync = false
update_check = false
style = "full"
inline_height = 20
show_preview = true
enter_accept = false
filter_mode = "global"
search_mode = "fuzzy"
workspaces = false

[theme]
name = "crimson"
EOF
cat > "$HOME/.config/atuin/themes/crimson.toml" <<'EOF'
[theme]
name = "crimson"

[colors]
AlertInfo = "#7EE0A3"
AlertWarn = "#F5C97B"
AlertError = "#FF6B6F"
Annotation = "#8A7378"
Base = "#F5E9E7"
Guidance = "#8A7378"
Important = "#E5484D"
Title = "#F5C97B"
EOF
if command -v atuin >/dev/null 2>&1; then
  atuin import auto >/dev/null 2>&1 && ok "atuin history imported + crimson theme" \
    || ok "atuin crimson theme (history import skipped)"
fi

cat > "$HOME/.config/btop/btop.conf" <<'EOF'
# btop — Crimson Moon
color_theme = "crimson-moon"
theme_background = true
truecolor = true
force_tty = false
presets = "cpu:1:default,proc:0:default cpu:0:default,mem:0:default,net:0:default cpu:0:block,net:0:tty"
vim_keys = true
rounded_corners = true
graph_symbol = "braille"
graph_symbol_cpu = "default"
graph_symbol_mem = "default"
graph_symbol_net = "default"
graph_symbol_proc = "default"
shown_boxes = "cpu mem net proc"
update_ms = 1000
proc_sorting = "cpu lazy"
proc_reversed = false
proc_tree = false
proc_colors = true
proc_gradient = true
proc_per_core = false
proc_mem_bytes = true
proc_cpu_graphs = true
proc_info_smaps = false
proc_left = false
cpu_graph_upper = "total"
cpu_graph_lower = "total"
cpu_invert_lower = true
cpu_single_graph = false
cpu_bottom = false
show_uptime = true
check_temp = true
cpu_sensor = "Auto"
show_coretemp = true
cpu_core_map = ""
temp_scale = "celsius"
base_10_sizes = false
show_cpu_freq = true
clock_format = "%H:%M"
background_update = true
custom_cpu_name = ""
disks_filter = ""
mem_graphs = true
mem_below_net = false
zfs_arc_cached = true
show_swap = true
swap_disk = true
show_disks = false
only_physical = true
use_fstab = true
net_download = 100
net_upload = 100
net_auto = true
net_sync = true
net_iface = ""
show_battery = true
selected_battery = "Auto"
log_level = "WARNING"
EOF
cat > "$HOME/.config/btop/themes/crimson-moon.theme" <<'EOF'
# Crimson Moon for btop — Ash
theme[main_bg]="#0F0405"
theme[main_fg]="#F5E9E7"
theme[title]="#F5C97B"
theme[hi_fg]="#E5484D"
theme[selected_bg]="#E5484D"
theme[selected_fg]="#0F0405"
theme[inactive_fg]="#5C4A4D"
theme[graph_text]="#E8DAD8"
theme[meter_bg]="#2A1215"
theme[proc_misc]="#E879A6"
theme[cpu_box]="#E5484D"
theme[mem_box]="#7EE0A3"
theme[net_box]="#67E8F9"
theme[proc_box]="#F5C97B"
theme[div_line]="#3A1A1E"
theme[temp_start]="#7EE0A3"
theme[temp_mid]="#F5C97B"
theme[temp_end]="#FF3B30"
theme[cpu_start]="#5C2A30"
theme[cpu_mid]="#E5484D"
theme[cpu_end]="#FFD98A"
theme[free_start]="#1A0A0C"
theme[free_mid]="#2A1215"
theme[free_end]="#3A1A1E"
theme[cached_start]="#67E8F9"
theme[cached_mid]="#7AA2F7"
theme[cached_end]="#E879A6"
theme[available_start]="#7EE0A3"
theme[available_mid]="#95F2B8"
theme[available_end]="#FFD98A"
theme[used_start]="#E5484D"
theme[used_mid]="#FF6B6F"
theme[used_end]="#FFD98A"
theme[download_start]="#67E8F9"
theme[download_mid]="#7AA2F7"
theme[download_end]="#E879A6"
theme[upload_start]="#E879A6"
theme[upload_mid]="#E5484D"
theme[upload_end]="#FFD98A"
theme[process_start]="#F5C97B"
theme[process_mid]="#E5484D"
theme[process_end]="#FF3B30"
EOF
ok "btop crimson-moon theme"

cat > "$HOME/.config/yazi/yazi.toml" <<'EOF'
# Yazi — Crimson Moon file manager
[mgr]
ratio = [1, 3, 4]
sort_by = "natural"
sort_sensitive = false
sort_reverse = false
sort_dir_first = true
sort_translit = false
linemode = "size"
show_hidden = false
show_symlink = true
scrolloff = 5
mouse_events = ["click", "scroll", "touch", "move", "drag"]
title_format = "☾ {cwd}"

[preview]
wrap = "yes"
tab_size = 2
max_width = 1000
max_height = 1000
cache_dir = ""
image_filter = "triangle"
image_quality = 75
EOF
cat > "$HOME/.config/yazi/theme.toml" <<'EOF'
# Yazi theme — Crimson Moon
[mgr]
cwd = { fg = "#F5C97B", bold = true }
hovered = { fg = "#0F0405", bg = "#E5484D", bold = true }
preview_hovered = { underline = true }
find_keyword = { fg = "#FFD98A", bold = true, italic = true, underline = true }
find_position = { fg = "#E879A6", bold = true, italic = true }
marker_copied = { fg = "#7EE0A3", bg = "#7EE0A3" }
marker_cut = { fg = "#FF3B30", bg = "#FF3B30" }
marker_marked = { fg = "#67E8F9", bg = "#67E8F9" }
marker_selected = { fg = "#F5C97B", bg = "#F5C97B" }
count_copied = { fg = "#0F0405", bg = "#7EE0A3" }
count_cut = { fg = "#0F0405", bg = "#FF3B30" }
count_selected = { fg = "#0F0405", bg = "#F5C97B" }
border_symbol = "│"
border_style = { fg = "#5C2A30" }
syntect_theme = ""

[status]
separator_open = ""
separator_close = ""
separator_style = { fg = "#2A1215", bg = "#2A1215" }
progress_label = { fg = "#F5E9E7", bold = true }
progress_normal = { fg = "#E5484D", bg = "#2A1215" }
progress_error = { fg = "#FF3B30", bg = "#2A1215" }
perm_type = { fg = "#7AA2F7" }
perm_read = { fg = "#F5C97B" }
perm_write = { fg = "#FF6B6F" }
perm_exec = { fg = "#7EE0A3" }
perm_sep = { fg = "#5C4A4D" }

[mode]
normal_main = { fg = "#0F0405", bg = "#E5484D", bold = true }
normal_alt = { fg = "#E5484D", bg = "#2A1215" }
select_main = { fg = "#0F0405", bg = "#67E8F9", bold = true }
select_alt = { fg = "#67E8F9", bg = "#2A1215" }
unset_main = { fg = "#0F0405", bg = "#F5C97B", bold = true }
unset_alt = { fg = "#F5C97B", bg = "#2A1215" }

[filetype]
rules = [
  { mime = "image/*", fg = "#67E8F9" },
  { mime = "{audio,video}/*", fg = "#E879A6" },
  { mime = "application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}", fg = "#F5C97B" },
  { mime = "application/{pdf,doc,rtf}", fg = "#7EE0A3" },
  { url = "*", fg = "#F5E9E7" },
  { url = "*/", fg = "#E5484D", bold = true },
]
EOF
ok "yazi crimson theme"

cat > "$HOME/.config/lazygit/config.yml" <<'EOF'
# lazygit — Crimson Moon
gui:
  nerdFontsVersion: "3"
  showIcons: true
  showFileTree: true
  showRandomTip: false
  showBottomLine: false
  border: rounded
  theme:
    activeBorderColor:
      - "#E5484D"
      - bold
    inactiveBorderColor:
      - "#5C4A4D"
    searchingActiveBorderColor:
      - "#F5C97B"
      - bold
    optionsTextColor:
      - "#67E8F9"
    selectedLineBgColor:
      - "#2A1215"
    cherryPickedCommitBgColor:
      - "#3A1A1E"
    cherryPickedCommitFgColor:
      - "#F5C97B"
    unstagedChangesColor:
      - "#FF6B6F"
    defaultFgColor:
      - "#F5E9E7"
EOF
if command -v delta >/dev/null 2>&1; then
  cat >> "$HOME/.config/lazygit/config.yml" <<'EOF'
git:
  paging:
    colorArg: always
    pager: delta --dark --paging=never
EOF
  if command -v git >/dev/null 2>&1; then
    git config --global core.pager "delta"
    git config --global interactive.diffFilter "delta --color-only"
    git config --global delta.navigate true
    git config --global delta.side-by-side false
    git config --global delta.line-numbers true
    git config --global delta.syntax-theme "TwoDark"
    git config --global merge.conflictStyle "zdiff3"
  fi
  ok "lazygit + delta diffs wired into git"
else
  ok "lazygit crimson theme"
fi

# ---------- 6. tmux god edition ----------
step "6/9  tmux godly (session restore, popups, git status bar)"
mkdir -p "$HOME/.tmux/plugins"
if command -v git >/dev/null 2>&1; then
  for repo in tmux-plugins/tmux-resurrect tmux-plugins/tmux-continuum tmux-plugins/tmux-yank; do
    name="$(basename "$repo")"
    if [ -d "$HOME/.tmux/plugins/$name" ]; then
      ok "$name already there"
    elif git clone --depth 1 -q "https://github.com/$repo" "$HOME/.tmux/plugins/$name" 2>/dev/null; then
      ok "$name"
    else
      warn "$name clone failed — re-run later"
    fi
  done
fi

cat > "$HOME/.tmux.conf" <<'EOF'
# tmux — Anchestor GODLY · Crimson Moon
set -g default-terminal "screen-256color"
set -ga terminal-overrides ",screen-256color:Tc"
set -g default-shell /data/data/com.termux/files/usr/bin/zsh
set -g mouse on
set -g history-limit 100000
set -g base-index 1
setw -g pane-base-index 1
set -g renumber-windows on
set -sg escape-time 10
set -g focus-events on
setw -g aggressive-resize on
set -g set-titles on
set -g set-titles-string "☾ #S · #W"

# splits + windows keep the current folder
bind | split-window -h -c "#{pane_current_path}"
bind - split-window -v -c "#{pane_current_path}"
bind c new-window -c "#{pane_current_path}"
bind r source-file ~/.tmux.conf \; display "☾ tmux reloaded"
bind x kill-pane
bind X kill-window

# popups — full tools floating over your work
bind g display-popup -E -w 95% -h 90% -d "#{pane_current_path}" "lazygit"
bind m display-popup -E -w 95% -h 90% "btop"
bind f display-popup -E -w 95% -h 90% -d "#{pane_current_path}" "yazi"
bind e display-popup -E -w 95% -h 90% -d "#{pane_current_path}" "nvim"
bind s choose-tree -Zs
bind w choose-tree -Zw
bind a display-popup -E -w 90% -h 85% "anchestor menu"
bind t display-popup -E -w 80% -h 70% "anchestor todo; read -r _"
bind o display-popup -E -w 90% -h 85% "anchestor notes"
bind p display-popup -E -w 90% -h 85% "anchestor project"
bind S setw synchronize-panes \; display "☾ sync panes: #{?pane_synchronized,on,off}"
bind = select-layout tiled
bind + select-layout even-horizontal

# window + pane movement without prefix gymnastics
bind -n S-Left previous-window
bind -n S-Right next-window
bind -n M-Left resize-pane -L 3
bind -n M-Right resize-pane -R 3
bind -n M-Up resize-pane -U 2
bind -n M-Down resize-pane -D 2
bind h select-pane -L
bind j select-pane -D
bind k select-pane -U
bind l select-pane -R
bind z resize-pane -Z

# vi copy mode, yank goes to the Android clipboard when Termux:API is present
setw -g mode-keys vi
bind [ copy-mode
bind -T copy-mode-vi v send-keys -X begin-selection
bind -T copy-mode-vi y send-keys -X copy-pipe-and-cancel "termux-clipboard-set 2>/dev/null || cat > /dev/null"
bind -T copy-mode-vi Escape send-keys -X cancel

# status bar — session, windows, git branch, load, clock
set -g status-position bottom
set -g status-interval 5
set -g status-justify left
set -g status-style "bg=#120506,fg=#F5E9E7"
set -g status-left "#[fg=#0F0405,bg=#E5484D,bold] ☾ __ANCHESTOR_NAME__ · #S #[fg=#E5484D,bg=#120506] "
set -g status-left-length 40
set -g status-right "#[fg=#E879A6]⎇ #(cd '#{pane_current_path}' 2>/dev/null && git branch --show-current 2>/dev/null) #[fg=#5C4A4D]│ #[fg=#F5C97B]#(anchestor tmux-status 2>/dev/null) "
set -g status-right-length 100
set -g window-status-format "#[fg=#8A7378] #I:#W#F "
set -g window-status-current-format "#[fg=#0F0405,bg=#F5C97B,bold] #I:#W#F "
set -g window-status-activity-style "fg=#FF6B6F,bold"
setw -g monitor-activity on
set -g visual-activity off
set -g pane-border-status top
set -g pane-border-format "#[fg=#5C4A4D] #P #{pane_current_command} #{?pane_active,#[fg=#E5484D]●,○} "
set -g pane-border-style "fg=#3A1A1E"
set -g pane-active-border-style "fg=#E5484D"
set -g message-style "bg=#E5484D,fg=#0F0405,bold"
set -g mode-style "bg=#E5484D,fg=#0F0405,bold"
set -g clock-mode-colour "#E5484D"
set -g display-panes-active-colour "#E5484D"
set -g display-panes-colour "#5C4A4D"

# session save/restore — survive Termux restarts
set -g @resurrect-capture-pane-contents 'on'
set -g @resurrect-strategy-nvim 'session'
set -g @continuum-restore 'on'
set -g @continuum-save-interval '15'
if-shell "[ -f ~/.tmux/plugins/tmux-resurrect/resurrect.tmux ]" \
  "run-shell ~/.tmux/plugins/tmux-resurrect/resurrect.tmux"
if-shell "[ -f ~/.tmux/plugins/tmux-continuum/continuum.tmux ]" \
  "run-shell ~/.tmux/plugins/tmux-continuum/continuum.tmux"
if-shell "[ -f ~/.tmux/plugins/tmux-yank/yank.tmux ]" \
  "run-shell ~/.tmux/plugins/tmux-yank/yank.tmux"
EOF
sed -i "s/__ANCHESTOR_NAME__/$NAME/g" "$HOME/.tmux.conf"
ok "tmux godly config (prefix+a menu, g lazygit, m btop, f yazi, t todo, p project)"

# ---------- 7. zshrc god edition ----------
step "7/9  Shell godly (atuin, XP hook, bookmarks, widgets, functions)"
cat > "$HOME/.zshrc" <<'EOF'
# ============================================================
#  ~/.zshrc — Anchestor GODLY · Crimson Moon
#  Personal extras go in ~/.zshrc.local (loaded last, never
#  overwritten by the installer).
# ============================================================

export PATH="$HOME/bin:$HOME/.local/bin:$PATH"
# anchestor profile: name, github, city, theme, font
[ -f "$HOME/.config/anchestor/profile" ] && source "$HOME/.config/anchestor/profile"
export ANCHESTOR_NAME ANCHESTOR_GITHUB ANCHESTOR_CITY
export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less"
export LESS="-R"
export MANPAGER="nvim +Man!"
export LANG="${LANG:-en_US.UTF-8}"

# ----- history -----
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS
setopt AUTO_CD INTERACTIVE_COMMENTS NO_BEEP

# ----- completion -----
[ -d "$HOME/.zsh/zsh-completions/src" ] && fpath=("$HOME/.zsh/zsh-completions/src" $fpath)
autoload -Uz compinit
compinit -C
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*' group-name ''

# ----- keys -----
bindkey -e # anchestor-keys
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[f' forward-word
bindkey '^[b' backward-word

# ----- colours -----
export EZA_COLORS="di=1;38;5;203:ln=38;5;81:ex=1;38;5;114:*.md=38;5;221:*.json=38;5;221:*.sh=1;38;5;114:*.lua=38;5;81:*.kt=38;5;176"
export FZF_DEFAULT_OPTS="--height 55% --layout=reverse --border=rounded --info=inline \
--prompt='☾ ' --pointer='➜' --marker='●' \
--color=fg:#F5E9E7,bg:#0F0405,hl:#E5484D,fg+:#FFF5F2,bg+:#2A1215,hl+:#FF6B6F,info:#F5C97B,prompt:#E5484D,pointer:#E5484D,marker:#7EE0A3,spinner:#67E8F9,header:#8A7378,border:#5C2A30"
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:80 {} 2>/dev/null || eza -la --icons=auto {} 2>/dev/null || ls -la {}'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --icons=auto --color=always {} 2>/dev/null | head -50'"

# ----- aliases -----
if command -v eza >/dev/null 2>&1; then
  alias ls='eza --icons=auto --group-directories-first'
  alias ll='eza -lah --icons=auto --group-directories-first --git'
  alias la='eza -a --icons=auto --group-directories-first'
  alias lt='eza --tree --level=3 --icons=auto --group-directories-first'
else
  alias ll='ls -lah'; alias la='ls -a'
fi
command -v bat >/dev/null 2>&1 && alias cat='bat --paging=never'
alias v='nvim'; alias vi='nvim'; alias vim='nvim'
alias lg='lazygit'
alias top='btop'
alias md='glow -p'
alias ..='cd ..'; alias ...='cd ../..'; alias ....='cd ../../..'
alias cls='clear'
alias update='anchestor update'
alias gs='git status -sb'
alias gd='git diff'
alias gco='git checkout'
alias glog='git log --oneline --graph --decorate -20'
alias ports='ss -tlnp 2>/dev/null || netstat -tlnp 2>/dev/null'
alias myip='curl -s ifconfig.me; echo'
alias serve='anchestor serve'
alias weather='anchestor weather'
alias anc='anchestor'
alias menu='anchestor menu'

# ----- functions -----
mkcd() { mkdir -p "$1" && cd "$1"; }

extract() {
  case "$1" in
    *.tar.bz2) tar xjf "$1" ;;  *.tar.gz|*.tgz) tar xzf "$1" ;;
    *.tar.xz)  tar xJf "$1" ;;  *.tar) tar xf "$1" ;;
    *.zip)     unzip "$1" ;;    *.gz) gunzip "$1" ;;
    *.7z)      7z x "$1" ;;     *.rar) unrar x "$1" ;;
    *) echo "Don't know how to extract: $1" ;;
  esac
}

# yazi file manager — q quits and leaves you in that folder
y() {
  local tmp cwd
  tmp="$(mktemp -t yazi-cwd.XXXXXX)"
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

# fuzzy-find a file, preview it, open in Neovim
ff() {
  local file
  file="$(fd --type f --hidden --exclude .git --exclude node_modules 2>/dev/null | \
    fzf --preview 'bat --color=always --style=numbers --line-range=:100 {} 2>/dev/null')"
  [ -n "$file" ] && nvim "$file"
}

# fuzzy cd into any folder under home
fcd() {
  local dir
  dir="$(fd --type d --hidden --exclude .git --exclude node_modules . "$HOME" 2>/dev/null | \
    fzf --preview 'eza --tree --level=2 --icons=auto --color=always {} 2>/dev/null | head -50')"
  [ -n "$dir" ] && cd "$dir"
}

# pick a project, land in its Anchestor workspace
tp() { anchestor project; }

# kill a process by fuzzy name
fkill() {
  local pid
  pid="$(ps -ef 2>/dev/null | sed 1d | fzf -m --prompt='☾ kill ' | awk '{print $2}')"
  [ -n "$pid" ] && echo "$pid" | xargs kill -"${1:-9}"
}


# ----- anchestor widgets: Ctrl-G folder jump, Ctrl-O open file -----
anchestor-cd-widget() {
  local dir
  dir="$(zoxide query -l 2>/dev/null | fzf --prompt='☾ jump ' --height 50% \
    --layout=reverse --border=rounded \
    --preview 'eza -1 --icons=auto --color=always {} 2>/dev/null | head -30')"
  if [ -n "$dir" ]; then
    BUFFER="cd ${(q)dir}"
    zle accept-line
  else
    zle reset-prompt
  fi
}
zle -N anchestor-cd-widget
bindkey '^G' anchestor-cd-widget

anchestor-open-widget() {
  local file
  file="$(fd --type f --hidden --exclude .git --exclude node_modules 2>/dev/null | \
    fzf --prompt='☾ open ' --height 60% --layout=reverse --border=rounded \
      --preview 'bat --color=always --style=numbers --line-range=:80 {} 2>/dev/null')"
  if [ -n "$file" ]; then
    BUFFER="nvim ${(q)file}"
    zle accept-line
  else
    zle reset-prompt
  fi
}
zle -N anchestor-open-widget
bindkey '^O' anchestor-open-widget

# ----- long-command notification (30s+) via Termux:API when present -----
typeset -g _anchestor_cmd_start=0 _anchestor_cmd_name=""
_anchestor_preexec() {
  _anchestor_cmd_start=$EPOCHSECONDS
  _anchestor_cmd_name="${1%% *}"
}
_anchestor_precmd() {
  if [ "$_anchestor_cmd_start" -gt 0 ]; then
    local took=$((EPOCHSECONDS - _anchestor_cmd_start))
    if [ "$took" -ge 30 ] && command -v termux-notification >/dev/null 2>&1; then
      termux-notification --title "Anchestor" \
        --content "${_anchestor_cmd_name} finished in ${took}s, ${ANCHESTOR_NAME:-Ash}" \
        >/dev/null 2>&1 &
    fi
    _anchestor_cmd_start=0
  fi
}
autoload -Uz add-zsh-hook
add-zsh-hook preexec _anchestor_preexec
add-zsh-hook precmd _anchestor_precmd


# ----- GODLY shell layer -----
# terminal title follows you: ☾ name · folder
_anchestor_title() {
  printf '\033]0;☾ %s · %s\007' "${ANCHESTOR_NAME:-Ash}" "${PWD/#$HOME/~}"
}
add-zsh-hook precmd _anchestor_title

# XP: every command earns, level-ups celebrate (pure zsh, no spawn)
_anchestor_xp_hook() {
  [ "${ANCHESTOR_XP:-on}" = "on" ] || return 0
  local state="$HOME/.config/anchestor/state"
  [ -f "$state" ] || return 0
  local xp=0 cmds=0 streak=0 last="" focus=0 todos=0 ach="" themes="" backup=""
  local line
  while IFS= read -r line; do
    case "$line" in
      XP=*) xp="${line#XP=}" ;;
      COMMANDS_RUN=*) cmds="${line#COMMANDS_RUN=}" ;;
      STREAK=*) streak="${line#STREAK=}" ;;
      LAST_DAY=*) last="${line#LAST_DAY=}" ;;
      FOCUS_MINUTES=*) focus="${line#FOCUS_MINUTES=}" ;;
      TODOS_DONE=*) todos="${line#TODOS_DONE=}" ;;
      ACHIEVEMENTS=*) ach="${line#ACHIEVEMENTS=}" ;;
      THEMES_TRIED=*) themes="${line#THEMES_TRIED=}" ;;
      LAST_BACKUP_DAY=*) backup="${line#LAST_BACKUP_DAY=}" ;;
    esac
  done < "$state"
  case "$xp" in ''|*[!0-9]*) xp=0 ;; esac
  case "$cmds" in ''|*[!0-9]*) cmds=0 ;; esac
  local lvl_before=1
  while [ "$xp" -ge $((50 * lvl_before * lvl_before)) ]; do lvl_before=$((lvl_before + 1)); done
  xp=$((xp + 1)); cmds=$((cmds + 1))
  local lvl_after=1
  while [ "$xp" -ge $((50 * lvl_after * lvl_after)) ]; do lvl_after=$((lvl_after + 1)); done
  {
    printf 'XP=%s\n' "$xp"
    printf 'COMMANDS_RUN=%s\n' "$cmds"
    printf 'STREAK=%s\n' "$streak"
    printf 'LAST_DAY=%s\n' "$last"
    printf 'FOCUS_MINUTES=%s\n' "$focus"
    printf 'TODOS_DONE=%s\n' "$todos"
    printf 'ACHIEVEMENTS=%s\n' "$ach"
    printf 'THEMES_TRIED=%s\n' "$themes"
    printf 'LAST_BACKUP_DAY=%s\n' "$backup"
  } > "$state"
  if [ "$lvl_after" -gt "$lvl_before" ]; then
    printf '\n  \033[1;38;2;245;201;123m☾ LEVEL UP, %s!\033[0m Level %s — anchestor stats\n\n' \
      "${ANCHESTOR_NAME:-Ash}" "$lvl_after"
    command -v termux-vibrate >/dev/null 2>&1 && termux-vibrate -d 200 2>/dev/null
  fi
}
add-zsh-hook precmd _anchestor_xp_hook

# command-not-found: suggest, don't just fail
command_not_found_handler() {
  printf '  \033[38;2;229;72;77m☾\033[0m %s: not found, %s\n' "$1" "${ANCHESTOR_NAME:-Ash}"
  case "$1" in
    anch*) echo "    Did you mean: anchestor (menu) · anchestor help" ;;
    gti|gut) echo "    Did you mean: git" ;;
    py|python3) echo "    Try: python" ;;
    nv|nvi) echo "    Did you mean: nvim (or v)" ;;
    *) echo "    Install it: pkg install $1 · search: pkg search $1" ;;
  esac
  return 127
}

# bookmarks: mark <name> here, jump <name> anywhere, marks lists
ANCHESTOR_MARKS="$HOME/.config/anchestor/bookmarks"
mark() {
  mkdir -p "$(dirname "$ANCHESTOR_MARKS")"; touch "$ANCHESTOR_MARKS"
  local name="${1:-$(basename "$PWD")}"
  sed -i "/^$name|/d" "$ANCHESTOR_MARKS"
  printf '%s|%s\n' "$name" "$PWD" >> "$ANCHESTOR_MARKS"
  echo "☾ marked $name -> $PWD"
}
jump() {
  [ -f "$ANCHESTOR_MARKS" ] || { echo "No bookmarks yet. mark <name> first."; return 1; }
  local dir
  if [ -n "${1:-}" ]; then
    dir="$(grep "^$1|" "$ANCHESTOR_MARKS" | head -1 | cut -d'|' -f2-)"
  else
    dir="$(cat "$ANCHESTOR_MARKS" | fzf --prompt='☾ jump ' --delimiter='|' \
      --with-nth=1,2 --height 50% --layout=reverse --border=rounded | cut -d'|' -f2-)"
  fi
  [ -n "$dir" ] && cd "$dir" || echo "No such bookmark: ${1:-}"
}
marks() {
  [ -f "$ANCHESTOR_MARKS" ] && column -t -s'|' "$ANCHESTOR_MARKS" || echo "No bookmarks yet."
}
unmark() {
  [ -f "$ANCHESTOR_MARKS" ] && sed -i "/^${1:-}|/d" "$ANCHESTOR_MARKS" && echo "Unmarked: ${1:-}"
}
anchestor-bookmark-widget() {
  [ -f "$ANCHESTOR_MARKS" ] || { zle reset-prompt; return; }
  local dir
  dir="$(cat "$ANCHESTOR_MARKS" | fzf --prompt='☾ bookmark ' --delimiter='|' \
    --with-nth=1,2 --height 50% --layout=reverse --border=rounded | cut -d'|' -f2-)"
  if [ -n "$dir" ]; then
    BUFFER="cd ${(q)dir}"
    zle accept-line
  else
    zle reset-prompt
  fi
}
zle -N anchestor-bookmark-widget
bindkey '^[m' anchestor-bookmark-widget

# Android bridges (Termux:API when present, graceful otherwise)
copy() {
  if command -v termux-clipboard-set >/dev/null 2>&1; then
    if [ -n "${1:-}" ]; then printf '%s' "$*" | termux-clipboard-set
    else termux-clipboard-set; fi
    echo "☾ copied"
  else echo "Need Termux:API for clipboard"; return 1; fi
}
paste() {
  command -v termux-clipboard-get >/dev/null 2>&1 && termux-clipboard-get \
    || { echo "Need Termux:API for clipboard"; return 1; }
}
open() {
  command -v termux-open >/dev/null 2>&1 && termux-open "${1:-.}" \
    || { echo "Need Termux:API to open files"; return 1; }
}
share() {
  command -v termux-share >/dev/null 2>&1 && termux-share "${1:-.}" \
    || { echo "Need Termux:API to share"; return 1; }
}

# suffix + global aliases
alias -s md='glow -p'
alias -s json='nvim'
alias -s txt='nvim'
alias -g G='| grep'
alias -g L='| less'
alias -g H='| head'
alias -g T='| tail'

# godly shortcuts
alias stats='anchestor stats'
alias settings='anchestor settings'
alias clock='anchestor clock'
alias cal2='anchestor calendar'

# ----- tools -----
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"
command -v direnv >/dev/null 2>&1 && eval "$(direnv hook zsh)"
for f in "$PREFIX/share/fzf/key-bindings.zsh" "$PREFIX/share/fzf/completion.zsh"; do
  [ -f "$f" ] && source "$f"
done
# atuin takes over Ctrl-R with the full history UI (up-arrow stays substring search)
command -v atuin >/dev/null 2>&1 && eval "$(atuin init zsh --disable-up-arrow)"
command -v starship >/dev/null 2>&1 && eval "$(starship init zsh)"

# ----- plugins (order matters: fzf-tab, autosuggest, substring, highlight last) -----
[ -f "$HOME/.zsh/fzf-tab/fzf-tab.plugin.zsh" ] && source "$HOME/.zsh/fzf-tab/fzf-tab.plugin.zsh"
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --icons=auto --color=always $realpath 2>/dev/null'
zstyle ':fzf-tab:complete:*:*' fzf-preview 'bat --color=always --style=numbers --line-range=:60 $realpath 2>/dev/null || eza -1 --icons=auto --color=always $realpath 2>/dev/null'
zstyle ':fzf-tab:*' switch-group '<' '>'
zstyle ':fzf-tab:*' fzf-flags --color=fg:#F5E9E7,bg:#0F0405,hl:#E5484D,fg+:#FFF5F2,bg+:#2A1215,hl+:#FF6B6F,border:#5C2A30

export ZSH_AUTOSUGGEST_STRATEGY=(history completion)
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6B5559'
[ -f "$HOME/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh" ] && \
  source "$HOME/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh"

export HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_FOUND='bg=#E5484D,fg=#0F0405,bold'
export HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_NOT_FOUND='fg=#5C4A4D'
if [ -f "$HOME/.zsh/zsh-history-substring-search/zsh-history-substring-search.zsh" ]; then
  source "$HOME/.zsh/zsh-history-substring-search/zsh-history-substring-search.zsh"
  bindkey '^[[A' history-substring-search-up
  bindkey '^[[B' history-substring-search-down
else
  bindkey '^[[A' history-beginning-search-backward
  bindkey '^[[B' history-beginning-search-forward
fi

[ -f "$HOME/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ] && \
  source "$HOME/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]='fg=#7EE0A3,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#7EE0A3,bold'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#67E8F9,bold'
ZSH_HIGHLIGHT_STYLES[function]='fg=#E879A6,bold'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#FF3B30,bold'
ZSH_HIGHLIGHT_STYLES[path]='fg=#F5C97B,underline'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#FFD98A'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#FFD98A'
ZSH_HIGHLIGHT_STYLES[comment]='fg=#5C4A4D,italic'

# ----- your own stuff -----
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

# ----- startup (not inside tmux panes) -----
if [[ -o interactive && -z "${TMUX:-}" && -z "${ANCHESTOR_NO_BANNER:-}" ]]; then
  if [ "${ANCHESTOR_AUTO_TMUX:-off}" = "on" ] && command -v tmux >/dev/null 2>&1; then
    exec tmux new-session -A -s anchestor
  fi
  command -v anchestor >/dev/null 2>&1 && anchestor banner 2>/dev/null # anchestor-startup
fi
EOF
# bake the wizard's startup + keybinding choices into .zshrc
case "$STARTUP" in
  intro) STARTUP_CMD="anchestor intro" ;;
  minimal) STARTUP_CMD="anchestor banner --minimal" ;;
  silent) STARTUP_CMD=":" ;;
  *) STARTUP_CMD="anchestor banner" ;;
esac
sed -i "s|.*# anchestor-startup|  command -v anchestor >/dev/null 2>\&1 \&\& $STARTUP_CMD 2>/dev/null # anchestor-startup|" "$HOME/.zshrc"
if [ "$KEYS" = "vi" ]; then
  sed -i "s|.*# anchestor-keys|bindkey -v # anchestor-keys|" "$HOME/.zshrc"
fi
ok "zsh godly config (startup: $STARTUP, keys: $KEYS)"

if ! grep -q "Anchestor prompt" "$HOME/.bashrc" 2>/dev/null; then
  cat >> "$HOME/.bashrc" <<'EOF'

# Anchestor prompt (bash fallback)
command -v starship >/dev/null 2>&1 && eval "$(starship init bash)"
EOF
fi

# ---------- 8. Neovim editor build ----------
if [ "$NO_EDITOR" = "0" ]; then
step "8/9  Neovim editor (Crimson Moon colorscheme + plugins)"
mkdir -p "$HOME/.config/nvim/colors" "$HOME/.config/nvim/lua"

cat > "$HOME/.config/nvim/colors/crimson-moon.lua" <<'EOF'
-- crimson-moon.lua — Ash's colorscheme, matched to the terminal
vim.o.background = "dark"
vim.g.colors_name = "crimson-moon"

local c = {
  bg = "#0F0405", bg_alt = "#120506", bg_float = "#180709",
  bg_highlight = "#2A1215", bg_visual = "#3A1A1E",
  fg = "#F5E9E7", fg_dim = "#C9B8B5", fg_dark = "#8A7378",
  comment = "#6B5559", border = "#5C2A30",
  crimson = "#E5484D", crimson_bright = "#FF6B6F", red = "#FF3B30",
  gold = "#F5C97B", gold_bright = "#FFD98A", orange = "#FF9E64",
  green = "#7EE0A3", cyan = "#67E8F9", blue = "#7AA2F7",
  pink = "#E879A6", purple = "#C792EA", teal = "#4DE3C2",
}

local function hi(group, opts) vim.api.nvim_set_hl(0, group, opts) end

-- core UI
hi("Normal", { fg = c.fg, bg = c.bg })
hi("NormalNC", { fg = c.fg_dim, bg = c.bg })
hi("NormalFloat", { fg = c.fg, bg = c.bg_float })
hi("FloatBorder", { fg = c.crimson, bg = c.bg_float })
hi("FloatTitle", { fg = c.gold, bg = c.bg_float, bold = true })
hi("Cursor", { fg = c.bg, bg = c.crimson })
hi("CursorLine", { bg = c.bg_alt })
hi("CursorLineNr", { fg = c.crimson, bold = true })
hi("LineNr", { fg = c.comment })
hi("SignColumn", { bg = c.bg })
hi("FoldColumn", { fg = c.comment, bg = c.bg })
hi("Folded", { fg = c.fg_dark, bg = c.bg_highlight, italic = true })
hi("Visual", { bg = c.bg_visual })
hi("Search", { fg = c.bg, bg = c.gold, bold = true })
hi("IncSearch", { fg = c.bg, bg = c.crimson_bright, bold = true })
hi("CurSearch", { fg = c.bg, bg = c.crimson, bold = true })
hi("MatchParen", { fg = c.gold_bright, bg = c.bg_visual, bold = true })
hi("Pmenu", { fg = c.fg, bg = c.bg_float })
hi("PmenuSel", { fg = c.bg, bg = c.crimson, bold = true })
hi("PmenuSbar", { bg = c.bg_highlight })
hi("PmenuThumb", { bg = c.crimson })
hi("StatusLine", { fg = c.fg, bg = c.bg_alt })
hi("StatusLineNC", { fg = c.fg_dark, bg = c.bg_alt })
hi("TabLine", { fg = c.fg_dark, bg = c.bg_alt })
hi("TabLineSel", { fg = c.bg, bg = c.crimson, bold = true })
hi("TabLineFill", { bg = c.bg_alt })
hi("WinSeparator", { fg = c.border, bg = c.bg })
hi("VertSplit", { fg = c.border, bg = c.bg })
hi("ColorColumn", { bg = c.bg_alt })
hi("NonText", { fg = c.comment })
hi("SpecialKey", { fg = c.comment })
hi("Whitespace", { fg = "#2E1B1E" })
hi("EndOfBuffer", { fg = c.bg })
hi("Title", { fg = c.gold, bold = true })
hi("Directory", { fg = c.crimson, bold = true })
hi("ErrorMsg", { fg = c.red, bold = true })
hi("WarningMsg", { fg = c.gold, bold = true })
hi("MoreMsg", { fg = c.green })
hi("Question", { fg = c.cyan })
hi("WildMenu", { fg = c.bg, bg = c.crimson, bold = true })
hi("QuickFixLine", { bg = c.bg_highlight, bold = true })

-- syntax
hi("Comment", { fg = c.comment, italic = true })
hi("Constant", { fg = c.orange })
hi("String", { fg = c.green })
hi("Character", { fg = c.green })
hi("Number", { fg = c.orange })
hi("Boolean", { fg = c.orange, bold = true })
hi("Float", { fg = c.orange })
hi("Identifier", { fg = c.fg })
hi("Function", { fg = c.pink, bold = true })
hi("Statement", { fg = c.crimson, bold = true })
hi("Conditional", { fg = c.crimson, bold = true })
hi("Repeat", { fg = c.crimson, bold = true })
hi("Label", { fg = c.crimson })
hi("Operator", { fg = c.cyan })
hi("Keyword", { fg = c.crimson, bold = true })
hi("Exception", { fg = c.crimson, bold = true })
hi("PreProc", { fg = c.purple })
hi("Include", { fg = c.purple })
hi("Define", { fg = c.purple })
hi("Macro", { fg = c.purple })
hi("Type", { fg = c.cyan, bold = true })
hi("StorageClass", { fg = c.crimson })
hi("Structure", { fg = c.cyan })
hi("Typedef", { fg = c.cyan })
hi("Special", { fg = c.gold })
hi("SpecialChar", { fg = c.gold_bright })
hi("Tag", { fg = c.crimson })
hi("Delimiter", { fg = c.fg_dim })
hi("Underlined", { fg = c.blue, underline = true })
hi("Todo", { fg = c.bg, bg = c.gold, bold = true })
hi("Error", { fg = c.red, bold = true })

-- treesitter captures
hi("@variable", { fg = c.fg })
hi("@variable.builtin", { fg = c.pink, italic = true })
hi("@variable.parameter", { fg = c.gold, italic = true })
hi("@variable.member", { fg = c.teal })
hi("@property", { fg = c.teal })
hi("@function", { fg = c.pink, bold = true })
hi("@function.call", { fg = c.pink })
hi("@function.builtin", { fg = c.pink, italic = true })
hi("@method", { fg = c.pink })
hi("@constructor", { fg = c.cyan, bold = true })
hi("@keyword", { fg = c.crimson, bold = true })
hi("@keyword.function", { fg = c.crimson, bold = true })
hi("@keyword.return", { fg = c.crimson_bright, bold = true, italic = true })
hi("@keyword.operator", { fg = c.crimson })
hi("@string", { fg = c.green })
hi("@string.escape", { fg = c.gold_bright })
hi("@number", { fg = c.orange })
hi("@boolean", { fg = c.orange, bold = true })
hi("@constant", { fg = c.orange })
hi("@constant.builtin", { fg = c.orange, bold = true })
hi("@type", { fg = c.cyan, bold = true })
hi("@type.builtin", { fg = c.cyan, italic = true })
hi("@comment", { fg = c.comment, italic = true })
hi("@tag", { fg = c.crimson, bold = true })
hi("@tag.attribute", { fg = c.gold, italic = true })
hi("@tag.delimiter", { fg = c.fg_dark })
hi("@punctuation.bracket", { fg = c.fg_dim })
hi("@punctuation.delimiter", { fg = c.fg_dark })
hi("@operator", { fg = c.cyan })
hi("@namespace", { fg = c.gold })
hi("@module", { fg = c.gold })
hi("@label", { fg = c.crimson })
hi("@attribute", { fg = c.purple, italic = true })

-- diagnostics + diff
hi("DiagnosticError", { fg = c.red })
hi("DiagnosticWarn", { fg = c.gold })
hi("DiagnosticInfo", { fg = c.cyan })
hi("DiagnosticHint", { fg = c.teal })
hi("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
hi("DiagnosticUnderlineWarn", { undercurl = true, sp = c.gold })
hi("DiagnosticUnderlineInfo", { undercurl = true, sp = c.cyan })
hi("DiagnosticUnderlineHint", { undercurl = true, sp = c.teal })
hi("DiffAdd", { fg = c.green, bg = "#0E2016" })
hi("DiffChange", { fg = c.gold, bg = "#241A08" })
hi("DiffDelete", { fg = c.red, bg = "#2A0A0C" })
hi("DiffText", { fg = c.gold_bright, bg = "#3A2A0A", bold = true })
hi("GitSignsAdd", { fg = c.green })
hi("GitSignsChange", { fg = c.gold })
hi("GitSignsDelete", { fg = c.red })

-- plugins
hi("TelescopeNormal", { fg = c.fg, bg = c.bg_float })
hi("TelescopeBorder", { fg = c.border, bg = c.bg_float })
hi("TelescopePromptNormal", { fg = c.fg, bg = c.bg_highlight })
hi("TelescopePromptBorder", { fg = c.crimson, bg = c.bg_highlight })
hi("TelescopePromptTitle", { fg = c.bg, bg = c.crimson, bold = true })
hi("TelescopePreviewTitle", { fg = c.bg, bg = c.gold, bold = true })
hi("TelescopeResultsTitle", { fg = c.bg, bg = c.pink, bold = true })
hi("TelescopeSelection", { fg = c.fg, bg = c.bg_visual, bold = true })
hi("TelescopeMatching", { fg = c.crimson_bright, bold = true })
hi("NvimTreeNormal", { fg = c.fg, bg = c.bg_alt })
hi("NvimTreeNormalNC", { fg = c.fg_dim, bg = c.bg_alt })
hi("NvimTreeFolderName", { fg = c.crimson, bold = true })
hi("NvimTreeOpenedFolderName", { fg = c.crimson_bright, bold = true })
hi("NvimTreeRootFolder", { fg = c.gold, bold = true })
hi("NvimTreeGitDirty", { fg = c.gold })
hi("NvimTreeGitNew", { fg = c.green })
hi("NvimTreeGitDeleted", { fg = c.red })
hi("NvimTreeIndentMarker", { fg = c.border })
hi("AlphaHeader", { fg = c.crimson, bold = true })
hi("AlphaButtons", { fg = c.fg })
hi("AlphaShortcut", { fg = c.gold, bold = true })
hi("AlphaFooter", { fg = c.comment, italic = true })
hi("WhichKey", { fg = c.crimson, bold = true })
hi("WhichKeyGroup", { fg = c.gold })
hi("WhichKeyDesc", { fg = c.fg })
hi("WhichKeyFloat", { bg = c.bg_float })
hi("WhichKeyBorder", { fg = c.border, bg = c.bg_float })
hi("IblIndent", { fg = "#2E1B1E" })
hi("IblScope", { fg = c.crimson })
hi("NotifyERRORBorder", { fg = c.red })
hi("NotifyWARNBorder", { fg = c.gold })
hi("NotifyINFOBorder", { fg = c.crimson })
hi("NotifyERRORTitle", { fg = c.red, bold = true })
hi("NotifyWARNTitle", { fg = c.gold, bold = true })
hi("NotifyINFOTitle", { fg = c.crimson, bold = true })
hi("LazyNormal", { fg = c.fg, bg = c.bg_float })
hi("LazyButton", { fg = c.fg, bg = c.bg_highlight })
hi("LazyButtonActive", { fg = c.bg, bg = c.crimson, bold = true })
hi("LazyH1", { fg = c.bg, bg = c.crimson, bold = true })
hi("LazyH2", { fg = c.gold, bold = true })
hi("CmpItemAbbrMatch", { fg = c.crimson_bright, bold = true })
hi("CmpItemAbbrMatchFuzzy", { fg = c.crimson_bright, bold = true })
hi("CmpItemKindFunction", { fg = c.pink })
hi("CmpItemKindMethod", { fg = c.pink })
hi("CmpItemKindVariable", { fg = c.teal })
hi("CmpItemKindKeyword", { fg = c.crimson })
hi("CmpItemKindSnippet", { fg = c.gold })
hi("FlashLabel", { fg = c.bg, bg = c.gold, bold = true })
hi("FlashMatch", { fg = c.fg, bg = c.bg_visual })
hi("FlashCurrent", { fg = c.bg, bg = c.crimson, bold = true })
EOF
ok "crimson-moon colorscheme"

cat > "$HOME/.config/nvim/init.lua" <<'EOF'
-- ============================================================
--  Neovim — Anchestor GODLY · Crimson Moon
--  Space = leader. Space ff find files, Space fg grep,
--  Space e tree, s flash jump, Ctrl-\ floating terminal.
--  Plugins managed by lazy.nvim (:Lazy to inspect/update).
-- ============================================================

vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.colorcolumn = "100"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.linebreak = true
opt.breakindent = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.undofile = true
opt.swapfile = false
opt.backup = false
opt.updatetime = 250
opt.timeoutlen = 400
opt.splitbelow = true
opt.splitright = true
opt.laststatus = 3
opt.showtabline = 2
opt.cmdheight = 1
opt.pumheight = 12
opt.completeopt = { "menu", "menuone", "noselect" }
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.fillchars = { eob = " ", fold = " ", foldopen = "▾", foldclose = "▸" }
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.title = true
opt.titlestring = "☾ %F"

-- OSC52 clipboard: yank in Neovim lands on the Android clipboard
if vim.fn.has("nvim-0.10") == 1 then
  local osc52 = require("vim.ui.clipboard.osc52")
  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
    paste = { ["+"] = osc52.paste("+"), ["*"] = osc52.paste("*") },
  }
end

-- diagnostics: moon-styled
vim.diagnostic.config({
  virtual_text = { prefix = "●", spacing = 2 },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "✘",
      [vim.diagnostic.severity.WARN] = "▲",
      [vim.diagnostic.severity.INFO] = "●",
      [vim.diagnostic.severity.HINT] = "◆",
    },
  },
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = { border = "rounded", source = true },
})

local map = vim.keymap.set
map("i", "jk", "<Esc>", { desc = "Escape insert mode" })
map("n", "<C-s>", "<cmd>w<CR>", { desc = "Save file" })
map("i", "<C-s>", "<Esc><cmd>w<CR>a", { desc = "Save file" })
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit" })
map("n", "<leader>Q", "<cmd>qa<CR>", { desc = "Quit all" })
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })
map("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Taller window" })
map("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Shorter window" })
map("n", "<C-Left>", "<cmd>vertical resize -3<CR>", { desc = "Narrower window" })
map("n", "<C-Right>", "<cmd>vertical resize +3<CR>", { desc = "Wider window" })
map("n", "<Tab>", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>x", "<cmd>bdelete<CR>", { desc = "Close buffer" })
map("v", "<", "<gv", { desc = "Indent left, keep selection" })
map("v", ">", ">gv", { desc = "Indent right, keep selection" })
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
map("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = "Down (wrapped lines)" })
map("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = "Up (wrapped lines)" })
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<leader>u", "<cmd>Lazy<CR>", { desc = "Plugin manager" })

-- bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    { "nvim-tree/nvim-web-devicons", lazy = true },
    { "nvim-lua/plenary.nvim", lazy = true },

    -- dashboard
    {
      "goolord/alpha-nvim",
      event = "VimEnter",
      dependencies = { "nvim-tree/nvim-web-devicons" },
      config = function()
        local alpha = require("alpha")
        local dashboard = require("alpha.themes.dashboard")
        -- owner name from the Anchestor profile
        local owner = "ASH"
        local profile = io.open(vim.fn.expand("~/.config/anchestor/profile"), "r")
        if profile then
          for line in profile:lines() do
            local found = line:match("^ANCHESTOR_NAME='?(.-)'?$")
              or line:match('^ANCHESTOR_NAME="?(.-)"?$')
            if found and found ~= "" then owner = found:gsub("\\ ", " "):gsub("\\", ""):upper() end
          end
          profile:close()
        end
        local spaced = owner:sub(1, 14):gsub(".", "%1 "):gsub("%s+$", "")
        local hour = tonumber(os.date("%H"))
        local greeting = (hour < 5 and "Burning the midnight oil")
          or (hour < 12 and "Good morning")
          or (hour < 17 and "Good afternoon")
          or (hour < 21 and "Good evening")
          or "Good night"
        dashboard.section.header.val = {
          "        ☾",
          "   █████╗ ███████╗██╗  ██╗",
          "  ██╔══██╗██╔════╝██║  ██║",
          "  ███████║███████╗███████║",
          "  ██╔══██║╚════██║██╔══██║",
          "  ██║  ██║███████║██║  ██║",
          "  ╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝",
          "   A N C H E S T O R   G O D L Y",
          "   " .. spaced,
          "   " .. greeting .. ", " .. owner:sub(1, 1) .. owner:sub(2):lower(),
        }
        dashboard.section.header.opts.hl = "AlphaHeader"
        dashboard.section.buttons.val = {
          dashboard.button("f", "  Find file", "<cmd>Telescope find_files<CR>"),
          dashboard.button("g", "  Live grep", "<cmd>Telescope live_grep<CR>"),
          dashboard.button("r", "  Recent files", "<cmd>Telescope oldfiles<CR>"),
          dashboard.button("e", "  File tree", "<cmd>NvimTreeToggle<CR>"),
          dashboard.button("s", "  Restore session", "<cmd>lua require('persistence').load()<CR>"),
          dashboard.button("p", "  Projects (folders)", "<cmd>Telescope find_files cwd=~<CR>"),
          dashboard.button("c", "  Edit config", "<cmd>e ~/.config/nvim/init.lua<CR>"),
          dashboard.button("l", "  Plugins (Lazy)", "<cmd>Lazy<CR>"),
          dashboard.button("q", "  Quit", "<cmd>qa<CR>"),
        }
        local stats = require("lazy").stats()
        local open_todos = 0
        local todo_file = io.open(vim.fn.expand("~/.config/anchestor/todo.txt"), "r")
        if todo_file then
          for line in todo_file:lines() do
            if line:match("^%[ %]") then open_todos = open_todos + 1 end
          end
          todo_file:close()
        end
        local xp, streak = 0, 0
        local state = io.open(vim.fn.expand("~/.config/anchestor/state"), "r")
        if state then
          for line in state:lines() do
            xp = tonumber(line:match("^XP=(%d+)")) or xp
            streak = tonumber(line:match("^STREAK=(%d+)")) or streak
          end
          state:close()
        end
        local level = 1
        while xp >= 50 * level * level do level = level + 1 end
        dashboard.section.footer.val = string.format(
          "☾ Lv%d · %d XP · %d day streak · %d plugins · %d todos · %s",
          level, xp, streak, stats.count, open_todos, os.date("%a %d %b %H:%M"))
        dashboard.section.footer.opts.hl = "AlphaFooter"
        alpha.setup(dashboard.opts)
      end,
    },

    -- buffer tabs
    {
      "akinsho/bufferline.nvim",
      version = "*",
      event = "VeryLazy",
      dependencies = { "nvim-tree/nvim-web-devicons" },
      opts = {
        options = {
          mode = "buffers",
          separator_style = "slant",
          diagnostics = "nvim_lsp",
          show_buffer_close_icons = true,
          show_close_icon = false,
          always_show_bufferline = true,
          offsets = {
            { filetype = "NvimTree", text = "☾ Files", text_align = "left", separator = true },
          },
        },
        highlights = {
          fill = { bg = "#120506" },
          background = { fg = "#8A7378", bg = "#120506" },
          buffer_selected = { fg = "#0F0405", bg = "#E5484D", bold = true, italic = false },
          buffer_visible = { fg = "#F5E9E7", bg = "#2A1215" },
          separator = { fg = "#120506", bg = "#120506" },
          separator_selected = { fg = "#120506", bg = "#E5484D" },
          separator_visible = { fg = "#120506", bg = "#2A1215" },
          modified_selected = { fg = "#0F0405", bg = "#E5484D" },
          modified = { fg = "#F5C97B", bg = "#120506" },
          duplicate_selected = { fg = "#0F0405", bg = "#E5484D", italic = true },
          duplicate = { fg = "#8A7378", bg = "#120506", italic = true },
        },
      },
    },

    -- statusline
    {
      "nvim-lualine/lualine.nvim",
      event = "VeryLazy",
      dependencies = { "nvim-tree/nvim-web-devicons" },
      config = function()
        local crimson = {
          normal = {
            a = { fg = "#0F0405", bg = "#E5484D", gui = "bold" },
            b = { fg = "#F5E9E7", bg = "#2A1215" },
            c = { fg = "#C9B8B5", bg = "#120506" },
          },
          insert = {
            a = { fg = "#0F0405", bg = "#7EE0A3", gui = "bold" },
            b = { fg = "#F5E9E7", bg = "#2A1215" },
            c = { fg = "#C9B8B5", bg = "#120506" },
          },
          visual = {
            a = { fg = "#0F0405", bg = "#F5C97B", gui = "bold" },
            b = { fg = "#F5E9E7", bg = "#2A1215" },
            c = { fg = "#C9B8B5", bg = "#120506" },
          },
          replace = {
            a = { fg = "#0F0405", bg = "#FF3B30", gui = "bold" },
            b = { fg = "#F5E9E7", bg = "#2A1215" },
            c = { fg = "#C9B8B5", bg = "#120506" },
          },
          command = {
            a = { fg = "#0F0405", bg = "#67E8F9", gui = "bold" },
            b = { fg = "#F5E9E7", bg = "#2A1215" },
            c = { fg = "#C9B8B5", bg = "#120506" },
          },
          inactive = {
            a = { fg = "#8A7378", bg = "#120506" },
            b = { fg = "#8A7378", bg = "#120506" },
            c = { fg = "#8A7378", bg = "#120506" },
          },
        }
        require("lualine").setup({
          options = {
            theme = crimson,
            component_separators = { left = "│", right = "│" },
            section_separators = { left = "", right = "" },
            globalstatus = true,
            disabled_filetypes = { statusline = { "alpha", "NvimTree" } },
          },
          sections = {
            lualine_a = { { "mode", fmt = function(s) return "☾ " .. s end } },
            lualine_b = { "branch", "diff", "diagnostics" },
            lualine_c = { { "filename", path = 1, symbols = { modified = " ●", readonly = " " } } },
            lualine_x = { "encoding", "fileformat", "filetype" },
            lualine_y = { "progress" },
            lualine_z = { "location" },
          },
        })
      end,
    },

    -- file tree
    {
      "nvim-tree/nvim-tree.lua",
      cmd = { "NvimTreeToggle", "NvimTreeFindFile" },
      keys = {
        { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "File tree" },
        { "<leader>E", "<cmd>NvimTreeFindFile<CR>", desc = "Tree: current file" },
      },
      dependencies = { "nvim-tree/nvim-web-devicons" },
      opts = {
        sort = { sorter = "case_sensitive" },
        view = { width = 32, side = "left", signcolumn = "yes" },
        renderer = {
          group_empty = true,
          highlight_git = true,
          indent_markers = { enable = true },
          icons = {
            glyphs = {
              default = "",
              symlink = "",
              folder = {
                arrow_closed = "▸", arrow_open = "▾",
                default = "", open = "", empty = "", empty_open = "",
                symlink = "", symlink_open = "",
              },
              git = {
                unstaged = "●", staged = "✓", unmerged = "⚔",
                renamed = "»", untracked = "?", deleted = "✘", ignored = "◌",
              },
            },
          },
        },
        filters = { dotfiles = false, git_ignored = false },
        git = { enable = true, ignore = false },
        actions = { open_file = { quit_on_open = false, resize_window = true } },
        update_focused_file = { enable = true },
      },
    },

    -- fuzzy finder
    {
      "nvim-telescope/telescope.nvim",
      cmd = "Telescope",
      dependencies = {
        "nvim-lua/plenary.nvim",
        {
          "nvim-telescope/telescope-fzf-native.nvim",
          build = "make",
          cond = function() return vim.fn.executable("make") == 1 end,
        },
      },
      keys = {
        { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
        { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Live grep" },
        { "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Buffers" },
        { "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Help tags" },
        { "<leader>fr", "<cmd>Telescope oldfiles<CR>", desc = "Recent files" },
        { "<leader>fc", "<cmd>Telescope git_commits<CR>", desc = "Git commits" },
        { "<leader>fs", "<cmd>Telescope git_status<CR>", desc = "Git status" },
        { "<C-p>", "<cmd>Telescope find_files<CR>", desc = "Quick open" },
      },
      config = function()
        local telescope = require("telescope")
        telescope.setup({
          defaults = {
            prompt_prefix = "☾ ",
            selection_caret = "➜ ",
            entry_prefix = "  ",
            layout_strategy = "horizontal",
            layout_config = { prompt_position = "top", preview_width = 0.55 },
            sorting_strategy = "ascending",
            file_ignore_patterns = { "%.git/", "node_modules/", "%.lock" },
            mappings = {
              i = {
                ["<C-j>"] = "move_selection_next",
                ["<C-k>"] = "move_selection_previous",
                ["<C-q>"] = "send_to_qflist",
              },
            },
          },
          pickers = {
            find_files = {
              hidden = true,
              find_command = { "fd", "--type", "f", "--hidden", "--exclude", ".git" },
            },
            live_grep = { additional_args = { "--hidden", "--glob", "!.git/*" } },
          },
        })
        pcall(telescope.load_extension, "fzf")
      end,
    },

    -- keybind guide
    {
      "folke/which-key.nvim",
      event = "VeryLazy",
      opts = { preset = "modern", delay = 300 },
      config = function(_, opts)
        local wk = require("which-key")
        wk.setup(opts)
        wk.add({
          { "<leader>f", group = "Find" },
          { "<leader>g", group = "Git" },
          { "<leader>t", group = "Terminal/Todo" },
        })
      end,
    },

    -- pretty notifications + input/select
    {
      "rcarriga/nvim-notify",
      event = "VeryLazy",
      config = function()
        local notify = require("notify")
        notify.setup({
          background_colour = "#0F0405",
          stages = "fade",
          timeout = 2500,
          render = "compact",
          icons = { ERROR = "✘", WARN = "▲", INFO = "☾", DEBUG = "◆", TRACE = "○" },
        })
        vim.notify = notify
      end,
    },
    { "stevearc/dressing.nvim", event = "VeryLazy", opts = {} },

    -- indent guides + color previews + todo highlights
    {
      "lukas-reineke/indent-blankline.nvim",
      main = "ibl",
      event = { "BufReadPost", "BufNewFile" },
      opts = {
        indent = { char = "│" },
        scope = { enabled = true, show_start = false, show_end = false },
      },
    },
    {
      "norcalli/nvim-colorizer.lua",
      event = { "BufReadPost", "BufNewFile" },
      config = function()
        require("colorizer").setup({ "*" }, {
          RGB = true, RRGGBB = true, names = false,
          RRGGBBAA = true, css = true, mode = "background",
        })
      end,
    },
    {
      "folke/todo-comments.nvim",
      event = { "BufReadPost", "BufNewFile" },
      dependencies = { "nvim-lua/plenary.nvim" },
      opts = { signs = true },
      keys = {
        { "<leader>ft", "<cmd>TodoTelescope<CR>", desc = "Find TODOs" },
        { "]t", function() require("todo-comments").jump_next() end, desc = "Next TODO" },
        { "[t", function() require("todo-comments").jump_prev() end, desc = "Previous TODO" },
      },
    },

    -- flash jump: press s, type, jump anywhere on screen
    {
      "folke/flash.nvim",
      event = "VeryLazy",
      opts = {},
      keys = {
        { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" },
        { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash treesitter" },
      },
    },

    -- floating terminal inside the editor
    {
      "akinsho/toggleterm.nvim",
      version = "*",
      keys = {
        { "<C-\\>", "<cmd>ToggleTerm direction=float<CR>", desc = "Floating terminal" },
        { "<leader>tt", "<cmd>ToggleTerm direction=float<CR>", desc = "Floating terminal" },
        { "<leader>th", "<cmd>ToggleTerm direction=horizontal<CR>", desc = "Terminal below" },
      },
      opts = {
        size = 15,
        open_mapping = [[<C-\>]],
        shade_terminals = true,
        shading_factor = 1,
        direction = "float",
        float_opts = { border = "curved", title_pos = "center" },
        shell = "zsh",
      },
    },


    -- supreme UI: floating cmdline, breadcrumbs, smooth scroll
    {
      "folke/noice.nvim",
      event = "VeryLazy",
      dependencies = { "MunifTanjim/nui.nvim", "rcarriga/nvim-notify" },
      opts = {
        lsp = {
          override = {
            ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
            ["vim.lsp.util.stylize_markdown"] = true,
            ["cmp.entry.get_documentation"] = true,
          },
        },
        presets = {
          bottom_search = true,
          command_palette = true,
          long_message_to_split = true,
          lsp_doc_border = true,
        },
      },
    },
    {
      "Bekaboo/dropbar.nvim",
      event = { "BufReadPost", "BufNewFile" },
      keys = {
        { "<leader>;", function() require("dropbar.api").pick() end, desc = "Breadcrumb pick" },
      },
      opts = {},
    },
    {
      "karb94/neoscroll.nvim",
      event = "VeryLazy",
      opts = { easing_function = "quadratic", hide_cursor = true },
    },

    -- supreme workflow: harpoon marks, undo tree, project replace,
    -- diagnostics panel, symbol outline, formatter, sessions
    {
      "ThePrimeagen/harpoon",
      branch = "harpoon2",
      dependencies = { "nvim-lua/plenary.nvim" },
      keys = {
        { "<leader>a", function() require("harpoon"):list():add() end, desc = "Harpoon add file" },
        { "<C-e>", function()
            local harpoon = require("harpoon")
            harpoon.ui:toggle_quick_menu(harpoon:list())
          end, desc = "Harpoon menu" },
        { "<leader>1", function() require("harpoon"):list():select(1) end, desc = "Harpoon file 1" },
        { "<leader>2", function() require("harpoon"):list():select(2) end, desc = "Harpoon file 2" },
        { "<leader>3", function() require("harpoon"):list():select(3) end, desc = "Harpoon file 3" },
        { "<leader>4", function() require("harpoon"):list():select(4) end, desc = "Harpoon file 4" },
      },
      config = function() require("harpoon"):setup() end,
    },
    {
      "mbbill/undotree",
      cmd = "UndotreeToggle",
      keys = {
        { "<leader>U", "<cmd>UndotreeToggle<CR>", desc = "Undo tree" },
      },
    },
    {
      "nvim-pack/nvim-spectre",
      cmd = "Spectre",
      dependencies = { "nvim-lua/plenary.nvim" },
      keys = {
        { "<leader>S", function() require("spectre").toggle() end, desc = "Search + replace project" },
        { "<leader>sw", function() require("spectre").open_visual({ select_word = true }) end,
          desc = "Replace word under cursor" },
      },
      opts = { open_cmd = "noswapfile vnew" },
    },
    {
      "folke/trouble.nvim",
      cmd = "Trouble",
      dependencies = { "nvim-tree/nvim-web-devicons" },
      keys = {
        { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", desc = "Diagnostics panel" },
        { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Buffer diagnostics" },
        { "<leader>xs", "<cmd>Trouble symbols toggle focus=false<CR>", desc = "Symbols panel" },
        { "<leader>xq", "<cmd>Trouble qflist toggle<CR>", desc = "Quickfix panel" },
      },
      opts = {},
    },
    {
      "stevearc/aerial.nvim",
      cmd = { "AerialToggle", "AerialOpen" },
      dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-tree/nvim-web-devicons",
      },
      keys = {
        { "<leader>o", "<cmd>AerialToggle<CR>", desc = "Symbol outline" },
      },
      opts = { layout = { min_width = 28 } },
    },
    {
      "stevearc/conform.nvim",
      event = { "BufWritePre" },
      cmd = { "ConformInfo" },
      keys = {
        { "<leader>fm", function()
            require("conform").format({ async = true, lsp_format = "fallback" })
          end, desc = "Format buffer" },
      },
      opts = {
        formatters_by_ft = {
          lua = { "stylua" },
          javascript = { "prettier" },
          typescript = { "prettier" },
          javascriptreact = { "prettier" },
          typescriptreact = { "prettier" },
          json = { "prettier" },
          html = { "prettier" },
          css = { "prettier" },
          markdown = { "prettier" },
          python = { "black" },
          sh = { "shfmt" },
          bash = { "shfmt" },
        },
        format_on_save = function(bufnr)
          if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
            return
          end
          return { timeout_ms = 1500, lsp_format = "fallback" }
        end,
      },
      init = function()
        vim.api.nvim_create_user_command("FormatToggle", function()
          vim.g.disable_autoformat = not vim.g.disable_autoformat
          vim.notify("Autoformat " .. (vim.g.disable_autoformat and "off" or "on"))
        end, { desc = "Toggle format on save" })
      end,
    },
    {
      "folke/persistence.nvim",
      event = "BufReadPre",
      opts = {},
      keys = {
        { "<leader>qs", function() require("persistence").load() end, desc = "Restore session" },
        { "<leader>ql", function() require("persistence").load({ last = true }) end, desc = "Restore last session" },
        { "<leader>qd", function() require("persistence").stop() end, desc = "Stop saving session" },
      },
    },
    {
      "echasnovski/mini.ai",
      event = { "BufReadPost", "BufNewFile" },
      config = function() require("mini.ai").setup() end,
    },


    -- GODLY editor layer: zen focus, diff view, folding, tasks,
    -- git blame, rendered markdown
    {
      "folke/zen-mode.nvim",
      cmd = "ZenMode",
      keys = {
        { "<leader>z", "<cmd>ZenMode<CR>", desc = "Zen mode" },
      },
      opts = {
        window = { width = 0.85, options = { number = false, relativenumber = false } },
        plugins = { twilight = { enabled = true }, gitsigns = { enabled = true } },
      },
    },
    {
      "folke/twilight.nvim",
      cmd = { "Twilight", "TwilightEnable" },
      opts = { dimming = { alpha = 0.35 } },
    },
    {
      "sindrets/diffview.nvim",
      cmd = { "DiffviewOpen", "DiffviewFileHistory" },
      dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons" },
      keys = {
        { "<leader>gd", "<cmd>DiffviewOpen<CR>", desc = "Diff view" },
        { "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", desc = "File history" },
      },
      opts = { enhanced_diff_hl = true },
    },
    {
      "kevinhwang91/nvim-ufo",
      event = { "BufReadPost", "BufNewFile" },
      dependencies = { "kevinhwang91/promise-async" },
      keys = {
        { "zR", function() require("ufo").openAllFolds() end, desc = "Open all folds" },
        { "zM", function() require("ufo").closeAllFolds() end, desc = "Close all folds" },
        { "zp", function() require("ufo").peekFoldedLinesUnderCursor() end, desc = "Peek fold" },
      },
      opts = {
        provider_selector = function()
          return { "treesitter", "indent" }
        end,
      },
      init = function()
        vim.o.foldcolumn = "1"
        vim.o.foldlevel = 99
        vim.o.foldlevelstart = 99
        vim.o.foldenable = true
      end,
    },
    {
      "stevearc/overseer.nvim",
      cmd = { "OverseerRun", "OverseerToggle" },
      keys = {
        { "<leader>tt", "<cmd>OverseerToggle<CR>", desc = "Task list" },
        { "<leader>tr", "<cmd>OverseerRun<CR>", desc = "Run task" },
      },
      opts = { task_list = { direction = "bottom", min_height = 12 } },
    },
    {
      "f-person/git-blame.nvim",
      event = { "BufReadPost", "BufNewFile" },
      keys = {
        { "<leader>gb", "<cmd>GitBlameToggle<CR>", desc = "Toggle git blame" },
      },
      init = function()
        vim.g.gitblame_enabled = 0
        vim.g.gitblame_message_template = "  <author> · <date> · <summary>"
        vim.g.gitblame_date_format = "%d %b %Y"
      end,
    },
    {
      "MeanderingProgrammer/render-markdown.nvim",
      ft = { "markdown" },
      dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-tree/nvim-web-devicons",
      },
      opts = {
        heading = { sign = false },
        code = { sign = false, width = "block", right_pad = 1 },
        bullet = { icons = { "●", "○", "◆", "◇" } },
        checkbox = { unchecked = { icon = "☐" }, checked = { icon = "☑" } },
      },
    },

    -- editing power
    { "numToStr/Comment.nvim", event = { "BufReadPost", "BufNewFile" }, opts = {} },
    {
      "windwp/nvim-autopairs",
      event = "InsertEnter",
      opts = { check_ts = true, fast_wrap = {} },
    },
    {
      "kylechui/nvim-surround",
      version = "*",
      event = { "BufReadPost", "BufNewFile" },
      opts = {},
    },
    {
      "lewis6991/gitsigns.nvim",
      event = { "BufReadPost", "BufNewFile" },
      opts = {
        signs = {
          add = { text = "│" }, change = { text = "│" },
          delete = { text = "_" }, topdelete = { text = "‾" },
          changedelete = { text = "~" }, untracked = { text = "┆" },
        },
        current_line_blame = true,
        current_line_blame_opts = { delay = 600 },
        on_attach = function(bufnr)
          local gs = package.loaded.gitsigns
          local function bmap(mode, l, r, desc)
            vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
          end
          bmap("n", "]h", gs.next_hunk, "Next git hunk")
          bmap("n", "[h", gs.prev_hunk, "Previous git hunk")
          bmap("n", "<leader>gp", gs.preview_hunk, "Preview hunk")
          bmap("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Blame line")
          bmap("n", "<leader>gs", gs.stage_hunk, "Stage hunk")
          bmap("n", "<leader>gr", gs.reset_hunk, "Reset hunk")
        end,
      },
    },

    -- treesitter: real syntax trees (needs clang; skipped gracefully without it)
    {
      "nvim-treesitter/nvim-treesitter",
      build = ":TSUpdate",
      event = { "BufReadPost", "BufNewFile" },
      config = function()
        local has_compiler = vim.fn.executable("clang") == 1
          or vim.fn.executable("cc") == 1
          or vim.fn.executable("gcc") == 1
        require("nvim-treesitter.configs").setup({
          ensure_installed = has_compiler and {
            "lua", "vim", "vimdoc", "bash", "python",
            "javascript", "typescript", "tsx", "json", "html", "css",
            "kotlin", "markdown", "markdown_inline", "toml", "yaml",
          } or {},
          sync_install = false,
          auto_install = has_compiler,
          highlight = { enable = true, additional_vim_regex_highlighting = false },
          indent = { enable = true },
          incremental_selection = {
            enable = true,
            keymaps = {
              init_selection = "<C-Space>",
              node_incremental = "<C-Space>",
              scope_incremental = false,
              node_decremental = "<BS>",
            },
          },
        })
      end,
    },

    -- completion + snippets
    {
      "hrsh7th/nvim-cmp",
      event = "InsertEnter",
      dependencies = {
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "hrsh7th/cmp-cmdline",
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "rafamadriz/friendly-snippets",
      },
      config = function()
        local cmp = require("cmp")
        local luasnip = require("luasnip")
        require("luasnip.loaders.from_vscode").lazy_load()
        local kind_icons = {
          Text = "󰉿", Method = "󰆧", Function = "󰊕", Constructor = "",
          Field = "󰜢", Variable = "󰀫", Class = "󰠱", Interface = "",
          Module = "", Property = "󰜢", Unit = "󰑭", Value = "󰎠",
          Enum = "", Keyword = "󰌋", Snippet = "", Color = "󰏘",
          File = "󰈙", Reference = "󰈇", Folder = "󰉋", EnumMember = "",
          Constant = "󰏿", Struct = "󰙅", Event = "", Operator = "󰆕",
          TypeParameter = "",
        }
        cmp.setup({
          snippet = {
            expand = function(args) luasnip.lsp_expand(args.body) end,
          },
          window = {
            completion = cmp.config.window.bordered(),
            documentation = cmp.config.window.bordered(),
          },
          formatting = {
            format = function(entry, item)
              item.kind = string.format("%s %s", kind_icons[item.kind] or "", item.kind)
              item.menu = ({
                nvim_lsp = "[LSP]", luasnip = "[Snippet]",
                buffer = "[Buffer]", path = "[Path]",
              })[entry.source.name]
              return item
            end,
          },
          mapping = cmp.mapping.preset.insert({
            ["<C-Space>"] = cmp.mapping.complete(),
            ["<C-e>"] = cmp.mapping.abort(),
            ["<CR>"] = cmp.mapping.confirm({ select = false }),
            ["<Tab>"] = cmp.mapping(function(fallback)
              if cmp.visible() then
                cmp.select_next_item()
              elseif luasnip.expand_or_jumpable() then
                luasnip.expand_or_jump()
              else
                fallback()
              end
            end, { "i", "s" }),
            ["<S-Tab>"] = cmp.mapping(function(fallback)
              if cmp.visible() then
                cmp.select_prev_item()
              elseif luasnip.jumpable(-1) then
                luasnip.jump(-1)
              else
                fallback()
              end
            end, { "i", "s" }),
          }),
          sources = cmp.config.sources({
            { name = "nvim_lsp" },
            { name = "luasnip" },
            { name = "path" },
          }, {
            { name = "buffer", keyword_length = 3 },
          }),
        })
        cmp.setup.cmdline("/", {
          mapping = cmp.mapping.preset.cmdline(),
          sources = { { name = "buffer" } },
        })
        cmp.setup.cmdline(":", {
          mapping = cmp.mapping.preset.cmdline(),
          sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
        })
        local ok, autopairs_cmp = pcall(require, "nvim-autopairs.completion.cmp")
        if ok then
          cmp.event:on("confirm_done", autopairs_cmp.on_confirm_done())
        end
      end,
    },

    -- LSP: auto-attaches any language server already on the phone
    {
      "neovim/nvim-lspconfig",
      event = { "BufReadPre", "BufNewFile" },
      dependencies = { "hrsh7th/cmp-nvim-lsp" },
      config = function()
        local capabilities = require("cmp_nvim_lsp").default_capabilities()
        local function on_attach(_, bufnr)
          local function bmap(mode, l, r, desc)
            vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
          end
          bmap("n", "gd", vim.lsp.buf.definition, "Go to definition")
          bmap("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
          bmap("n", "gr", vim.lsp.buf.references, "References")
          bmap("n", "gi", vim.lsp.buf.implementation, "Implementation")
          bmap("n", "K", vim.lsp.buf.hover, "Hover docs")
          bmap("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          bmap({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
          bmap("n", "<leader>fm", function()
            vim.lsp.buf.format({ async = true })
          end, "Format buffer")
        end
        local servers = {
          lua_ls = {
            cmd = "lua-language-server",
            settings = {
              Lua = {
                diagnostics = { globals = { "vim" } },
                workspace = { checkThirdParty = false },
                telemetry = { enable = false },
              },
            },
          },
          ts_ls = { cmd = "typescript-language-server" },
          pyright = { cmd = "pyright-langserver" },
          clangd = { cmd = "clangd" },
          kotlin_language_server = { cmd = "kotlin-language-server" },
          bashls = { cmd = "bash-language-server" },
        }
        local lspconfig = require("lspconfig")
        for name, cfg in pairs(servers) do
          if vim.fn.executable(cfg.cmd) == 1 then
            cfg.cmd = nil
            cfg.capabilities = capabilities
            cfg.on_attach = on_attach
            lspconfig[name].setup(cfg)
          end
        end
      end,
    },
  },
  install = { colorscheme = { "crimson-moon" } },
  checker = { enabled = false },
  change_detection = { notify = false },
  ui = {
    border = "rounded",
    title = "☾ Plugins",
    icons = {
      loaded = "●", not_loaded = "○", cmd = "⌘", config = "⚙",
      event = "⚡", ft = "◆", init = "☾", keys = "⌨",
      plugin = "⬢", runtime = "◐", source = "⎇", start = "➜",
      task = "✓", lazy = "☾",
    },
  },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip", "tarPlugin", "zipPlugin", "tutor", "tohtml", "matchit",
      },
    },
  },
})

vim.cmd.colorscheme("crimson-moon")

-- autocmds: the small immersive touches
local augroup = vim.api.nvim_create_augroup("CrimsonMoon", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 })
  end,
})
vim.api.nvim_create_autocmd({ "InsertEnter" }, {
  group = augroup,
  callback = function() vim.opt.relativenumber = false end,
})
vim.api.nvim_create_autocmd({ "InsertLeave" }, {
  group = augroup,
  callback = function() vim.opt.relativenumber = true end,
})
vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup,
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lines = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lines then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "kotlin", "java" },
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
  end,
})
EOF
ok "init.lua (dashboard, tabs, tree, telescope, cmp, LSP, flash, terminal)"

if command -v nvim >/dev/null 2>&1; then
  say "Installing editor plugins (first run downloads them all)..."
  if nvim --headless "+Lazy! sync" +qa >/dev/null 2>&1; then
    ok "plugins synced — Treesitter parsers compile on first open"
  else
    warn "plugin sync had trouble — open nvim once and run :Lazy sync"
  fi
else
  warn "neovim not installed — config is ready for when it is"
fi
fi

# ---------- 9. finish ----------
step "9/9  Switching shell + applying"
if command -v zsh >/dev/null 2>&1 && command -v chsh >/dev/null 2>&1; then
  chsh -s zsh >/dev/null 2>&1 && ok "default shell: zsh" \
    || warn "run manually: chsh -s zsh"
fi
# final theme sync: configs were written crimson, recolour to the chosen theme
sed -i \
  -e "s/^ANCHESTOR_ACCENT=.*/ANCHESTOR_ACCENT=E5484D/" \
  -e "s/^ANCHESTOR_BG=.*/ANCHESTOR_BG=0F0405/" \
  -e "s/^ANCHESTOR_SECONDARY=.*/ANCHESTOR_SECONDARY=F5C97B/" \
  -e "s/^ANCHESTOR_FG=.*/ANCHESTOR_FG=F5E9E7/" \
  "$PROFILE_FILE" 2>/dev/null
bash "$PREFIX/bin/anchestor" theme "$THEME" >/dev/null 2>&1 \
  && ok "theme $THEME synced across prompt, tmux, editor + tools"
if [ "$PROMPT_STYLE" != "full" ]; then
  bash "$PREFIX/bin/anchestor" set prompt "$PROMPT_STYLE" >/dev/null 2>&1 \
    && ok "prompt style: $PROMPT_STYLE"
fi
bash "$PREFIX/bin/anchestor" selftest >/dev/null 2>&1 \
  && ok "anchestor selftest passed" || warn "anchestor selftest — run it to see details"

# short alias + old-name shim so nothing breaks
ln -sf anchestor "$PREFIX/bin/anc" 2>/dev/null
printf '#!/data/data/com.termux/files/usr/bin/bash\nexec anchestor "$@"\n' > "$PREFIX/bin/peak"
chmod +x "$PREFIX/bin/peak" 2>/dev/null
ok "commands ready: anchestor (short: anc)"

command -v termux-reload-settings >/dev/null 2>&1 && termux-reload-settings

printf '\n\033[1;38;5;114m☾  ANCHESTOR GODLY installed, %s.\033[0m\n\n' "$NAME"
cat <<EOF
  Close Termux completely and reopen it (or: exec zsh), then:

    anchestor              interactive menu — start here
    anchestor godly        cinematic intro + doctor score
    anchestor settings     settings center — every dial, live
    anchestor stats        your level, XP, streak, achievements
    v                      Neovim dashboard with your name on it
    anchestor project      project launcher (editor+terminal+git)
    anchestor new node app scaffold a project in seconds
    anchestor clock        big-digit clock · calendar · moon · stars
    Ctrl-R history · Ctrl-G folder · Ctrl-O file · Alt-M bookmark
    mark <name> / jump <name> — teleport anywhere

  Change anything later: anchestor settings (or anchestor setup)
  Old setup backed up in: $BACKUP_DIR
EOF
