local function load_opts(plugin_name)
  return require('configs.' .. plugin_name)
end

local function load_config(plugin_name)
  return function()
    require('configs.' .. plugin_name)
  end
end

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
    config = function()
      require('configs.lspconfig')
    end,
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
