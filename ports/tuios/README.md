# tuios

`hex.json` is the hex palette for tuios. The file's `id` is the theme name.

Live path: `~/.config/tuios/themes/hex.json`

```
ln -s "$PWD/ports/tuios/hex.json" ~/.config/tuios/themes/hex.json
```

Select it once:

```
tuios set-config appearance.theme hex
```

tuios registers every `<id>.json` in its themes dir, so the theme also appears
in the theme picker as `hex`.
