local M = {}
local comp = require'core.ui.component'


-- Returns a Vi mode's name.
-- @param mode
-- @return Char name.
local function get_mode_char(mode)
  local map = {
    ['n']   = 'N', 
    ['i']   = 'I', 
    ['v']   = 'V',
    ['V']   = 'VL',
    ['\22'] = 'VB',
    ['c']   = 'C', 
    ['R']   = 'R',
    ['t']   = 'T',
  }
  return map[mode:sub(1,1)] or 'U'
end


-- ViMode component.
local last_vimode
local ViMode = comp.Component:new{
  redraw = { 'ModeChanged','BufEnter' },
  function(state, dirty)
    -- hide the mode from inactive windows
    if not state.active_win then
      return '' end
    if dirty then
      last_vimode = get_mode_char(vim.fn.mode(1)) .. '> '
    end
    return last_vimode
  end
}


M.ViMode = ViMode
return M
