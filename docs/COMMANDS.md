# Anchestor — command reference

## anchestor suite

| Command | Description |
|---------|-------------|
| `anchestor` / `anc` | Interactive menu |
| `anchestor setup` | Re-run the setup wizard |
| `anchestor rename <name>` | Change the name shown across the terminal |
| `anchestor profile` | Show name, GitHub, city, theme, font, startup, keys |
| `anchestor theme [name]` | Theme picker with previews; syncs every tool |
| `anchestor font [name]` | Font picker / switcher |
| `anchestor banner [--minimal]` | Greeting banner |
| `anchestor intro` | Cinematic moon intro |
| `anchestor god` | Intro + doctor |
| `anchestor keys` | Shortcut cheat sheet |
| `anchestor project` | Project launcher → tmux workspace |
| `anchestor session [kill]` | tmux session manager |
| `anchestor ssh` | SSH host picker |
| `anchestor grep [text]` | Live grep → editor at line |
| `anchestor todo` | List todos |
| `anchestor todo add <text>` | Add a todo |
| `anchestor todo done [n]` | Complete a todo (picker if no number) |
| `anchestor todo clear` | Remove completed todos |
| `anchestor note [name]` | Open/create a note in `~/notes` |
| `anchestor notes` | Fuzzy-browse notes |
| `anchestor focus [minutes] [label]` | Focus timer |
| `anchestor sys` | Live system dashboard (`q` quits) |
| `anchestor weather` | Weather + moon for your city |
| `anchestor doctor` | Health check |
| `anchestor doctor --fix` | Install/clone anything missing |
| `anchestor clean` | Cache sizes + optional clear |
| `anchestor backup` | Tarball of all configs to Downloads |
| `anchestor restore` | Pick a backup and restore it |
| `anchestor matrix` | Crimson rain |
| `anchestor monitor` / `git` / `files` / `edit` | btop / lazygit / yazi / nvim config |
| `anchestor update` | Packages + plugins + editor |
| `anchestor help` | Full help |

## Themes

`crimson` (default) · `bloodmoon` · `void` (OLED black) · `midnight` ·
`catppuccin` · `dracula`

Switching recolours the terminal, Starship prompt, tmux, btop, lazygit,
yazi, atuin, fastfetch and the Neovim colorscheme in one move.

## Fonts

`jetbrains` (default) · `fira` · `cascadia` · `hack` — all Nerd Fonts.
Pinch the Termux screen to resize.

## Shell

| Keys / command | Action |
|----------------|--------|
| `Ctrl-R` | Atuin history search |
| `Ctrl-T` | fzf file picker |
| `Ctrl-G` | Jump to a recent folder |
| `Ctrl-O` | Open a file in Neovim |
| `Tab` | fzf completion menu with previews |
| `↑` / `↓` | History substring search |
| `ll` / `la` / `lt` | eza list / all / tree |
| `cat` | bat (syntax highlighted) |
| `v` | Neovim |
| `lg` / `top` / `md` | lazygit / btop / glow |
| `y` | Yazi, cd on exit |
| `ff` / `fcd` / `tp` / `fkill` | Find file / fuzzy cd / project / kill picker |
| `gs` / `gd` / `gco` / `glog` | Git shortcuts |
| `mkcd` / `extract` | Make+enter dir / extract archive |
| `z <name>` / `zi` | Zoxide jump / interactive |
| `update` | `anchestor update` |
| `weather` | `anchestor weather` |

Personal extras go in `~/.zshrc.local` — the installer never overwrites it.

## Neovim (Space = leader)

| Keys | Action |
|------|--------|
| `Space ff` / `Ctrl-P` | Find files |
| `Space fg` | Live grep |
| `Space fb` / `fr` / `fh` | Buffers / recent / help |
| `Space e` / `E` | File tree / tree at current file |
| `s` / `S` | Flash jump / flash treesitter |
| `gcc` | Comment line |
| `Ctrl-\` | Floating terminal |
| `Ctrl-S` | Save |
| `jk` | Escape insert mode |
| `Tab` / `Shift-Tab` | Next / previous buffer |
| `Space a` / `Ctrl-E` / `Space 1-4` | Harpoon add / menu / jump |
| `Space U` | Undo tree |
| `Space S` | Project search + replace |
| `Space xx` | Diagnostics panel |
| `Space o` | Symbol outline |
| `Space fm` | Format buffer |
| `Space qs` / `ql` | Restore session / last session |
| `gd` / `gr` / `K` | Definition / references / hover (LSP) |
| `Space rn` / `ca` | Rename / code action (LSP) |
| `[d` / `]d` | Previous / next diagnostic |
| `]h` / `[h` | Next / previous git hunk |
| `Space u` | Plugin manager |

## tmux (prefix = Ctrl-B)

| Keys | Action |
|------|--------|
| `prefix \|` / `-` | Split pane |
| `prefix c` | New window |
| `prefix g` / `m` / `f` / `e` | lazygit / btop / yazi / nvim popup |
| `prefix s` / `w` | Session / window picker |
| `Shift-←` / `Shift-→` | Previous / next window |
| `Alt-arrows` | Resize pane |
| `prefix h/j/k/l` | Move between panes |
| `prefix z` | Zoom pane |
| `prefix [` | Scroll / copy mode (vi keys, `y` yanks to clipboard) |
| `prefix r` | Reload config |

Sessions auto-save every 15 minutes and restore on tmux start.

## GODLY (v5.0)

| Command | Description |
|---------|-------------|
| `anchestor settings` | Settings center picker |
| `anchestor set <key> <value>` | theme/font/startup/keys/prompt/art/cursor/bell/extra-keys/scrollback/animation/notifications/auto-tmux/quote/xp |
| `anchestor get <key>` | Read one setting |
| `anchestor stats` | Level, XP, streak, achievements |
| `anchestor quote` | Quote of the day |
| `anchestor clock [--once]` | Big-digit live clock |
| `anchestor calendar` | Month view + streak + quote |
| `anchestor moon` | Moon phase art + illumination |
| `anchestor stars [--once]` | Twinkling starfield |
| `anchestor rain` | Matrix rain in theme colour |
| `anchestor new <tpl> <name>` | Scaffold node/python/web/bash/kotlin |
| `anchestor alias [add/remove]` | Shell alias manager |
| `anchestor commit` | Smart commit helper |
| `anchestor serve [port]` | Share folder + QR code |
| `anchestor qr <text>` | QR code in terminal |
| `anchestor music [play/pause/info]` | Termux:API media controls |
| `anchestor export/import` | Profile backup / restore |
| `anchestor version/selftest` | Version / health checks |
| `mark <name>` / `jump [name]` / `marks` | Bookmarks (Alt-M picker) |
| `copy` / `paste` / `open` / `share` | Android bridges |

Themes: crimson, bloodmoon, void, midnight, catppuccin, dracula, sakura,
emerald, amber, frost, ultraviolet.
Fonts: jetbrains, fira, cascadia, hack, victor, iosevka, ubuntu, space.
