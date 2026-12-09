---@module 'lazy'
return { ---@type LazySpec
  'DrKJeff16/project.nvim',
  dev = true,
  version = false,
  event = 'VeryLazy',
  config = function()
    local Project = require('project')
    Project.setup({
      custom_projects = {
        { path = Project.util.strip_slash('~/Documents'), name = 'Documents' },
        { path = Project.util.strip_slash('~/.bin'), name = 'Custom Scripts' },
        { path = Project.util.strip_slash('~/.env.d') },
        { path = Project.util.strip_slash('~/Projects/nvim/project.nvim'), name = 'project.nvim' },
        { path = Project.util.strip_slash('~/Projects/nvim/triforce.nvim'), name = 'triforce.nvim' },
        { path = Project.util.strip_slash('~/.config/bat'), name = 'bat Config' },
        { path = Project.util.strip_slash('~/.config/fastfetch'), name = 'fastfetch Config' },
        { path = Project.util.strip_slash('~/.config/ghostty'), name = 'ghostty Config' },
      },
      default_naming = 'dir',
      different_owners = { allow = true, notify = false },
      enable_autochdir = false,
      exclude_dirs = {
        '/tmp/*',
        '/usr/*',
        '~/',
        '~/.build/*',
        '~/.cache/*',
        '~/.cargo/*',
        '~/.conda/*',
        '~/.gnupg/*',
        '~/.local/*',
        '~/.luarocks/*',
        '~/.rustup/*',
        '~/.ssh/*',
        '~/.steam/*',
        '~/.tmux/*',
        '~/.wine64/*',
        '~/Desktop/*',
        '~/Documents/',
        '~/Public/*',
        '~/Templates/*',
      },
      fzf_lua = { enabled = true, show = 'names', sort = 'newest' },
      history = { size = 70 },
      log = { enabled = true, logpath = vim.fn.stdpath('state'), max_size = 0.5 },
      lsp = { enabled = true, use_pattern_matching = true },
      manual_mode = false,
      picker = { enabled = true, show = 'names', sort = 'newest' },
      remove_missing_dirs = true,
      scope_chdir = 'tab',
      show_by_name = true,
      show_hidden = false,
      silent_chdir = true,
      snacks = { enabled = true, opts = { layout = 'vscode', show = 'names', sort = 'newest' }, show = 'names' },
      spinner = { enabled = true },
      telescope = { prefer_file_browser = true, sort = 'newest', tilde = true },
    })

    local desc = require('user_api').maps.desc
    local keyset = require('user_api').config.keymaps.set
    keyset({
      n = {
        ['<leader>p'] = { group = '+Project' },
        ['<leader>pC'] = { ':Project config<CR>', desc('Toggle Config Window') },
        ['<leader>pH'] = { ':Project health<CR>', desc('Run `:checkhealth project`') },
        ['<leader>pR'] = { ':Project history rename<CR>', desc('Rename a Project') },
        ['<leader>pa'] = { ':Project add<CR>', desc('Add New Project') },
        ['<leader>pd'] = { ':Project delete<CR>', desc('Delete Existing Project') },
        ['<leader>ph'] = { ':Project history<CR>', desc('Toggle History Window') },
        ['<leader>pl'] = { ':Project log<CR>', desc('Toggle Log Window') },
        ['<leader>pp'] = { ':Project<CR>', desc('Open Project UI') },
        ['<leader>pr'] = { ':Project recents<CR>', desc('Recent Projects') },
        ['<leader>ps'] = { ':Project session<CR>', desc('Session') },
      },
    })

    if vim.g.project_fzf_lua_loaded == 1 then
      keyset({ n = { ['<leader>pf'] = { ':Project fzf-lua<CR>', desc('Fzf-Lua Picker') } } })
    end
    if vim.g.project_snacks_loaded == 1 then
      keyset({ n = { ['<leader>pS'] = { ':Project snacks<CR>', desc('Snacks Picker') } } })
    end
    if vim.g.project_picker_loaded == 1 then
      keyset({ n = { ['<leader>pP'] = { ':Project picker<CR>', desc('picker.nvim Picker') } } })
    end

    vim.schedule(function()
      if require('user_api').check.module('telescope.init') then
        require('telescope').load_extension('projects')
        if vim.g.project_telescope_loaded == 1 then
          keyset({ n = { ['<leader>pT'] = { ':Project telescope<CR>', desc('Telescope Picker') } } })
        end
      end
    end)
  end,
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
