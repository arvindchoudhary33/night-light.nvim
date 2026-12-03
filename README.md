# night-light.nvim

The default look of [amlp33.xyz](https://amlp33.xyz) for Neovim: black and blue ink on beige paper, with a dark terminal sidebar.

Full Tree-sitter, LSP and diagnostics support. Plugins that link to Neovim's standard groups (telescope, fzf-lua, snacks, which-key, noice, flash, trouble, lazy, todo-comments, grug-far and most others) follow the theme on their own. Plugins that ship fixed colours get their own groups: neo-tree, nvim-tree, gitsigns, git-conflict, blink.cmp, nvim-cmp, mini.icons, mason, nvim-notify and rainbow-delimiters. A lualine theme is included.

## Requirements

- Neovim >= 0.10
- True-color terminal

## Install

### lazy.nvim / LazyVim

```lua
{
  "arvindchoudhary33/night-light.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("night-light").setup()
    vim.cmd.colorscheme("night-light")
  end,
}
```

## Options

```lua
require("night-light").setup({
  transparent = false,     -- leave the editor background to the terminal
  dark_sidebar = true,     -- dark neo-tree / nvim-tree; false keeps them on paper
  italic_comments = true,
  terminal_colors = true,  -- set the 16 :terminal colours
  on_colors = function(colors) end,          -- change the palette before it is used
  on_highlights = function(hl, colors) end,  -- change or add highlight groups
})
```

`on_highlights` example:

```lua
on_highlights = function(hl, c)
  hl.CursorLine = { bg = c.bg_cursor }
end
```

## obsidian.nvim

obsidian.nvim sets its own dark-theme colours whatever the colorscheme. Give it these to match:

```lua
ui = {
  hl_groups = {
    ObsidianTodo = { bold = true, fg = "#8a3d00" },
    ObsidianDone = { bold = true, fg = "#33601a" },
    ObsidianRightArrow = { bold = true, fg = "#8a3d00" },
    ObsidianTilde = { bold = true, fg = "#a51f18" },
    ObsidianImportant = { bold = true, fg = "#a51f18" },
    ObsidianBullet = { bold = true, fg = "#1f3fbf" },
    ObsidianRefText = { underline = true, fg = "#1f3fbf" },
    ObsidianExtLinkIcon = { fg = "#1f3fbf" },
    ObsidianTag = { italic = true, fg = "#2a4a9a" },
    ObsidianBlockID = { italic = true, fg = "#2a4a9a" },
    ObsidianHighlightText = { bg = "#e5c07b" },
  },
},
```

## Palette

| Role                   | Colour    |
| ---------------------- | --------- |
| Paper                  | `#f3e1b4` |
| Paper, raised          | `#e9d5a4` |
| Ink                    | `#1a1a1a` |
| Comments               | `#57585e` |
| Keywords               | `#1f3fbf` |
| Properties, folders    | `#2a4a9a` |
| Functions              | `#0b5e66` |
| Strings                | `#33601a` |
| Numbers, constants     | `#7a4f00` |
| Types                  | `#723a93` |
| Escapes, macros        | `#8a3d00` |
| Errors                 | `#a51f18` |
| Sidebar                | `#111213` |
| Sidebar folders        | `#7a96ff` |

Every code colour reads at WCAG AA (4.5:1) or better on the paper, the cursor line and highlighted words.
