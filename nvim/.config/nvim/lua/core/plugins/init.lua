return {

  'nvim-tree/nvim-web-devicons',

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

  -- autocomplete
  {
    'hrsh7th/nvim-cmp',
    event = 'InsertEnter',
    config = function() require'core.lang.autocomp' end,
    dependencies = {
      'hrsh7th/cmp-nvim-lsp-signature-help',
      'hrsh7th/cmp-nvim-lsp',
      'hrsh7th/cmp-path',
      'hrsh7th/cmp-buffer',
    }
  },

  -- autopairs [](){}
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    opts = {
      disable_filetype = { 'vim' },
    }
  }
}
