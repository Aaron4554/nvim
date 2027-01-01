-- [[ Installing and Configuring Plugins ]]
--
-- To install a plugin simply call `vim.pack.add` with its git url.
-- This will download the default branch of the plugin, which will usually be `main` or `master`
-- You can also have more advanced specs, which we will talk about later.
--
-- For most plugins its not enough to install them, you also need to call their `.setup()` to start them.
--
-- For example, lets say we want to install `guess-indent.nvim` - a plugin for
-- automatically detecting and setting the indentation.
--
-- We first install it from https://github.com/NMAC427/guess-indent.nvim
-- and then call its `setup()` function to start it with default settings.
vim.pack.add { GH 'NMAC427/guess-indent.nvim' }
require('guess-indent').setup {}

-- Here is a more advanced configuration example that passes options to `gitsigns.nvim`
--
-- See `:help gitsigns` to understand what each configuration key does.
-- Adds git related signs to the gutter, as well as utilities for managing changes
vim.pack.add { GH 'lewis6991/gitsigns.nvim' }
local gitsigns = require 'gitsigns'
gitsigns.setup {
  signs = {
    add = { text = '+' }, ---@diagnostic disable-line: missing-fields
    change = { text = '~' }, ---@diagnostic disable-line: missing-fields
    delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
    topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
    changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
  },
  -- gitsigns.nvim's recommended keymaps:
  on_attach = function(bufnr)
    -- Navigation
    vim.keymap.set('n', ']c', function()
      if vim.wo.diff then
        vim.cmd.normal { ']c', bang = true }
      else
        gitsigns.nav_hunk 'next'
      end
    end, { desc = 'Jump to next git [c]hange', buf = bufnr })

    vim.keymap.set('n', '[c', function()
      if vim.wo.diff then
        vim.cmd.normal { '[c', bang = true }
      else
        gitsigns.nav_hunk 'prev'
      end
    end, { desc = 'Jump to previous git [c]hange', buf = bufnr })

    -- Visual mode actions
    vim.keymap.set('v', '<leader>gs', function() gitsigns.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, { desc = '[g]it [s]tage hunk', buf = bufnr })
    vim.keymap.set('v', '<leader>gr', function() gitsigns.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, { desc = '[g]it [r]eset hunk', buf = bufnr })
    -- Normal mode actions
    vim.keymap.set('n', '<leader>gs', gitsigns.stage_hunk, { desc = '[g]it [s]tage hunk', buf = bufnr })
    vim.keymap.set('n', '<leader>gr', gitsigns.reset_hunk, { desc = '[g]it [r]eset hunk', buf = bufnr })
    vim.keymap.set('n', '<leader>gS', gitsigns.stage_buffer, { desc = '[g]it [S]tage buffer', buf = bufnr })
    vim.keymap.set('n', '<leader>gR', gitsigns.reset_buffer, { desc = '[g]it [R]eset buffer', buf = bufnr })
    vim.keymap.set('n', '<leader>gh', gitsigns.preview_hunk, { desc = '[g]it preview [h]unk', buf = bufnr })
    vim.keymap.set('n', '<leader>gi', gitsigns.preview_hunk_inline, { desc = '[g]it preview hunk [i]nline', buf = bufnr })
    vim.keymap.set('n', '<leader>gb', function() gitsigns.blame_line { full = true } end, { desc = '[g]it [b]lame line', buf = bufnr })
    vim.keymap.set('n', '<leader>gd', gitsigns.diffthis, { desc = '[g]it [d]iff against index', buf = bufnr })
    vim.keymap.set('n', '<leader>gD', function() gitsigns.diffthis '~' end, { desc = '[g]it [D]iff against last commit', buf = bufnr })
    vim.keymap.set('n', '<leader>gQ', function() gitsigns.setqflist 'all' end, { desc = '[g]it hunk [Q]uickfix list (all files in repo)', buf = bufnr })
    vim.keymap.set('n', '<leader>gq', gitsigns.setqflist, { desc = '[g]it hunk [q]uickfix list (all changes in this file)', buf = bufnr })
    -- Toggles
    vim.keymap.set('n', '<leader>tb', gitsigns.toggle_current_line_blame, { desc = '[t]oggle git show [b]lame line', buf = bufnr })
    vim.keymap.set('n', '<leader>tw', gitsigns.toggle_word_diff, { desc = '[t]oggle git intra-line [w]ord diff', buf = bufnr })
    -- Text object
    vim.keymap.set({ 'o', 'x' }, 'ih', gitsigns.select_hunk, { desc = 'text object [i]nside [h]unk', buf = bufnr })
  end,
}

