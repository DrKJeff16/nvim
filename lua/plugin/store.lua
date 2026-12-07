---@module 'lazy'
return { ---@type LazySpec
  'alex-popov-tech/store.nvim',
  cmd = 'Store',
  version = false,
  dependencies = {
    { 'OXY2DEV/markview.nvim', opts = {} },
    -- { '3rd/image.nvim', opts = { integrations = { markdown = { enabled = false } } } },
  },
  config = function()
    require('store').setup({ layout = 'tab' })
  end,
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
