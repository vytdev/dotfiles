local M = {}
local comp = require'core.ui.component'


local Align = '%='          -- equal padding
local Space = ' '           -- single space/skip


local Modified = function(state)
  return vim.bo[state.bufid].modified and '󰏫 ' or ''
end

local ReadOnly = function(state)
  return vim.bo[state.bufid].readonly and '󰌾 ' or ''
end

local ViMode = require 'core.ui.comp-vimode'.ViMode
local Diagnostics = require'core.ui.comp-diagnostics'.Diagnostics

local FileName = '%f '          -- filename
local Ruler = '%l,%c%V'         -- LN,COL-VCOL
local BufNr = '#%n'             -- #bufnum
local FileBaseName = '%t '      -- basename, excluding parent pathname
local FileType = '%y '          -- [type]



-- Default status line.
local DefaultLine = comp.Component:new{
  ViMode,
  FileName,
  Modified,
  ReadOnly,
  Space,
  Diagnostics,

  Align,

  Ruler,
  Space,
  BufNr,
}

-- Other stuff.
local OtherLine = comp.Component:new{
  ViMode,
  FileBaseName,
  FileType,

  Align,

  BufNr,
}

-- For terminal buffers.
local TerminalLine = comp.Component:new{
  ViMode,
  '[Terminal]',

  Align,

  BufNr,
}

-- StatusLine component.
local StatusLine = comp.Component:new{
  function(state)
    -- decide what to use in here.
    local buftype = vim.bo[state.bufid].buftype
    if buftype == 'terminal' then
      return TerminalLine end
    if buftype == 'nofile' or buftype == 'prompt' or
       buftype == 'quickfix' or buftype == 'help'
      then return OtherLine end
    return DefaultLine
  end
}


-- export other stuf

M.Align = Align
M.Space = Space

M.Modified = Modified
M.ReadOnly = ReadOnly
M.ViMode = ViMode
M.Diagnostics = Diagnostics
M.FileName = FileName
M.Ruler = Ruler
M.FileBaseName = FileBaseName
M.FileType = FileType

M.DefaultLine = DefaultLine
M.OtherLine = OtherLine
M.TerminalLine = TerminalLine

M.StatusLine = StatusLine

return M