-- Useful plugin to show you pending keybinds.
vim.pack.add { GH 'folke/which-key.nvim' }
require('which-key').setup {
  -- Delay between pressing a key and opening which-key (milliseconds)
  delay = 0,
  icons = { mappings = vim.g.have_nerd_font },
  -- Document existing key chains
  spec = {
    { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
    { '<leader>t', group = '[T]oggle' },
    { '<leader>g', group = '[g]it', mode = { 'n', 'v' } }, -- Enable gitsigns recommended keymaps first
    { 'gr', group = 'LSP Actions', mode = { 'n' } },
  },
}

-- [[ Colorscheme ]]
-- You can easily change to a different colorscheme.
-- Change the name of the colorscheme plugin below, and then
-- change the command under that to load whatever the name of that colorscheme is.
--
-- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
vim.pack.add { { src = GH 'catppuccin/nvim', name = 'catppuccin' } }
---@diagnostic disable-next-line: missing-fields
require('catppuccin').setup {
  flavour = 'frappe',
  transparent_background = true,
  styles = {
    comments = { 'italic' },
  },
  integrations = {
    blink_cmp = true,
    gitsigns = true,
    mini = { enabled = true },
  },
}

-- Load the colorscheme here.
-- Like many other themes, this one has different styles, and you could load
-- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
vim.cmd.colorscheme 'catppuccin-frappe'

-- Cursor color
vim.api.nvim_set_hl(0, 'Cursor', { fg = '#FFFFFF', bg = '#A300A3' })
vim.opt.guicursor = 'n-v-c-sm:block-Cursor,i-ci-ve:ver25-Cursor,r-cr-o:hor20-Cursor'

-- Cursor smear
vim.pack.add { GH 'sphamba/smear-cursor.nvim' }
require('smear_cursor').setup {
  transparent_bg_fallback_color = '#303446',
  smear_insert_mode = false,
}

-- Highlight todo, notes, etc in comments
vim.pack.add { GH 'folke/todo-comments.nvim' }
require('todo-comments').setup { signs = false }

-- [[ mini.nvim ]]
--  A collection of various small independent plugins/modules
vim.pack.add { GH 'nvim-mini/mini.nvim' }

-- If a nerd font is available, load the icons module for pretty icons in various plugins.
if vim.g.have_nerd_font then
  require('mini.icons').setup()
  -- Used for backwards compatibility with plugins that require `nvim-web-devicons` (e.g. telescope.nvim)
  MiniIcons.mock_nvim_web_devicons()
end

-- Better Around/Inside textobjects
--
-- Examples:
--  - va)  - [V]isually select [A]round [)]paren
--  - yiiq - [Y]ank [I]nside [I]+1 [Q]uote
--  - ci'  - [C]hange [I]nside [']quote
require('mini.ai').setup {
  -- NOTE: Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12 (see `:help treesitter-incremental-selection`)
  mappings = {
    around_next = 'aa',
    inside_next = 'ii',
  },
  n_lines = 500,
}

-- Add/delete/replace surroundings (brackets, quotes, etc.)
--
-- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
-- - sd'   - [S]urround [D]elete [']quotes
-- - sr)'  - [S]urround [R]eplace [)] [']
require('mini.surround').setup()
-- Auto-close brackets and quotes
require('mini.pairs').setup()

-- Simple and easy statusline.
--  You could remove this setup call if you don't like it,
--  and try some other statusline plugin
local statusline = require 'mini.statusline'
-- Set `use_icons` to true if you have a Nerd Font
statusline.setup { use_icons = vim.g.have_nerd_font }

-- You can configure sections in the statusline by overriding their
-- default behavior. For example, here we set the section for
-- cursor location to LINE:COLUMN
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_location = function() return '%2l:%-2v' end

vim.pack.add { GH 'nvimdev/dashboard-nvim' }

require('dashboard').setup {
  theme = 'hyper',
  config = {
    week_header = { enable = true },
    shortcut = {
      {
        desc = ' Update',
        group = '@property',
        action = function()
          -- update packages
          vim.pack.update()

          -- Update Mason packages
          local registry = require 'mason-registry'

          local function echo(msg)
            vim.schedule(function() print(msg) end)
          end

          local function notify(msg, level)
            vim.schedule(function() vim.notify(msg, level or vim.log.levels.INFO) end)
          end

          registry.refresh(function()
            local outdated = {}
            for _, pkg in ipairs(registry.get_installed_packages()) do
              local installed_version = pkg:get_installed_version()
              local latest_version = pkg:get_latest_version()
              if installed_version ~= latest_version then table.insert(outdated, pkg) end
            end

            if #outdated == 0 then print 'nothing for mason to update' end
            local pending = #outdated
            local errors = {}

            for _, pkg in ipairs(outdated) do
              echo('updating ' .. pkg.name .. '...')
              pkg:install(nil, function(success, err)
                if success then
                  echo('updated ' .. pkg.name)
                else
                  local msg = ('%s failed %s'):format(pkg.name, tostring(err))
                  table.insert(errors, msg)
                end
                pending = pending - 1
                if pending == 0 and #errors > 0 then notify(table.concat(errors, '\n'), vim.log.levels.ERROR) end
              end)
            end
          end)
        end,
        key = 'u',
      },

      { icon = ' ', icon_hl = '@variable', desc = 'Files', group = 'Label', action = 'Telescope find_files', key = 'f' },
    },
    packages = { enable = true },
    project = {
      enable = true,
      limit = 8,
      icon = ' ',
      label = 'Recently Projects:',
      action = function(path) vim.cmd('Telescope find_files cwd=' .. path) end,
    },
    mru = {
      enable = true,
      limit = 10,
      icon = ' ',
      label = 'Most Recent Files:',
      cwd_only = false,
    },
    footer = {},
  },
}

vim.pack.add { GH 'OXY2DEV/markview.nvim' }
require('markview').setup {
  preview = {
    icon_provider = 'mini',
    hybrid_modes = { 'n', 'v', 'V' },
    linewise_hybrid_mode = true,
  },
}

-- ... and there is more!
--  Check out: https://github.com/nvim-mini/mini.nvim
