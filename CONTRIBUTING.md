# Contributing

Thanks for helping. Fixes, plugin support and small improvements are all welcome. This guide keeps it short.

## How the code is laid out

```
colors/                     one file per theme, each just loads the theme
lua/night-light/
  palette.lua               every colour, for each theme
  init.lua                  loads a theme
  config.lua                options and their defaults
  groups/editor.lua         editor UI: floats, menus, search, diagnostics
  groups/syntax.lua         code colours: Tree-sitter and classic syntax groups
  groups/lsp.lua            LSP semantic tokens and references
  groups/plugins/*.lua      one file per plugin (or small group of plugins)
  groups/init.lua           the list of group files that get loaded
  kinds.lua                 colours for completion and symbol kinds
  lualine.lua               the lualine theme
lua/lualine/themes/         lets lualine find the theme by name
scripts/check.lua           loads every theme and checks contrast
scripts/swatches.lua        builds the README colour swatches in assets/swatches/
scripts/extras.lua          builds the kitty and tmux themes in extras/
extras/                     kitty and tmux themes, made by scripts/extras.lua (do not edit by hand)
```

## Rules

1. **Use palette names, not hex codes.** Write `fg = p.blue`, never `fg = "#1f3fbf"`. Every colour lives in `palette.lua`, so all themes stay in sync.
2. **Every change must work in all three themes.** Try it with `night-light`, `night-light-dark` and `night-light-soft`.
3. **Text must stay readable.** Code colours need a contrast of at least 4.5:1 on the background, the cursor line and highlighted words. `scripts/check.lua` checks this for you.
4. **Get highlight group names from the plugin's source code.** Search the plugin for `nvim_set_hl` or `hi default`, and copy the exact names. Do not guess them.
5. **Only add groups that need it.** If a plugin already links its groups to standard ones like `Normal`, `Comment` or `Search`, it follows the theme by itself. Only add groups for plugins that ship fixed colours or look wrong.

## Add support for a plugin

1. Find the plugin's highlight groups in its source code.
2. Create `lua/night-light/groups/plugins/<plugin>.lua`:

   ```lua
   -- example.nvim ships fixed colours.
   local M = {}

   function M.get(p, _)
     return {
       ExampleTitle = { fg = p.blue, bold = true },
       ExampleMuted = { fg = p.muted },
       ExampleBorder = "FloatBorder", -- a string links to another group
     }
   end

   return M
   ```

3. Add `"plugins.<plugin>"` to the list in `lua/night-light/groups/init.lua`.
4. Add the plugin to the "Supported plugins" list in `README.md`.

## Change a colour

1. Edit the colour in `lua/night-light/palette.lua`.
2. Run the check (below). If a colour fails, make it darker (light theme) or lighter (dark theme) until it passes.
3. If the colour appears in the README colour tables, update it there too, in both the swatch file name and the hex code. Then rebuild the swatches:

   ```sh
   nvim --clean --headless -l scripts/swatches.lua
   ```

   It writes a swatch for every colour in the tables and deletes unused ones. It fails if a table colour is not in `palette.lua`.

4. Rebuild the kitty and tmux themes so they match:

   ```sh
   nvim --clean --headless -l scripts/extras.lua
   ```

## Test your change

Run the check from the repo root:

```sh
nvim --clean --headless -l scripts/check.lua
```

It loads every theme and prints the lowest contrast it found. It exits with an error if a theme fails to load or a colour is too faint.

Then look at it for real:

```sh
nvim -c "set rtp^=$(pwd)" -c "colorscheme night-light" some-file.ts
```

This loads your local copy on top of your normal config, so you see it with your own plugins.

Inside Neovim, `:Inspect` shows which highlight groups are under the cursor. That is the quickest way to find the group behind a colour.

## Commits and pull requests

- Write commit messages as one line in [Conventional Commits](https://www.conventionalcommits.org) style, for example `feat(plugins): add oil.nvim support` or `fix(dark): raise comment contrast`.
- Keep one change per pull request.
- For anything visual, add a before and after screenshot of each theme.
