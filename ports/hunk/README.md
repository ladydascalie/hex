# hunk

File: `ports/hunk/theme.toml`
Live path: `~/.config/hunk/config.toml`

Hunk reads custom themes only from the root of its one config file, so this
file is merged rather than linked. Append it from the repo root:

```sh
cat ports/hunk/theme.toml >> ~/.config/hunk/config.toml
```

Select it once by setting the theme name at the root of that file:

```toml
theme = "hex"
```

The file carries only `[themes.hex]` and `[themes.hex.syntax_scopes]`.
Preferences and keybinds stay where they are. Running the append twice
duplicates the table, so edit the existing one instead.
