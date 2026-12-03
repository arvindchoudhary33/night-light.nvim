# night-light.nvim

The default look of [amlp33.xyz](https://amlp33.xyz) for Neovim: black and blue ink on beige paper, with a dark terminal sidebar.

| Variant          | Command                         |                                                  |
| ---------------- | ------------------------------- | ------------------------------------------------ |
| Night Light      | `:colorscheme night-light`      | beige paper, dark sidebar                        |
| Night Light Dark | `:colorscheme night-light-dark` | the site's terminal sidebar, warmed for coding   |
| Night Light Ink  | `:colorscheme night-light-ink`  | blue ink at night, lit by a warm lamp            |

Full Tree-sitter, LSP and diagnostics support. Plugins that link to Neovim's standard groups (telescope, fzf-lua, snacks, which-key, noice, flash, trouble, lazy, todo-comments, grug-far and most others) follow the theme on their own. Plugins that ship fixed colours get their own groups: neo-tree, nvim-tree, gitsigns, git-conflict, blink.cmp, nvim-cmp, mini.icons, mason, nvim-notify and rainbow-delimiters. Lualine themes for every variant are included.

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
  on_colors = function(colors, style) end,   -- change the palette ("light", "dark" or "ink") before it is used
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

obsidian.nvim sets its own dark-theme colours whatever the colorscheme. They already suit Night Light Dark and Night Light Ink. For Night Light, give it these:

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

| Role                | Night Light | Night Light Dark | Night Light Ink |
| ------------------- | ----------- | ---------------- | --------------- |
| Background          | `#f3e1b4`   | `#161513`        | `#171824`       |
| Background, raised  | `#e9d5a4`   | `#1f1d1b`        | `#1f2030`       |
| Text                | `#1a1a1a`   | `#dcd5c6`        | `#e3dccb`       |
| Comments            | `#57585e`   | `#9e988c`        | `#9092ac`       |
| Keywords            | `#1f3fbf`   | `#8199f0`        | `#8aa0f0`       |
| Control flow        | `#9c1f66`   | `#e590b8`        | `#e79ec0`       |
| Properties, folders | `#2a4a9a`   | `#adb8e6`        | `#b5c0ee`       |
| Functions           | `#0b5e66`   | `#6dc9cf`        | `#8fd0d0`       |
| Strings             | `#33601a`   | `#94d49a`        | `#a8c99a`       |
| Numbers, constants  | `#7a4f00`   | `#e5c07b`        | `#f0c27f`       |
| Types               | `#723a93`   | `#c4a4ea`        | `#c7a8e8`       |
| Escapes, macros     | `#8a3d00`   | `#eda672`        | `#eba77e`       |
| Errors              | `#a51f18`   | `#f08a80`        | `#eb8a8a`       |
| Sidebar             | `#111213`   | `#1e1c1a`        | `#12131c`       |
| Sidebar folders     | `#7a96ff`   | `#8199f0`        | `#8aa0f0`       |

In every variant every code colour reads at WCAG AA (4.5:1) or better on the background, the cursor line and highlighted words.
