---@module 'lazy'
return { ---@type LazySpec
  'jo4086/snippet-picker.nvim',
  dev = true,
  version = false,
  dependencies = { 'L3MON4D3/LuaSnip' },
  config = function()
    require('snippet-picker').setup({
      keys = { copy = '<C-y>' },
      layout = { height = 0.7, width = 0.9 },
      title = 'Snippets',
    })

    local desc = require('user_api').maps.desc
    require('user_api').config.keymaps.set({
      n = {
        ['<leader>s'] = { group = '+Snippets' },
        ['<leader>s<leader>'] = { require('snippet-picker').open, desc('Open Picker') },
      },
    })
  end,
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
