---@module 'lazy'
return { ---@type LazySpec
  'folke/zen-mode.nvim',
  cmd = 'ZenMode',
  version = false,
  cond = not require('user_api').check.in_console(),
  config = function()
    require('zen-mode').setup({
      plugins = {
        alacritty = { enabled = true },
        gitsigns = { enabled = false },
        kitty = { enabled = true, font = '+2' },
        options = { enabled = true, laststatus = 0, ruler = false, showcmd = false, showtabline = 0 },
        tmux = { enabled = false },
        todo = { enabled = true },
        twilight = { enabled = true },
        wezterm = { enabled = true, font = '+4' },
      },
      window = {
        backdrop = 1,
        height = 0.95,
        options = {
          cursorcolumn = false,
          cursorline = true,
          foldcolumn = '0',
          foldmethod = 'manual',
          list = false,
          number = false,
          signcolumn = 'no',
          wrap = true,
        },
        width = 0.9,
      },
    })

    local desc = require('user_api').maps.desc
    require('user_api').config.keymaps.set({
      n = {
        ['<leader>Z'] = { group = '+Zen Mode' },
        ['<leader>Zo'] = { require('zen-mode').open, desc('Open Zen Mode') },
        ['<leader>Zd'] = { require('zen-mode').close, desc('Close Zen Mode') },
        ['<leader>Zt'] = { require('zen-mode').toggle, desc('Toggle Zen Mode') },
      },
    })
  end,
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
