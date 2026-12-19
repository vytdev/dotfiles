return {

  {
    'catppuccin/nvim',
    name = 'catppuccin',
    priority = 1000,
    opts = { no_italic = true },
  },

  -- default lsp configs
  {
    'neovim/nvim-lspconfig',
    event = 'BufReadPost',
    config = function() require'core.lang' end,
  },

  -- treesitter
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'master',
    lazy = false,
    build = ':TSUpdate',
  },
}
