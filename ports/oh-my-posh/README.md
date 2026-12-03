# oh-my-posh

| file | what it is |
| --- | --- |
| `hex.toml` | the hex prompt: three lines and a transient prompt |

Pass the file to `init`, which bakes the path into the shell code it prints:

```zsh
eval "$(oh-my-posh init zsh --config ~/path/to/ports/oh-my-posh/hex.toml)"
```

Setting `POSH_THEME` alone does not select a theme.

## The env facts

oh-my-posh renders from the theme alone and runs no command, so two facts come
in through the environment:

- `OMP_SUDO`: a lock while sudo holds cached credentials.
- `OMP_MISE`: `healthy` or `unhealthy` in a directory mise owns, empty
  elsewhere.

Set both in a `precmd` hook registered before the init line, or the sudo lock is
blank and the mise segment stale. The hook checks `sudo -n true` for the first,
and runs `mise doctor` under a short timeout for the second.

The prompt draws a box lid and branch, the last exit code, the path at two
components, the Go version, the Kubernetes context and a mode glyph. A
submitted command collapses it to the floor and the glyph.

Colours are the dark tier of `tokens.css`.
