<div align="center">

# ☾ ANCHESTOR

### GODLY Edition v5.0 — a whole terminal operating system for Termux

**11 themes · 12-question wizard · settings center · XP levels · Neovim build**

*Not a theme. A rig that asks your name, then builds itself around you.*

</div>

---

Anchestor turns plain black Termux into a personal terminal OS. One script
runs a setup wizard — your name, GitHub, city, theme, font, startup style,
editor level, keybindings — then installs and wires everything: shell,
prompt, editor, file manager, git UI, system monitor, tmux workspaces and
the `anchestor` command suite. Your name shows up in the greeting banner,
the cinematic intro, the editor dashboard, the tmux status bar and focus
notifications. It's your terminal, and it knows it.

## Install

In Termux:

```bash
termux-setup-storage          # once, tap Allow
bash ~/storage/downloads/termux-anchestor.sh
```

Or from a clone of this repo:

```bash
git clone https://github.com/Anchestor/Anchestor-Termux.git
cd Anchestor-Termux
bash termux-anchestor.sh
```

The wizard asks 12 questions with numbered menus — press Enter to accept a
default — then shows a summary card before building anything. In a hurry:

```bash
bash termux-anchestor.sh --yes                 # defaults, no wizard
bash termux-anchestor.sh --name "Ash" --theme bloodmoon --font fira
bash termux-anchestor.sh --theme ultraviolet --prompt compact --art logo
bash termux-anchestor.sh --editor lite         # skip the Treesitter compiler
bash termux-anchestor.sh --editor none         # terminal only
```

> Heads up: the supreme editor level downloads clang plus ~42 Neovim
> plugins. Wi-Fi and a charger are recommended. Everything the installer
> replaces is backed up first to `~/.anchestor-backup/<timestamp>/`.

After it finishes, close Termux completely and reopen it (or `exec zsh`),
then run:

```bash
anchestor          # interactive menu — start here
anchestor godly    # cinematic intro + doctor score
anchestor settings # settings center — every dial, live
anchestor stats    # your level, XP, streak, achievements
v                  # Neovim dashboard with your name on it
```

## The wizard

| # | Question | Why it matters |
|---|----------|----------------|
| 1 | What's your name? | Lives in the banner, intro, dashboard, tmux bar, notifications |
| 2 | GitHub username? | Shown in banner + dashboard |
| 3 | Your city? | Weather + moon phase |
| 4 | Theme | 11 themes: crimson · bloodmoon · void · midnight · catppuccin · dracula · sakura · emerald · amber · frost · ultraviolet |
| 5 | Font | 8 Nerd Fonts: jetbrains · fira · cascadia · hack · victor · iosevka · ubuntu · space |
| 6 | Startup style | banner · cinematic intro · minimal · silent |
| 7 | Editor level | supreme · lite · none |
| 8 | Keybindings | emacs · vi |
| 9 | Prompt style | full framed · compact one-line · minimal moon |
| 10 | Banner art | shattered moon · your name in big letters · minimal · random daily |
| 11 | Extra-keys row | full two rows · compact · minimal |
| 12 | Auto-tmux | land in a tmux session on open, or plain shell |

Answers are saved to `~/.config/anchestor/profile`. Re-run the wizard
anytime with `anchestor setup`, or just `anchestor rename <name>`.


## GODLY layer (v5.0)

- **Settings center** — `anchestor settings` opens every dial in one
  picker: theme, font, startup, keys, prompt style, banner art, cursor,
  bell, extra-keys, scrollback, animation, notifications, auto-tmux,
  daily quote, XP system. Or one-shot: `anchestor set prompt compact`,
  `anchestor get theme`. Changes apply live.
- **XP, levels, streaks, achievements** — every command earns XP, todos
  and focus sessions earn more, opening Termux daily builds a streak.
  Level titles run Newbie → Moonwalker → Crimson Adept → Shattered Moon →
  Godly → MAXIMUM, with 14 achievements to unlock. `anchestor stats`
  shows the whole board; your level rides in the banner, menu, tmux bar
  and editor dashboard.
