# foot

| file | what it is |
| --- | --- |
| `foot-custom.svg` | the window art: dark tile, green chevron, grey cursor bar |
| `foot.desktop` | foot's entry, with `Icon` pointed at `foot-custom` |

Colours are the dark tier of `tokens.css`: the tile is `--bg` and the chevron is
`--accent-strong`. The 1px hairline and the cursor bar are muted derivations on
that surface and have no published token.

## Install

```zsh
ln -s "$PWD/ports/foot/foot-custom.svg" ~/.local/share/icons/hicolor/scalable/apps/foot-custom.svg
ln -s "$PWD/ports/foot/foot-custom.svg" ~/.local/share/icons/breeze-dark/apps/48/foot.svg
ln -s "$PWD/ports/foot/foot.desktop" ~/.local/share/applications/foot.desktop
```

The first link carries the launcher and the task manager, the second the window
overview, the third the entry itself. The art is linked twice on purpose.

## The art is installed twice

The entry sets `Icon=foot-custom`, so every surface that reads the entry finds
the art in `hicolor` under that name. The window overview does not read the
entry: foot sends its window icon as a name equal to its app id, so the
compositor asks the icon theme for `foot`.

`hicolor` cannot answer that request. Qt keeps the last exact-size match across
base icon directories, and the distro's own `hicolor/48x48/apps/foot.png` wins
every 48px tie against a user file in `hicolor`. The selected icon theme's own
`apps/48` does win, so the same art is linked there as `foot.svg`.

That second link is the only one tied to the installed icon theme. Switching
away from `breeze-dark` puts the upstream icon back in the overview; add the
same link under the new theme's `apps/48` to keep the art.

The art keeps the name `foot-custom` here because the entry points `Icon` at it.
`foot.svg` exists only at the theme link, and renaming the file here would only
move that problem to `hicolor`.

## Why the entry is copied

foot ships its own desktop entry. This one is a copy so that `Icon` names the
hex art; a desktop entry has no hook to change one key of an installed entry, so
a user file with the same basename replaces it whole.

The cost is drift. The copy is pinned at the `Name`, `GenericName`, `Keywords`
and `Categories` foot had when it was taken, so a later rename upstream is
missed. Re-read it against the packaged `foot.desktop` when you touch it, and
keep `Exec=foot` and `Terminal=false` as upstream has them.

Reinstalling the foot package does not remove the copy in
`~/.local/share/applications`; the user file keeps winning until it is deleted.
