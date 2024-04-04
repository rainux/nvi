local function load_opts(plugin_name)
  return require('configs.' .. plugin_name)
end

return {
  -- Lightweight yet powerful formatter plugin for Neovim
  { 'stevearc/conform.nvim', event = 'BufWritePre', opts = load_opts('conform') },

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
