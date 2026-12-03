# DataGrip

`Hex.icls` is the hex editor colour scheme. It colours the editor, the console
and the gutter. Tabs, toolbars, tool windows and the data editor grid stay
Darcula until a hex UI theme plugin lands.

Live path: `~/.config/JetBrains/DataGrip*/colors/Hex.icls`. The config dir
carries the release version, so link every numeric one that exists:

```
for cfg in ~/.config/JetBrains/DataGrip<->.<->(N/); do
  ln -sfn "$PWD/ports/datagrip/Hex.icls" "$cfg/colors/Hex.icls"
done
```

Select it once under Settings, Editor, Color Scheme. Each config dir remembers
its own choice, so a new release needs the pick again.
