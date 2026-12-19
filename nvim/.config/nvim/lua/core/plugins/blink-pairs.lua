return {
  'saghen/blink.pairs',
  version = '*',
  event = 'InsertEnter',

  dependencies = 'saghen/blink.lib',

  build = function()
    require('blink.pairs').download():pwait(60000)
  end,

  opts = {
    highlights = { enabled = false },
  },
}
