local opt = vim.opt


vim.cmd.colorscheme'catppuccin-nvim'

opt.mouse = 'a'
opt.clipboard = 'unnamedplus'
opt.termguicolors = true
opt.shell = os.getenv('SHELL') or '/usr/bin/bash'
-- opt.shortmess:append('sI')  -- disable startup screen

opt.updatetime = 250
opt.timeoutlen = 500
opt.splitkeep = 'screen'
opt.fillchars = { eob = ' ' }

opt.ignorecase = true
opt.smartcase = true

opt.swapfile = true
opt.undofile = true

opt.expandtab = true
opt.smartindent = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2


-- active-buffer-dependent
vim.api.nvim_create_autocmd('BufWinEnter', {
  callback = function()
    local wo = vim.wo
    local is_file = vim.bo.buftype == ''

    -- gutter stuff
    wo.number = is_file
    wo.relativenumber = is_file
    wo.numberwidth = 5
    wo.signcolumn = 'yes'

    -- cursorline
    wo.cursorline = is_file
    wo.cursorlineopt = 'number'
  end
})


-- filetype-dependent
vim.api.nvim_create_autocmd('FileType', {
  callback = function()
    local wo = vim.wo
    local bo = vim.bo
    local is_file = bo.buftype == ''

    local ok = pcall(vim.treesitter.start)
    if not ok then return end

    -- folding
    wo.foldenable = is_file
    wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    wo.foldmethod = 'expr'
    wo.foldlevel = 99

    -- tree-sitter-based indentation
    -- bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})
