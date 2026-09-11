local function load_opts(plugin_name) return require('config.' .. plugin_name) end

local function load_config(plugin_name)
  return function() require('config.' .. plugin_name) end
end

-- nvchad.mappings binds these to Telescope unconditionally, so disabling the
-- plugin below is not enough: the bindings survive and fail on use. They are
-- installed by `require('config.keymaps')`, which the root init.lua defers with
-- vim.schedule, so the removal waits for lazy's VeryLazy event.
vim.api.nvim_create_autocmd('User', {
  pattern = 'VeryLazy',
  once = true,
  callback = function()
    local telescope_keys = {
      '<leader>ff',
      '<leader>fa',
      '<leader>fw',
      '<leader>fb',
      '<leader>fh',
      '<leader>fo',
      '<leader>fz',
      '<leader>cm',
      '<leader>gt',
      '<leader>pt',
      '<leader>ma',
    }
    for _, key in ipairs(telescope_keys) do
      pcall(vim.keymap.del, 'n', key)
    end
  end,
})

return {
  -- Lightweight yet powerful formatter plugin for Neovim
  { 'stevearc/conform.nvim', event = 'BufWritePre', opts = load_opts('conform') },

  -- A snazzy bufferline for Neovim
  { 'akinsho/bufferline.nvim', lazy = false, opts = { options = { mode = 'tabs' } } },

  -- The fancy start screen for Vim.
  { 'mhinz/vim-startify', lazy = false, config = load_config('startify') },

  -- These are some examples, uncomment them if you want to see them work!
  {
    'neovim/nvim-lspconfig',
    config = function() require('config.lspconfig') end,
  },

  -- Picker and assorted utilities. The picker needs no external binary to list
  -- files; grep is much faster with `rg` available but falls back without it.
  {
    'folke/snacks.nvim',
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
      picker = { enabled = true },
    },
  },

  -- Replaced by snacks.picker above; its NvChad key bindings are removed at the
  -- top of this file.
  {
    'nvim-telescope/telescope.nvim',
    enabled = false,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- {
  -- 	"nvim-treesitter/nvim-treesitter",
  -- 	opts = {
  -- 		ensure_installed = {
  -- 			"vim", "lua", "vimdoc",
  --      "html", "css"
  -- 		},
  -- 	},
  -- },
}
