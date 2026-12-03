# ports

The ports are one palette encoded per app. Every file here carries the same
colours, written in the shape its app reads. Nothing is generated: each file was
hand-derived from `tokens.css`, and the comments in it name the token each
colour came from.

The theme works without the design system. `tokens.css` is the source of truth
for the six roles: `--bg`, `--surface`, `--text`, `--accent-strong`, `--warn`
and `--danger`. A port carries those numbers plus the muted derivations the
terminal and editor slots need, which the design system does not publish. Take
a port on its own and you get the palette. Take `tokens.css` as well and you get
spacing, type, shape and motion beside it.

A file here is not read in place. Link or copy it to the path its app reads, or
in two cases paste or merge it. Each app directory has its own `README.md` with
the detail.

## Layout

```
ports/<app>/          one directory per app
ports/<app>/README.md the file, the live path, and the selection
```

## Naming

The file name and the scheme id are both `hex`, lowercase: `hex.toml`,
`hex.json`, `hex.theme`, `hex.lua`, `hex.css`. Two exceptions use `Hex.*`,
because KDE and JetBrains name a scheme after its file and show that name in the
picker: `konsole/Hex.colorscheme`, `plasma/Hex.colors` and
`datagrid/Hex.icls`.

## Install

| App | File | Install |
| --- | --- | --- |
| Alacritty | `ports/alacritty/hex.toml` | `ln -s "$PWD/ports/alacritty/hex.toml" ~/.config/alacritty/themes/hex.toml`, then import it in `alacritty.toml` |
| Atuin | `ports/atuin/hex.toml` | `ln -s "$PWD/ports/atuin/hex.toml" ~/.config/atuin/themes/hex.toml`, then `[theme] name = "hex"` in `config.toml` |
| btop | `ports/btop/hex.theme` | `ln -s "$PWD/ports/btop/hex.theme" ~/.config/btop/themes/hex.theme`, then `color_theme = "hex"` in `btop.conf` |
| DataGrip | `ports/datagrid/Hex.icls` | `cp ports/datagrid/Hex.icls ~/.config/JetBrains/DataGrip*/colors/Hex.icls`, then pick it under Settings, Editor, Color Scheme |
| foot | `ports/foot/foot-custom.svg`, `ports/foot/foot.desktop` | link the art to `~/.local/share/icons/hicolor/scalable/apps/foot-custom.svg` and to `~/.local/share/icons/breeze-dark/apps/48/foot.svg`, then link the entry to `~/.local/share/applications/foot.desktop` |
| herdr | `ports/herdr/theme.toml` | merge the `[theme]` and `[theme.custom]` tables into `~/.config/herdr/config.toml` |
| Hunk | `ports/hunk/theme.toml` | `cat ports/hunk/theme.toml >> ~/.config/hunk/config.toml`, then `theme = "hex"` at the root of that file |
| Konsole | `ports/konsole/Hex.colorscheme` | `ln -s "$PWD/ports/konsole/Hex.colorscheme" ~/.local/share/konsole/Hex.colorscheme`, then pick Hex in the profile |
| Neovim | `ports/nvim/hex.lua` | `ln -s "$PWD/ports/nvim/hex.lua" ~/.config/nvim/colors/hex.lua`, then `:colorscheme hex` with `termguicolors` set |
| oh-my-posh | `ports/oh-my-posh/hex.toml` | pass it: `oh-my-posh init zsh --config /path/to/ports/oh-my-posh/hex.toml` |
| Pi | `ports/pi/hex-dark.json` | `ln -s "$PWD/ports/pi/hex-dark.json" ~/.pi/agent/themes/hex-dark.json`, then pick it with `/theme` |
| Plasma | `ports/plasma/Hex.colors` | `ln -s "$PWD/ports/plasma/Hex.colors" ~/.local/share/color-schemes/Hex.colors`, then pick Hex in System Settings, Colors and Themes |
| tuios | `ports/tuios/hex.json` | `ln -s "$PWD/ports/tuios/hex.json" ~/.config/tuios/themes/hex.json`, then `tuios set-config appearance.theme hex` |
| YouTube | `ports/youtube/hex.css` | paste the file into Enhancer for YouTube, Custom CSS |
| Zed | `ports/zed/hex.json` | `ln -s "$PWD/ports/zed/hex.json" ~/.config/zed/themes/hex.json`, then pick it in the theme selector |

## Caveats

These five do not behave like the rest.

- **btop** names a theme after its file, so the theme is `hex`. The selection
  lives in `btop.conf` (`color_theme = "hex"`), not in the theme file. A fresh
  btop starts on `Default` until it is set again.
- **DataGrip** is an editor colour scheme. It colours the editor, the console
  and the gutter. Tabs, toolbars, tool windows and the data editor grid keep
  Darcula until a UI theme plugin lands.
- **foot** needs the art twice. foot sends its window icon as a name equal to
  its app id, so KWin asks the icon theme for `foot` and would get upstream art.
  A user `hicolor` file cannot win that lookup: Qt keeps the last exact-size
  match across base dirs. The selected theme's own `apps/48` does win, so the
  art is linked there as `foot.svg`. Switching icon themes away from
  `breeze-dark` returns the overview to upstream art. The art keeps the name
  `foot-custom` because the desktop entry points `Icon` at it.
- **YouTube** has no path to link: the extension injects only CSS you paste into
  its settings. It targets the dark theme, so YouTube's own dark mode must be
  on. Edit the file here, then paste it again.
- **oh-my-posh** draws the prompt, but two facts it cannot fetch from a
  template, sudo's cached credentials and mise's health, arrive as `OMP_SUDO`
  and `OMP_MISE`. Set them from your shell's `precmd` hook beside the
  `oh-my-posh init` line, or the segment is blank or stale.
