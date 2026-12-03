# herdr

File: `ports/herdr/theme.toml`
Live path: `~/.config/herdr/config.toml`

herdr takes one config file, so this file is merged rather than linked. Append
it from the repo root:

```sh
cat ports/herdr/theme.toml >> ~/.config/herdr/config.toml
```

herdr picks a base theme by `[theme] name` and overlays `[theme.custom]` on it.
The overlay is hex. The base is only the fallback, for any role the overlay does
not name, so the name must be a theme herdr ships:

```toml
[theme]
name = "catppuccin-latte"
auto_switch = false
```

Keep `name` as shipped. `name = "hex"` names a base herdr does not have, and
herdr will not load the file. The overlay below sets every token hex uses, so
catppuccin-latte barely shows.

The file carries only the `[theme]` and `[theme.custom]` tables. `auto_switch`
is false so a desktop light/dark change does not swap the palette out. Append it
once; a second append leaves two copies of each table, so edit the existing one
in place instead.
