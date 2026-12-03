# btop

File: `ports/btop/hex.theme`
Live path: `~/.config/btop/themes/hex.theme`

Link it from the repo root:

```sh
ln -s "$PWD/ports/btop/hex.theme" ~/.config/btop/themes/hex.theme
```

Select it once by setting the theme name in `~/.config/btop/btop.conf`:

```conf
color_theme = "hex"
```

btop names a theme after its file, so the theme is `hex`. That choice lives in
`btop.conf`, not in the theme file, and a fresh btop starts on `Default` until
it is set again.
