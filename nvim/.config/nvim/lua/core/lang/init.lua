
vim.diagnostic.config{
  virtual_text = {
    prefix = '●',
    spacing = 2,
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '󰅙 ',
      [vim.diagnostic.severity.WARN]  = '󰀦 ',
      [vim.diagnostic.severity.INFO]  = '󰋼 ',
      [vim.diagnostic.severity.HINT]  = '󰌵 ',
    },
  },
  underline = true,
  update_in_insert = false,
  severity_sort = true,
}

-- per-lsp config
require'core.lang.ls-clangd'
require'core.lang.ls-tsc'
require'core.lang.ls-jsonls'
require'core.lang.ls-rust_analyzer'
