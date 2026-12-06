# night-light.nvim

_Only an idiot would create a theme in these times, but here I am._

A Neovim colorscheme based on the default look of [amlp33.xyz](https://amlp33.xyz): black and blue ink on beige paper, with a dark sidebar. It comes in a light version and two dark ones.

![Night Light](assets/light.png)

![Night Light Dark](assets/dark.png)

![Night Light Soft](assets/soft.png)

## Themes

| Theme            | Command                         | Looks like                                          |
| ---------------- | ------------------------------- | --------------------------------------------------- |
| Night Light      | `:colorscheme night-light`      | beige paper, dark file tree                         |
| Night Light Dark | `:colorscheme night-light-dark` | the site's terminal sidebar: near-black, bright ink |
| Night Light Soft | `:colorscheme night-light-soft` | warm charcoal, made for long coding sessions        |

## Facts

- Three themes, one plugin, no dependencies.
- Every code colour has a contrast of at least 4.5:1 against the background, the cursor line and highlighted words. That is the WCAG AA level for normal text. Run `scripts/check.lua` to verify it.
- Keywords are coloured by what they do: declarations, control flow, error paths and async each get their own colour.
- Function definitions are bold. Parameters and `this` are italic.
- About 590 highlight groups, covering the editor, Tree-sitter, LSP semantic tokens, diagnostics and the plugins listed below.
- Ships lualine themes for all three.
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
    vim.cmd.colorscheme("night-light") -- or "night-light-dark", "night-light-soft"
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
  on_colors = function(colors, style) end,   -- change colours; style is "light", "dark" or "soft"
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

## Kitty and tmux

The [`extras`](extras) folder has matching themes for both, in all three versions. The commands below use Night Light Dark; swap in `night-light` or `night-light-soft` for the others. If you installed with lazy.nvim, the repo is in `~/.local/share/nvim/lazy/night-light.nvim`.

**Kitty:** copy the theme into kitty's themes folder, then pick it:

```sh
mkdir -p ~/.config/kitty/themes
cp extras/kitty/night-light-dark.conf ~/.config/kitty/themes/
kitten themes "Night Light Dark"
```

It also shows up in the `kitten themes` list. If you use kitty's automatic light and dark themes, choose it there and save it as your dark theme.

**tmux:** add this line to `~/.tmux.conf`, with the path to your copy of the repo:

```tmux
source-file ~/path/to/night-light.nvim/extras/tmux/night-light-dark.tmux
```

The session name on the left turns amber while the prefix key is held.

## Colours

### Base

| Used for            | Night Light | Night Light Dark | Night Light Soft |
| ------------------- | ----------- | ---------------- | ---------------- |
| Background | <img src="assets/swatches/f5e4ad.svg" width="48" height="20" align="absmiddle"> `#f5e4ad` | <img src="assets/swatches/111213.svg" width="48" height="20" align="absmiddle"> `#111213` | <img src="assets/swatches/161513.svg" width="48" height="20" align="absmiddle"> `#161513` |
| Popups, cursor line | <img src="assets/swatches/ebd89d.svg" width="48" height="20" align="absmiddle"> `#ebd89d` | <img src="assets/swatches/1c1d1f.svg" width="48" height="20" align="absmiddle"> `#1c1d1f` | <img src="assets/swatches/1f1d1b.svg" width="48" height="20" align="absmiddle"> `#1f1d1b` |
| Highlighted words | <img src="assets/swatches/e5d093.svg" width="48" height="20" align="absmiddle"> `#e5d093` | <img src="assets/swatches/2b2c2e.svg" width="48" height="20" align="absmiddle"> `#2b2c2e` | <img src="assets/swatches/2a2825.svg" width="48" height="20" align="absmiddle"> `#2a2825` |
| Selection | <img src="assets/swatches/cec6b0.svg" width="48" height="20" align="absmiddle"> `#cec6b0` | <img src="assets/swatches/283252.svg" width="48" height="20" align="absmiddle"> `#283252` | <img src="assets/swatches/2e3244.svg" width="48" height="20" align="absmiddle"> `#2e3244` |
| Text | <img src="assets/swatches/1a1a1a.svg" width="48" height="20" align="absmiddle"> `#1a1a1a` | <img src="assets/swatches/d0d0d0.svg" width="48" height="20" align="absmiddle"> `#d0d0d0` | <img src="assets/swatches/dcd5c6.svg" width="48" height="20" align="absmiddle"> `#dcd5c6` |
| Comments | <img src="assets/swatches/57585e.svg" width="48" height="20" align="absmiddle"> `#57585e` | <img src="assets/swatches/9a9ca1.svg" width="48" height="20" align="absmiddle"> `#9a9ca1` | <img src="assets/swatches/9e988c.svg" width="48" height="20" align="absmiddle"> `#9e988c` |
| Line numbers, hints | <img src="assets/swatches/8f8160.svg" width="48" height="20" align="absmiddle"> `#8f8160` | <img src="assets/swatches/6c6e73.svg" width="48" height="20" align="absmiddle"> `#6c6e73` | <img src="assets/swatches/6e6a62.svg" width="48" height="20" align="absmiddle"> `#6e6a62` |
| File tree | <img src="assets/swatches/111213.svg" width="48" height="20" align="absmiddle"> `#111213` | <img src="assets/swatches/0b0c0d.svg" width="48" height="20" align="absmiddle"> `#0b0c0d` | <img src="assets/swatches/1e1c1a.svg" width="48" height="20" align="absmiddle"> `#1e1c1a` |
| Status bar | <img src="assets/swatches/ebd89d.svg" width="48" height="20" align="absmiddle"> `#ebd89d` | <img src="assets/swatches/1c1d1f.svg" width="48" height="20" align="absmiddle"> `#1c1d1f` | <img src="assets/swatches/1e1c1a.svg" width="48" height="20" align="absmiddle"> `#1e1c1a` |

### Code

| Used for                                   | Night Light | Night Light Dark | Night Light Soft |
| ------------------------------------------ | ----------- | ---------------- | ---------------- |
| Declarations: `const` `function` `class` | <img src="assets/swatches/1f3fbf.svg" width="48" height="20" align="absmiddle"> `#1f3fbf` | <img src="assets/swatches/7a96ff.svg" width="48" height="20" align="absmiddle"> `#7a96ff` | <img src="assets/swatches/8199f0.svg" width="48" height="20" align="absmiddle"> `#8199f0` |
| Control flow: `if` `for` `return` | <img src="assets/swatches/9c1f66.svg" width="48" height="20" align="absmiddle"> `#9c1f66` | <img src="assets/swatches/f28cc2.svg" width="48" height="20" align="absmiddle"> `#f28cc2` | <img src="assets/swatches/e590b8.svg" width="48" height="20" align="absmiddle"> `#e590b8` |
| Error paths: `try` `catch` `throw`, errors | <img src="assets/swatches/a51f18.svg" width="48" height="20" align="absmiddle"> `#a51f18` | <img src="assets/swatches/ff7b72.svg" width="48" height="20" align="absmiddle"> `#ff7b72` | <img src="assets/swatches/f08a80.svg" width="48" height="20" align="absmiddle"> `#f08a80` |
| Async: `async` `await`; escapes | <img src="assets/swatches/8a3d00.svg" width="48" height="20" align="absmiddle"> `#8a3d00` | <img src="assets/swatches/f2a46b.svg" width="48" height="20" align="absmiddle"> `#f2a46b` | <img src="assets/swatches/eda672.svg" width="48" height="20" align="absmiddle"> `#eda672` |
| Types, type operators: `new` `typeof` | <img src="assets/swatches/723a93.svg" width="48" height="20" align="absmiddle"> `#723a93` | <img src="assets/swatches/c6a0f6.svg" width="48" height="20" align="absmiddle"> `#c6a0f6` | <img src="assets/swatches/c4a4ea.svg" width="48" height="20" align="absmiddle"> `#c4a4ea` |
| Imports, modifiers, properties, folders | <img src="assets/swatches/2a4a9a.svg" width="48" height="20" align="absmiddle"> `#2a4a9a` | <img src="assets/swatches/a8b9f5.svg" width="48" height="20" align="absmiddle"> `#a8b9f5` | <img src="assets/swatches/adb8e6.svg" width="48" height="20" align="absmiddle"> `#adb8e6` |
| Functions, JSX components | <img src="assets/swatches/0b5e66.svg" width="48" height="20" align="absmiddle"> `#0b5e66` | <img src="assets/swatches/56d4dd.svg" width="48" height="20" align="absmiddle"> `#56d4dd` | <img src="assets/swatches/6dc9cf.svg" width="48" height="20" align="absmiddle"> `#6dc9cf` |
| Strings | <img src="assets/swatches/33601a.svg" width="48" height="20" align="absmiddle"> `#33601a` | <img src="assets/swatches/7ee787.svg" width="48" height="20" align="absmiddle"> `#7ee787` | <img src="assets/swatches/94d49a.svg" width="48" height="20" align="absmiddle"> `#94d49a` |
| Numbers, constants, warnings | <img src="assets/swatches/7a4f00.svg" width="48" height="20" align="absmiddle"> `#7a4f00` | <img src="assets/swatches/e5c07b.svg" width="48" height="20" align="absmiddle"> `#e5c07b` | <img src="assets/swatches/e5c07b.svg" width="48" height="20" align="absmiddle"> `#e5c07b` |
| Parameters (italic) | <img src="assets/swatches/522c0d.svg" width="48" height="20" align="absmiddle"> `#522c0d` | <img src="assets/swatches/e3c4a2.svg" width="48" height="20" align="absmiddle"> `#e3c4a2` | <img src="assets/swatches/e5be9c.svg" width="48" height="20" align="absmiddle"> `#e5be9c` |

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

obsidian.nvim always uses its own colours, which are made for dark themes. They suit Night Light Dark and Night Light Soft. For Night Light, add these to your obsidian.nvim config:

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
