# algorchalk

`algorchalk` is a Neovim colorscheme with a bright high-contrast palette and a structure that is meant to stay easy to extend.

It is built around three layers:

- `palette.lua`: color tokens and theme knobs
- `theme.lua`: generic highlight groups and links
- `init.lua`: the loader that merges overrides and applies highlights

## Features

- broad coverage for core Vim highlight groups
- Treesitter and LSP semantic token mappings
- palette-driven customization
- targeted fallbacks for languages that do not expose useful shared captures
- support for comment/docstring distinctions and other semantic accents

## Install

### `lazy.nvim`

```lua
{
  "YourName/algorchalk",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("algorchalk")
  end,
}
```

### Local path during development

```lua
{
  dir = vim.fn.stdpath("config") .. "/lua/algorchalk",
  name = "algorchalk",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("algorchalk")
  end,
}
```

## Usage

```vim
:colorscheme algorchalk
```

```lua
vim.cmd.colorscheme("algorchalk")
```

## Customization

You can override palette values or highlight groups directly:

```lua
require("algorchalk").load({
  palette = {
    syntax = {
      string = "#8be08b",
      keyword = "#ffb347",
      punctuation = "#6fd3ff",
    },
    ui = {
      comment_heading_background = "#24142f",
    },
  },
  groups = {
    CursorLine = { bg = "#202020" },
  },
})
```

The intended workflow is:

- tune colors in `palette.lua`
- keep semantic mappings in `theme.lua`
- only add targeted fallbacks when a language or syntax source refuses to classify tokens well

## Layout

```text
algorchalk/
  README.md
  colors/
    algorchalk.lua
  lua/
    algorchalk/
      init.lua
      palette.lua
      theme.lua
```

## Publishing Notes

To publish this as a normal Neovim colorscheme repository, make this directory the repository root so the plugin manager sees `colors/` and `lua/` at the top level.

That means the final repo should contain:

- `README.md`
- `colors/algorchalk.lua`
- `lua/algorchalk/init.lua`
- `lua/algorchalk/palette.lua`
- `lua/algorchalk/theme.lua`
- `LICENSE`

## Philosophy

`algorchalk` aims to keep one source of truth for the palette while still handling real-world inconsistencies across:

- legacy Vim syntax
- Treesitter captures
- LSP semantic tokens

The goal is not to avoid all language-specific handling, but to keep those exceptions small and explicit.
