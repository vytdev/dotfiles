local M = {}
local comp = require'core.ui.component'


-- Count how many diagnostics are found with severity sev.
-- @param bufid The buffer to fetch info from.
-- @param sev The severity number.
-- @return The number of diagnostics.
local function get_diag_count(bufid, sev)
  return #vim.diagnostic.get(bufid, {
    severity = sev
  })
end


-- Get the severity icom from vim.diagnostic config.
-- @param sev The severity number.
-- @return The icon.
local function get_severity_icon(sev)
  return vim.diagnostic.config().signs.text[sev] or ''
end


-- Make a diagnostic count pretty-printer.
-- @param sev The severity.
-- @return A function.
local function make_diag_count(sev)
  sev = vim.diagnostic.severity[sev]
  return function(state, dirty)
    if dirty then
      local count = get_diag_count(state.bufid, sev)
      if count < 1 then return '' end
      -- lsp setup's not immediate, it's better to re-fetch
      local icon = get_severity_icon(sev)
      state['diag_' .. sev] = string.format('%s%d ', icon, count)
    end
    return state['diag_' .. sev] or ''
  end
end


-- Diagnostics stuff.
local Diagnostics = comp.Component:new{
  redraw = {
    'DiagnosticChanged', 'BufEnter', 'ModeChanged',
    callback = function() vim.cmd'redrawstatus' end,
  },
  make_diag_count('ERROR'),
  make_diag_count('WARN'),
  make_diag_count('INFO'),
  make_diag_count('HINT'),
}


M.Diagnostics = Diagnostics
return M
