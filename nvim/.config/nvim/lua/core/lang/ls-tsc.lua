-- JavaScript, Typescript
--
-- install:
--
--   npm install -g typescript-language-server


vim.lsp.config('tsc', {
  cmd = {
    'tsc', '--lsp', '--stdio'
  },
  filetypes = {
    'typescript', 'typescriptreact',
    'javascript', 'javascriptreact'
  },
  root_markers = {
    'package.json',
    'tsconfig.json',
    '.git'
  },
})


vim.lsp.enable'tsc'
