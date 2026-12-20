---@module 'lazy'
return { ---@type LazySpec
  'sontungexpt/witch-colors',
  event = 'BufReadPre',
  version = false,
  config = function()
    require('witch-colors').setup()
  end,
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
