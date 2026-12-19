local cmp = require'cmp'

-- completion kind icons
-- thx: https://github.com/onsails/lspkind.nvim
local lsp_kind = {
  Text = '󰉿',
  Method = '󰆧',
  Function = '󰊕',
  Constructor = '',
  Field = '󰜢',
  Variable = '󰀫',
  Class = '󰠱',
  Interface = '',
  Module = '',
  Property = '󰜢',
  Unit = '󰑭',
  Value = '󰎠',
  Enum = '',
  Keyword = '󰌋',
  Snippet = '',
  Color = '󰏘',
  File = '󰈙',
  Reference = '󰈇',
  Folder = '󰉋',
  EnumMember = '',
  Constant = '󰏿',
  Struct = '󰙅',
  Event = '',
  Operator = '󰆕',
  TypeParameter = '',
}


-- setup auto completion
cmp.setup{

  completion = {
    completeopt = 'menu,menuone',
  },

  mapping = cmp.mapping.preset.insert({
    ['<c-b>'] = cmp.mapping.scroll_docs(-4),
    ['<c-f>'] = cmp.mapping.scroll_docs(4),
    ['<c-space>'] = cmp.mapping.complete(),
    ['<c-e>'] = cmp.mapping.abort(),
    ['<cr>'] = cmp.mapping.confirm({ select = false }),
  }),

  sources = cmp.config.sources({
    { name = 'nvim_lsp_signature_help', }, -- function sigs
    { name = 'nvim_lsp', },     -- from lsp
    { name = 'path', },         -- path completion
    { name = 'buffer', },       -- words from buffer
  }),

  -- custom icons
  formatting = {
    fields = { 'kind', 'abbr', 'menu' },
    format = function(_, vim_item)
      vim_item.kind = string.format('%s ',
          lsp_kind[vim_item.kind] or ' ',
          vim_item.kind)
      return vim_item
    end,
  }
}
