return {
  'catppuccin/nvim',
  name = 'catppuccin',
  priority = 1000,

  opts = {
    no_italic = true,

    -- style the statusline
    custom_highlights = function(c)
      return {
        StatusLine   = { bg = c.base, fg = c.subtext0 },
        StatusLineNC = { bg = c.base, fg = c.subtext0 },
      }
    end,
  }
}
