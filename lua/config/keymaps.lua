require('nvchad.mappings')

local nomap = vim.keymap.del

-- Disable default mappings for Nvimtree
nomap('n', '<C-n>')
nomap('n', '<leader>e')

local map = vim.keymap.set

map('n', ',nt', '<cmd>NvimTreeToggle<CR>', { desc = 'Toggle Nvimtree' })
map('n', ',nf', '<cmd>NvimTreeFocus<CR>', { desc = 'Focus Nvimtree' })

-- Windows convention compatibility  ------------------------------------------------------------------------------ {{{1
--
-- Cut with CTRL-X and SHIFT-Del in visual mode
map('v', '<C-X>', '"+x')
map('v', '<S-Del>', '"+x')

-- Copy with CTRL-C and CTRL-Insert in visual mode
map('v', '<C-C>', '"+y')
map('v', '<C-Insert>', '"+y')

-- Paste with CTRL-V and SHIFT-Insert in normal and insert modes
map('n', '<C-V>', '"+gP')
map('n', '<S-Insert>', '"+gP')
map('i', '<C-V>', '<C-R>+')
map('i', '<S-Insert>', '<C-R>+')

-- Paste with CTRL-V and SHIFT-Insert in command mode
map('c', '<C-V>', '<C-R>+')
map('c', '<S-Insert>', '<C-R>+')
--  --------------------------------------------------------------------------------------------------------------- }}}1

-- Diff mode key mappings  ---------------------------------------------------------------------------------------- {{{1
--
-- <C-J/K>   Move cursor between diff chunks or windows
map('n', '<C-J>', function()
  local keys = vim.wo.diff and ']c' or '<C-W>j'
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(keys, true, false, true), 'n', false)
end, { silent = true })

map('n', '<C-K>', function()
  local keys = vim.wo.diff and '[c' or '<C-W>k'
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(keys, true, false, true), 'n', false)
end, { silent = true })
--  --------------------------------------------------------------------------------------------------------------- }}}1
