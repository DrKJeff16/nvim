---@module 'lazy'
return { ---@type LazySpec
  'YouSame2/inlinediff-nvim',
  cmd = 'InlineDiff',
  version = false,
  config = function()
    local IDiff = require('inlinediff')
    IDiff.setup({
      colors = {
        InlineDiffAddChange = '#395200',
        InlineDiffAddContext = '#182400',
        InlineDiffDeleteChange = '#520005',
        InlineDiffDeleteContext = '#240004',
      },
      debounce_time = 200,
      ignored_buftype = { 'terminal', 'nofile' },
      ignored_filetype = { 'TelescopePrompt', 'NvimTree', 'neo-tree' },
    })

    local desc = require('user_api').maps.desc
    require('user_api').config.keymaps.set({
      n = { ['<leader>Gd'] = { IDiff.toggle, desc('Toggle Inline Diff') } },
    })
  end,
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
