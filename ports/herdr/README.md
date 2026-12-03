# herdr

File: `ports/herdr/theme.toml`
Live path: `~/.config/herdr/config.toml`

herdr takes one config file, so this file is merged rather than linked. Append
it from the repo root:

```sh
cat ports/herdr/theme.toml >> ~/.config/herdr/config.toml
```

Select it once by setting the name in that file, under `[theme]`:

```toml
name = "hex"
```

The file carries only the `[theme]` and `[theme.custom]` tables. `auto_switch`
is false so a desktop light/dark change does not swap the palette out. Append it
once; a second append leaves two copies of each table, so edit the existing one
in place instead.
