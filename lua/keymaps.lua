-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic Config & Keymaps
--  See `:help vim.diagnostic.Opts`
vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },

  -- Can switch between these as you prefer
  virtual_text = true, -- Text shows up at the end of the line
  virtual_lines = false, -- Text shows up underneath the line, with virtual lines

  -- Auto open the float, so you can easily read the errors when jumping with `[d` and `]d`
  jump = {
    on_jump = function(_, bufnr)
      vim.diagnostic.open_float {
        bufnr = bufnr,
        scope = 'cursor',
        focus = false,
      }
    end,
  },
}

vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Git keybinds
-- git add
vim.keymap.set('n', '<leader>ga', function()
  vim.ui.input({
    prompt = 'git add: ',
    default = vim.fn.expand '%',
    completion = 'file',
  }, function(input)
    if not input or input == '' then return end

    local result = vim.system({ 'git', 'add', input }, { text = true, cwd = vim.fn.getcwd() }):wait()
    if result.code == 0 then
      vim.notify('Staged: ' .. input)
    else
      local output = (result.stderr or '') .. (result.stdout or '')
      vim.notify('git add failed:\n' .. output, vim.log.levels.ERROR)
    end
  end)
end, { desc = '[g]it [a]dd file' })

-- git commit
vim.keymap.set('n', '<leader>gc', function()
  vim.ui.input({
    prompt = 'Commit message?: ',
  }, function(input)
    if input == nil then return end
    if input == '' then input = 'I was lazy' end

    local result = vim.system({ 'git', 'commit', '-m', input }, { text = true }):wait()
    if result.code == 0 then
      vim.notify('Committed with message ' .. input)
    else
      local output = (result.stderr or '') .. (result.stdout or '')
      vim.notify('git commit failed:\n' .. output, vim.log.levels.ERROR)
    end
  end)
end, { desc = '[g]it [c]ommit' })

-- git commit --amend
vim.keymap.set('n', '<leader>gm', function()
  local getLastLog = vim.system({ 'git', 'log', '-1', '--pretty=%B' }, { text = true }):wait()
  if getLastLog == nil then return end
  if getLastLog.code == 0 then
    vim.ui.input({
      prompt = 'Amend message?: ',
      default = getLastLog.stdout,
    }, function(input)
      if input == nil then return end

      local result = vim.system({ 'git', 'commit', '--amend', '-m', input }, { text = true }):wait()
      if result.code == 0 then
        vim.notify('Amended with message: ' .. input)
      else
        local output = (result.stderr or '') .. (result.stdout or '')
        vim.notify('git amend failted:\n' .. output, vim.loglevels.ERROR)
      end
    end)
  end
end, { desc = '[g]it commit --a[m]end' })

--git pull
vim.keymap.set('n', '<leader>gp', function()
  vim.ui.input({
    prompt = 'git pull: ',
    default = 'main',
  }, function(input)
    if not input or input == '' then return end

    local result = vim.system({ 'git', 'pull', 'origin', input }, { text = true }):wait()
    if result.code == 0 then
      vim.notify 'Successfully pulled'
    else
      local output = (result.stderr or '') .. (result.stdout or '')
      vim.notify('git pull failed:\n' .. output, vim.log.levels.ERROR)
    end
  end)
end, { desc = '[g]it [p]ull' })

-- git push
vim.keymap.set('n', '<leader>gP', function()
  vim.ui.input({
    prompt = 'git push: ',
    default = vim.b.gitsigns_head,
  }, function(input)
    if not input or input == '' then return end

    local result = vim.system({ 'git', 'push', 'origin', input }, { text = true }):wait()
    if result.code == 0 then
      vim.notify 'Successfully pushed'
    else
      local output = (result.stderr or '') .. (result.stdout or '')
      vim.notify('git push failed:\n' .. output, vim.log.levels.ERROR)
    end
  end)
end, { desc = '[g]it [P]ush' })

-- git push --force-with-lease
vim.keymap.set('n', '<leader>gPl', function()
  vim.ui.input({
    prompt = 'git push force with lease: ',
    default = vim.b.gitsigns_head,
  }, function(input)
    if not input or input == '' then return end

    local result = vim.system({ 'git', 'push', '--force-with-lease', 'origin', input }, { text = true }):wait()
    if result.code == 0 then
      vim.notify 'Successfully pushed'
    else
      local output = (result.stderr or '') .. (result.stdout or '')
      vim.notify('git push failed:\n' .. output, vim.log.levels.ERROR)
    end
  end)
end, { desc = '[g]it [P]ush --force-with-[l]ease' })

-- Markview
-- Markview split toggle
vim.keymap.set('n', 'ms', function() vim.cmd 'Markview splitToggle' end)

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
-- vim.keymap.set("n", "<C-S-h>", "<C-w>H", { desc = "Move window to the left" })
-- vim.keymap.set("n", "<C-S-l>", "<C-w>L", { desc = "Move window to the right" })
-- vim.keymap.set("n", "<C-S-j>", "<C-w>J", { desc = "Move window to the lower" })
-- vim.keymap.set("n", "<C-S-k>", "<C-w>K", { desc = "Move window to the upper" })

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.hl_up()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function() vim.hl.hl_op() end,
})
