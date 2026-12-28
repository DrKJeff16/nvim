---@module 'lazy'
return { ---@type LazySpec
  'comatory/gh-co.nvim',
  event = 'VeryLazy',
  version = false,
  config = function()
    require('user_api').config.keymaps.set({
      n = { ['<leader>Gg'] = { vim.cmd.GhCoWho, require('user_api').maps.desc('Print GitHub Codeowners') } },
    })
  end,
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