- **Immersive screens** — `anchestor clock` (big-digit live clock),
  `calendar`, `moon` (real phase, illumination, moonrise data), `stars`
  (twinkling starfield), `rain` (matrix in your theme colour), animated
  intro with starfield + typewriter greeting + loading bar.
- **Banner art** — shattered-moon ASCII, your name in figlet letters,
  minimal moon, or a daily random pick, plus level bar, battery bar,
  daily quote and backup reminders.
- **Builder tools** — `anchestor new node|python|web|bash|kotlin <name>`
  scaffolds a project with git history, `anchestor commit` is a smart
  commit helper, `anchestor alias` manages shell aliases, bookmarks
  (`mark`/`jump`/`Alt-M`) teleport you anywhere, `anchestor serve`
  shares a folder with a QR code, `anchestor qr` + `music` controls,
  profile `export`/`import`, `anchestor selftest`, doctor now grades
  your rig S/A/B/C.
- **Shell godly** — terminal title follows you, command-not-found
  suggestions, Android clipboard/open/share bridges, suffix + global
  aliases, XP hook with level-up celebrations.
- **Editor godly** — zen mode + twilight, diffview, ufo folding,
  overseer tasks, git blame, rendered markdown. Dashboard footer shows
  level, XP and streak.
- **tmux godly** — popups for menu/todo/notes/project (prefix a/t/o/p),
  sync-panes toggle, status bar with level + streak + battery.

## Install on Linux (Debian/Ubuntu)

```bash
echo "deb [trusted=yes] https://xemonbae01.github.io/Anchestor-Termux/linux/ ./" | sudo tee /etc/apt/sources.list.d/anchestor.list
sudo apt update && sudo apt install anchestor
anchestor-setup
```

Fedora/Arch: grab the `.deb` contents or run `packaging/linux/anchestor-setup-linux.sh` — it detects dnf/pacman too.

## Install as a package (Termux)

Anchestor ships as a real Termux `.deb` — see
[packaging/PUBLISHING.md](packaging/PUBLISHING.md) for the routes
(own APT repo on GitHub Pages, TUR, official termux-packages).
Once published, install is:

```bash
pkg install anchestor
anchestor-setup
```

## The `anchestor` command

Short form: `anc`. No arguments opens the interactive menu.

| Command | What it does |
|---------|--------------|
| `anchestor` | Interactive menu — everything, one tap each |
| `anchestor setup` | Run the wizard again |
| `anchestor rename <name>` | Change the name in your terminal |
| `anchestor profile` | Show your profile |
| `anchestor theme [name]` | Theme picker with live previews — syncs prompt, tmux, btop, lazygit, yazi, atuin, fastfetch and the editor together |
| `anchestor font [name]` | Font picker / switcher |
| `anchestor project` | Project launcher — pick a folder, land in a tmux workspace (editor + terminal + git) |
| `anchestor session [kill]` | tmux session manager |
| `anchestor ssh` | Pick a server from `~/.ssh/config` |
| `anchestor grep [text]` | Live-search the project, Enter opens the editor at that line |
| `anchestor todo [add\|done\|clear]` | Todo list — open count shows in banner + dashboard |
| `anchestor note [name]` / `notes` | Quick notes in `~/notes`, fuzzy browse |
| `anchestor focus [minutes]` | Focus timer with progress bar, vibrate + notification |
| `anchestor sys` | Live system dashboard — memory, storage, load, battery, processes |
| `anchestor weather` | Weather + moon phase for your city |
| `anchestor doctor [--fix]` | Check every piece / repair what's missing |
| `anchestor clean` | Cache cleaner with sizes |
| `anchestor backup` / `restore` | Snapshot / restore every config |
| `anchestor keys` | Every shortcut on one screen |
| `anchestor intro` / `god` | Cinematic banner / intro + doctor |
| `anchestor matrix` | Crimson rain |
| `anchestor settings` | Settings center — every dial, applied live |
| `anchestor set/get <key>` | Change or read one setting |
| `anchestor stats` | Level, XP bar, streak, achievements |
| `anchestor clock/calendar/moon/stars` | Immersive screens |
| `anchestor new <tpl> <name>` | Scaffold node/python/web/bash/kotlin |
| `anchestor alias/commit/serve/qr/music` | Alias manager, smart commit, folder+QR, QR codes, media controls |
| `anchestor export/import` | Back up / restore your Anchestor profile |
| `anchestor version/selftest` | Version + internal health checks |
| `anchestor update` | Packages + shell/tmux plugins + editor plugins |

