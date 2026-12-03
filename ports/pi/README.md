# Pi

`hex-dark.json` is the hex palette for Pi, dark only.

Live path: `~/.pi/agent/themes/hex-dark.json`

```
ln -s "$PWD/ports/pi/hex-dark.json" ~/.pi/agent/themes/hex-dark.json
```

Select it once: open `/settings`, choose Theme, then `hex-dark`. Or set it in
`~/.pi/agent/settings.json`:

```json
{ "theme": "hex-dark" }
```

Pi reads user themes from `<agent-dir>/themes/<name>.json` and takes the file
name as the theme name. Run `/reload` after editing the file.
