# Neovim

`hex.lua` is the hex colourscheme. It sets gui colours only, so Neovim needs
`termguicolors` on.

Live path: `~/.config/nvim/colors/hex.lua`

```
ln -s "$PWD/ports/nvim/hex.lua" ~/.config/nvim/colors/hex.lua
```

Select it once in your config:

```lua
vim.o.termguicolors = true
vim.cmd.colorscheme("hex")
```