## What's inside

### Terminal
- **Crimson Moon palette** (`#0F0405` / `#E5484D`) across every tool, with
  5 more themes and full theme sync — one switch recolours the prompt,
  tmux, btop, lazygit, yazi, atuin, fastfetch and Neovim together
- **Greeting banner** — time-aware greeting with your name, gradient title,
  system info, git status, open-todo count, rotating daily tip
- **Starship prompt** — framed two-line prompt, folder/branch/language
  icons, git counts (`!2 ?1 ⇡3`), exit-code indicator, background jobs
- **zsh** — autosuggestions, live syntax highlighting, fzf-tab completion
  with previews, history substring search, 100k shared history
- **Atuin** history search on Ctrl-R (local only, no account), **Ctrl-G**
  folder jump, **Ctrl-O** open file, long-command (30s+) notifications
- Two-row extra keys, blinking bar cursor, 10,000-line scrollback

### Editor — Neovim, ~50 plugins via lazy.nvim
- Custom **crimson-moon colorscheme**, dashboard with your name, greeting,
  plugin count and open todos
- Buffer tabs, lualine status bar, file tree with git glyphs, Telescope
  fuzzy find + live grep, which-key guide
- Treesitter syntax (Kotlin, JS/TS, Python, Lua, Bash, …), completion with
  snippets, LSP auto-attach for any server on the phone
- Flash jump, harpoon marks, undotree, spectre project replace, trouble
  diagnostics, aerial outline, conform format-on-save, session persistence
- Noice floating command line, dropbar breadcrumbs, smooth scrolling,
  floating terminal on Ctrl-\
- Space is leader: `Space ff` find file · `Space fg` grep · `Space e` tree ·
  `gcc` comment · `jk` escape · Ctrl-S save

### Tools, all themed
lazygit · yazi file manager · btop monitor · delta git diffs · glow
markdown · direnv · gh · eza · bat · ripgrep · fd · fzf · zoxide · cmatrix

### tmux
Session save/restore across Termux restarts (resurrect + continuum),
popups over your work (Ctrl-B `g` lazygit, `m` btop, `f` yazi, `e` nvim),
status bar with your name, git branch, load and clock, vi copy mode with
Android clipboard yank.

## Shell shortcuts worth knowing

| Keys / command | Action |
|----------------|--------|
| `Ctrl-R` | Atuin history search |
| `Ctrl-G` / `Ctrl-O` | Jump to folder / open file |
| `ll` / `lt` | Icons + git status / tree |
| `ff` | Fuzzy-find file → Neovim |
| `fcd` | Fuzzy cd |
| `tp` | Project launcher |
| `y` | Yazi (quits into that folder) |
| `lg` / `top` | lazygit / btop |
| `z <name>` | Teleport to any visited folder |
| `mkcd <dir>` / `extract <file>` | Make+enter dir / extract anything |

Full list: `anchestor keys` or [docs/COMMANDS.md](docs/COMMANDS.md).

## Requirements

- Termux (F-Droid / GitHub build recommended) on Android
- Internet for the first install (packages + fonts + editor plugins)
- Optional: Termux:API app for battery, vibration, notifications, clipboard

## Uninstall / restore

Every install backs up what it replaces to `~/.anchestor-backup/<timestamp>/`.
Copy files back from there, run `chsh -s bash` if you want the stock shell,
and remove `~/.termux/colors.properties` + `~/.termux/font.ttf` for the
original look. `anchestor backup` snapshots the current rig anytime.

## Developer

**Ash Redwan** — [Anchestor](https://github.com/Anchestor) ·
[xemonbae01](https://github.com/xemonbae01)

Crimson Moon is mine. Anchestor is mine. The moon stays shattered. ☾
