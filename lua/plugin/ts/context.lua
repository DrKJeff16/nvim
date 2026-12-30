---@module 'lazy'
return { ---@type LazySpec
  'nvim-treesitter/nvim-treesitter-context',
  event = 'BufReadPre',
  version = false,
  dependencies = { 'nvim-treesitter/nvim-treesitter' },
  cond = not require('user_api').check.in_console() and require('user_api').check.executable('tree-sitter'),
  config = function()
    local Context = require('treesitter-context')
    Context.setup({
      enable = true,
      line_numbers = true,
      max_lines = 0,
      min_window_height = 0,
      mode = 'cursor',
      multiline_threshold = 20,
      multiwindow = true,
      trim_scope = 'outer',
      zindex = 20,
    })

    require('user_api').highlight.hl_from_dict({
      TreesitterContext = { link = 'NormalFloat' },
      TreesitterContextBottom = { underline = true, sp = 'Grey' },
      TreesitterContextLineNumber = { link = 'LineNr' },
      TreesitterContextLineNumberBottom = { underline = true, sp = 'Grey' },
      TreesitterContextSeparator = { link = 'FloatBorder' },
    })

    local desc = require('user_api').maps.desc
    require('user_api').config.keymaps.set({
      n = {
        ['<leader>C'] = { group = '+Context' },
        ['<leader>Cn'] = {
          function()
            Context.go_to_context(vim.v.count1)
          end,
          desc('Go To Current Context'),
        },
        ['<leader>Ct'] = {
          function()
            Context.toggle()
            vim.notify(('%s TS Context'):format(Context.enabled() and 'Enabled' or 'Disabled'), vim.log.levels.INFO)
          end,
          desc('Toggle Context'),
        },
      },
    })
  end,
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
