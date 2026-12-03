# YouTube

| file | what it is |
| --- | --- |
| `hex.css` | the hex palette as custom CSS for Enhancer for YouTube |

The extension injects only CSS you paste into its own settings, so there is no
live path and nothing to link. Edit `hex.css` here, then paste the whole file
into Enhancer for YouTube, Custom CSS.

The theme is dark only. YouTube's own dark mode must be on, or the rules do not
match. It remaps YouTube's `--yt-spec-*` tokens onto the palette, pins the
selection pair so the highlight stays readable, and repaints the few surfaces
YouTube draws outside its token system.

Colours are the dark tier of `tokens.css`; each custom property is prefixed
`--rb-` and named after the role it carries.
