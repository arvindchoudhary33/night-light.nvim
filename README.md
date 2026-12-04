# night-light.nvim

A Neovim colorscheme based on the default look of [amlp33.xyz](https://amlp33.xyz): black and blue ink on beige paper, with a dark sidebar. It comes in a light and a dark version.

![Night Light](assets/light.png)

![Night Light Dark](assets/dark.png)

## Themes

| Theme            | Command                         | Looks like                                   |
| ---------------- | ------------------------------- | -------------------------------------------- |
| Night Light      | `:colorscheme night-light`      | beige paper, dark file tree                  |
| Night Light Dark | `:colorscheme night-light-dark` | warm charcoal, made for long coding sessions |

## Facts

- Two themes, one plugin, no dependencies.
- Every code colour has a contrast of at least 4.5:1 against the background, the cursor line and highlighted words. That is the WCAG AA level for normal text. Run `scripts/check.lua` to verify it.
- Keywords are coloured by what they do: declarations, control flow, error paths and async each get their own colour.
- Function definitions are bold. Parameters and `this` are italic.
- About 590 highlight groups, covering the editor, Tree-sitter, LSP semantic tokens, diagnostics and the plugins listed below.
- Ships lualine themes for both versions.
- Tested on Neovim 0.12. Needs Neovim 0.10 or newer and a terminal with true colour.

## Install

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "arvindchoudhary33/night-light.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("night-light").setup()
    vim.cmd.colorscheme("night-light") -- or "night-light-dark"
  end,
}
```

With LazyVim, also set it as the colorscheme:

```lua
{
  "LazyVim/LazyVim",
  opts = { colorscheme = "night-light" },
}
```

## Options

These are the defaults. You only need to pass the ones you want to change.

```lua
require("night-light").setup({
  transparent = false,     -- let the terminal background show through
  dark_sidebar = true,     -- keep the file tree a different colour from the editor
  italic_comments = true,
  terminal_colors = true,  -- set the 16 colours used by :terminal
  on_colors = function(colors, style) end,   -- change colours; style is "light" or "dark"
  on_highlights = function(hl, colors) end,  -- change or add highlight groups
})
```

Example: turn off bold function names.

```lua
on_highlights = function(hl, c)
  hl["@function"] = { fg = c.teal }
  hl["@function.method"] = { fg = c.teal }
end
```

## Screenshots

Completion menu, light and dark:

![Completion in Night Light](assets/light-completion.png)

![Completion in Night Light Dark](assets/dark-completion.png)

## Colours

![Night Light palette](assets/palette-light.png)

![Night Light Dark palette](assets/palette-dark.png)

### Base

| Used for            | Night Light | Night Light Dark |
| ------------------- | ----------- | ---------------- |
| Background          | `#f5e4ad`   | `#161513`        |
| Popups, cursor line | `#ebd89d`   | `#1f1d1b`        |
| Highlighted words   | `#e5d093`   | `#2a2825`        |
| Selection           | `#cec6b0`   | `#2e3244`        |
| Text                | `#1a1a1a`   | `#dcd5c6`        |
| Comments            | `#57585e`   | `#9e988c`        |
| Line numbers, hints | `#8f8160`   | `#6e6a62`        |
| File tree           | `#111213`   | `#1e1c1a`        |
| Status bar          | `#ebd89d`   | `#1e1c1a`        |

### Code

| Used for                                   | Night Light | Night Light Dark |
| ------------------------------------------ | ----------- | ---------------- |
| Declarations: `const` `function` `class`   | `#1f3fbf`   | `#8199f0`        |
| Control flow: `if` `for` `return`          | `#9c1f66`   | `#e590b8`        |
| Error paths: `try` `catch` `throw`, errors | `#a51f18`   | `#f08a80`        |
| Async: `async` `await`; escapes            | `#8a3d00`   | `#eda672`        |
| Types, type operators: `new` `typeof`      | `#723a93`   | `#c4a4ea`        |
| Imports, modifiers, properties, folders    | `#2a4a9a`   | `#adb8e6`        |
| Functions, JSX components                  | `#0b5e66`   | `#6dc9cf`        |
| Strings                                    | `#33601a`   | `#94d49a`        |
| Numbers, constants, warnings               | `#7a4f00`   | `#e5c07b`        |
| Parameters (italic)                        | `#522c0d`   | `#e5be9c`        |

All colours live in [`lua/night-light/palette.lua`](lua/night-light/palette.lua).

## Keywords

Keywords are coloured by what they do, so you can see the shape of a function at a glance.

| Colour    | Keywords                                                            |
| --------- | ------------------------------------------------------------------- |
| Blue      | `const` `let` `var` `function` `class` `interface` `type` `extends` |
| Rose      | `if` `else` `switch` `case` `for` `of` `while` `continue` `return`  |
| Red       | `try` `catch` `finally` `throw` `debugger`                          |
| Orange    | `async` `await`                                                     |
| Violet    | `new` `typeof` `instanceof` `keyof` `satisfies` `as`                |
| Pale blue | `import` `export` `from` `public` `private` `readonly`              |

## Supported plugins

These get their own colours from the theme:

- **Files:** neo-tree, nvim-tree, mini.icons
- **Git:** gitsigns (including staged changes), git-conflict
- **Completion:** blink.cmp, nvim-cmp, with each kind coloured like its code
- **Pickers:** snacks.picker, telescope, fzf-lua, with the same match colour in all of them
- **Breadcrumbs:** nvim-navic
- **Testing:** neotest
- **Motion:** hop.nvim
- **Markdown:** render-markdown.nvim
- **Other:** snacks.nvim, mason, nvim-notify, lspsaga, rainbow-delimiters, lualine

These use Neovim's standard highlight groups, so they follow the theme without extra setup: trouble, which-key, noice, flash, leap, lazy.nvim, oil, aerial, nvim-dap-ui, diffview, todo-comments, grug-far, treesitter-context, indent-blankline, bufferline and most other plugins.

### obsidian.nvim

obsidian.nvim always uses its own colours, which are made for dark themes. They suit Night Light Dark. For Night Light, add these to your obsidian.nvim config:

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

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

Free to use, change and share. See [LICENSE](LICENSE).
