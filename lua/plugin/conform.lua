---@module 'lazy'
return { ---@type LazySpec
  'stevearc/conform.nvim',
  event = 'BufWritePre',
  version = false,
  init = function()
    vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
  end,
  config = function()
    local Conform = require('conform')

    ---@param bufnr integer
    ---@param ... string
    ---@return string
    local function first(bufnr, ...)
      for i = 1, select('#', ...) do
        local formatter = select(i, ...)
        if Conform.get_formatter_info(formatter, bufnr).available then
          return formatter
        end
      end
      return select(1, ...)
    end

    Conform.setup({
      default_format_opts = { lsp_format = 'fallback' },
      format_on_save = { timeout_ms = 500 },
      formatters = {
        shfmt = {
          args = { '-ci', '-kp', '-l', '-s', '-sr', '-ln', 'bash', '-i', '2', '-w', '$FILENAME' },
          command = 'shfmt',
          stdin = false,
        },
      },
      formatters_by_ft = {
        bash = { 'shfmt', stop_after_first = true },
        c = { 'clang-format', stop_after_first = true },
        cpp = { 'clang-format', stop_after_first = true },
        lua = { 'stylua', stop_after_first = true },
        markdown = function(bufnr)
          return { first(bufnr, 'markdown-toc', 'prettierd', 'prettier'), 'injected' }
        end,
        python = function(bufnr)
          local fmts = { 'isort' }
          if Conform.get_formatter_info('ruff_format', bufnr).available then
            table.insert(fmts, 1, 'ruff_format')
          end
          return fmts
        end,
        yaml = { 'yamlfmt' },
      },
    })

    vim.api.nvim_create_user_command('Format', function(args)
      local range = nil ---@type { start: { [1]: integer, [2]: integer }, ['end']: { [1]: integer, [2]: integer } }|nil|?
      if args.count ~= -1 then
        range = {
          start = { args.line1, 0 },
          ['end'] = { args.line2, vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]:len() },
        }
      end
      Conform.format({ async = true, lsp_format = 'fallback', range = range })
    end, { range = true })
    vim.api.nvim_create_user_command('FormatToggle', function(args)
      if args.bang then
        vim.g.disable_autoformat = not vim.g.disable_autoformat
      else
        vim.b.disable_autoformat = not vim.b.disable_autoformat
      end
    end, { desc = 'Toggle autoformat-on-save', bang = true })
  end,
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
