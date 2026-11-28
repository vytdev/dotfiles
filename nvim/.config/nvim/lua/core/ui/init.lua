local StatusLine = require'core.ui.comp-statusline'.StatusLine

local win_state = {}     -- persistent state per-window


-- helper function for rendering
function _G.__render_statusline()
  local winid = vim.g.statusline_winid
  if not win_state[winid] then
    win_state[winid] = {}
    win_state[winid].winid = vim.g.statusline_winid
  end

  win_state[winid].bufid = vim.api.nvim_win_get_buf(winid)
  win_state[winid].active_win = winid == vim.api.nvim_get_current_win()

  local hl = '%#Comment#'   -- make it look muted
  return hl .. StatusLine:render(win_state[winid])
end


vim.o.statusline = '%!v:lua.__render_statusline()'
--vim.o.laststatus = 2   -- per-window statusline
vim.o.laststatus = 3   -- global statusline
