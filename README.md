# night-light.nvim

The default look of [amlp33.xyz](https://amlp33.xyz) for Neovim: black and blue ink on beige paper, with a dark terminal sidebar.

| Variant          | Command                         |                                                  |
| ---------------- | ------------------------------- | ------------------------------------------------ |
| Night Light      | `:colorscheme night-light`      | beige paper, dark sidebar                        |
| Night Light Dark | `:colorscheme night-light-dark` | the site's terminal sidebar, warmed for coding   |

Full Tree-sitter, LSP semantic token and diagnostics support. Plugins that link to Neovim's standard groups (trouble, which-key, noice, flash, lazy, oil, aerial, dap-ui, diffview, todo-comments, grug-far, treesitter-context and most others) follow the theme on their own. Plugins that ship their own colours get matching groups: neo-tree, nvim-tree, gitsigns (including staged hunks), git-conflict, blink.cmp, nvim-cmp, nvim-navic, snacks, telescope, fzf-lua, mini.icons, mason, neotest, hop, nvim-notify, render-markdown, lspsaga and rainbow-delimiters. Completion and breadcrumb kinds are coloured like the syntax they stand for, and search matches look the same in every picker. Lualine themes for both variants are included.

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
  dark_sidebar = true,     -- set neo-tree / nvim-tree apart from the editor; false blends them in
  italic_comments = true,
  terminal_colors = true,  -- set the 16 :terminal colours
  on_colors = function(colors, style) end,   -- change the palette ("light" or "dark") before it is used
  on_highlights = function(hl, colors) end,  -- change or add highlight groups
})
```

`on_highlights` example:

```lua
on_highlights = function(hl, c)
  hl.CursorLine = { bg = c.bg_cursor }
end
```

## bufferline.nvim

bufferline builds its tab colours from the theme on its own and overwrites anything a colorscheme sets, so it needs no setup.

## obsidian.nvim

obsidian.nvim sets its own dark-theme colours whatever the colorscheme. They already suit Night Light Dark. For Night Light, give it these:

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

## Keywords

Keywords are coloured by what they do, so the shape of a function shows at a glance:

| Colour     | Keywords                                                                   |
| ---------- | -------------------------------------------------------------------------- |
| Blue       | declarations: `const` `let` `var` `function` `class` `interface` `type`    |
| Rose       | control flow: `if` `else` `switch` `for` `while` `continue` `return`       |
| Red        | error paths: `try` `catch` `finally` `throw`                               |
| Orange     | async: `async` `await`                                                     |
| Violet     | type operators: `new` `typeof` `instanceof` `keyof` `satisfies` `as`       |
| Pale blue  | modules and modifiers: `import` `export` `from` `public` `private` `readonly` |

Also for easier reading:

- function and method **definitions are bold**, calls are not
- parameters are *italic* in a warm tint of the text colour
- `this`, `self` and `super` are *italic* blue
- JSX components share the function colour; HTML tags stay blue
- inline diagnostics sit on a soft tint of their colour

## Palette

| Role                | Night Light | Night Light Dark |
| ------------------- | ----------- | ---------------- |
| Background          | `#f5e4ad`   | `#161513`        |
| Background, raised  | `#ebd89d`   | `#1f1d1b`        |
| Text                | `#1a1a1a`   | `#dcd5c6`        |
| Comments            | `#57585e`   | `#9e988c`        |
| Keywords            | `#1f3fbf`   | `#8199f0`        |
| Control flow        | `#9c1f66`   | `#e590b8`        |
| Properties, folders | `#2a4a9a`   | `#adb8e6`        |
| Functions           | `#0b5e66`   | `#6dc9cf`        |
| Strings             | `#33601a`   | `#94d49a`        |
| Numbers, constants  | `#7a4f00`   | `#e5c07b`        |
| Types               | `#723a93`   | `#c4a4ea`        |
| Escapes, macros     | `#8a3d00`   | `#eda672`        |
| Errors              | `#a51f18`   | `#f08a80`        |
| Sidebar             | `#111213`   | `#1e1c1a`        |
| Sidebar folders     | `#7a96ff`   | `#8199f0`        |

In both variants every code colour reads at WCAG AA (4.5:1) or better on the background, the cursor line and highlighted words.
