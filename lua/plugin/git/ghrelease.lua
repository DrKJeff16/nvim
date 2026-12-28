---@module 'lazy'
return { ---@type LazySpec
  'mesirendon/nvim-ghrelease',
  dev = true,
  event = 'VeryLazy',
  version = false,
  keys = {
    {
      '<leader>Gr',
      function()
        vim.cmd.GhRelease()
      end,
      desc = 'GitHub Release: Create',
    },
  },
  opts = { keymaps = false },
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
