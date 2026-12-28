---@module 'lazy'

---@param arg string
---@return function cmd
local function wincmd(arg)
  require('user_api').check.validate({ arg = { arg, { 'string' } } })
  return function()
    vim.cmd.wincmd(arg)
  end
end

---@param ev vim.api.keyset.create_autocmd.callback_args
local function set_terminal_keys(ev)
  if ev then
    local desc = require('user_api').maps.desc
    require('user_api').config.keymaps.set({
      t = {
        ['<C-e>'] = { '<C-\\><C-n>', desc('Escape Terminal', { buf = ev.buf }) },
        ['<C-h>'] = { wincmd('h'), desc('Goto Left Window', { buf = ev.buf }) },
        ['<C-j>'] = { wincmd('j'), desc('Goto Down Window', { buf = ev.buf }) },
        ['<C-k>'] = { wincmd('k'), desc('Goto Up Window', { buf = ev.buf }) },
        ['<C-l>'] = { wincmd('l'), desc('Goto Right Window', { buf = ev.buf }) },
        ['<C-w>'] = { '<C-\\><C-n><C-w>w', desc('Switch Window', { buf = ev.buf }) },
        ['<Esc>'] = { '<C-\\><C-n>', desc('Escape Terminal', { buf = ev.buf }) },
      },
    }, { bufnr = ev.buf })
  end
end

return { ---@type LazySpec
  'DrKJeff16/toggleterm.nvim',
  dev = true,
  version = false,
  cond = not require('user_api').check.in_console(),
  init = function()
    vim.o.hidden = true
  end,
  config = function()
    require('toggleterm').setup({
      auto_scroll = true,
      autochdir = true,
      clear_env = false,
      close_on_exit = true,
      direction = 'float',
      float_opts = { border = 'curved', title_pos = 'center', winblend = 3, zindex = 100 },
      hide_numbers = true,
      highlights = {
        FloatBorder = { guibg = '#21443d', guifg = '#c5c7a1' },
        Normal = { guibg = '#291d3f' },
        NormalFloat = { link = 'Normal' },
      },
      insert_mappings = true,
      open_mapping = '<A-t>',
      opts = { border = 'rounded', title_pos = 'center', width = math.floor(vim.o.columns * 0.85) },
      persist_mode = true,
      persist_size = true,
      responsiveness = { horizontal_breakpoint = 135 },
      shade_filetypes = {},
      shade_terminals = true,
      shading_factor = -30,
      shading_ratio = -3,
      shell = vim.o.shell,
      size = function(term) ---@param term Terminal
        return math.floor(vim.o.columns * (term.direction == 'vertical' and 0.65 or 0.85))
      end,
      start_in_insert = true,
      terminal_mappings = true,
      title_pos = 'center',
      winbar = {
        enabled = true,
        name_formatter = function(term) ---@param term Terminal
          return term.name
        end,
      },
    })

    local desc = require('user_api').maps.desc
    local group = vim.api.nvim_create_augroup('ToggleTerm.Hooks', { clear = true })
    require('user_api').util.autocmd.au_from_dict({
      TermEnter = {
        group = group,
        pattern = 'term://*toggleterm#*',
        callback = function(ev)
          set_terminal_keys(ev)
          require('user_api').config.keymaps.set({
            t = { ['<A-t>'] = { [[<CMD>exe v:count1 . "ToggleTerm"<CR>]], desc('Toggleterm') } },
          })
        end,
      },
      TermOpen = { group = group, callback = set_terminal_keys },
    })

    require('user_api').config.keymaps.set({
      i = { ['<A-t>'] = { [[<Esc><CMD>exe v:count1 . "ToggleTerm"<CR>]], desc('Toggleterm') } },
      n = { ['<A-t>'] = { [[<CMD>exe v:count1 . "ToggleTerm"<CR>]], desc('Toggleterm') } },
    })
  end,
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
