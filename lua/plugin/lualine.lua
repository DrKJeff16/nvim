---@module 'lazy'
---@module 'project'
---@module 'triforce'
---@module 'lualine.components.project'

---@alias SectionComponentStr
---|'branch'
---|'buffers'
---|'datetime'
---|'diagnostics'
---|'diff'
---|'encoding'
---|'fileformat'
---|'filename'
---|'filesize'
---|'filetype'
---|'hostname'
---|'location'
---|'mode'
---|'progress'
---|'searchcount'
---|'selectioncount'
---|'tabs'
---|'windows'
---|string

---@class SectionSeparator
---@field left string
---@field right string

---@class Lualine.Components.Spec
---@field [1] string|fun(): component: string
---@field color? vim.api.keyset.highlight|string
---@field cond? function
---@field draw_empty? boolean
---@field fmt? fun(str: string, context?: any)
---@field icon? string
---@field icons_enabled? boolean
---@field on_click? fun(clicks?: integer, button: string, mods: any)
---@field padding? integer
---@field separator? string|SectionSeparator
---@field type? any

---@class ComponentsColor
---@field active
---|'lualine_a_normal'
---|'lualine_b_normal'
---|'lualine_c_normal'
---|'lualine_x_normal'
---|'lualine_y_normal'
---|'lualine_z_normal'
---@field inactive
---|'lualine_a_inactive'
---|'lualine_b_inactive'
---|'lualine_c_inactive'
---|'lualine_x_inactive'
---|'lualine_y_inactive'
---|'lualine_z_inactive'

---@class BuffersSymbols
---@field alternate_file string
---@field directory string
---@field modified string

---@class Lualine.Components.Buffers: Lualine.Components.Spec
---@field [1] 'buffers'
---@field buffers_color? ComponentsColor
---@field filetype_names? table<string, string>
---@field hide_filename_extension? boolean
---@field max_length? number
---@field mode? 0|1|2|3|4
---@field show_filename_only? boolean
---@field show_modified_status? boolean
---@field symbols? BuffersSymbols
---@field use_mode_colors? boolean

---@class Lualine.Components.DateTime: Lualine.Components.Spec
---@field [1] 'datetime'
---@field style? 'default'|'us'|'uk'|'iso'|string

---@class DiagnosticsInteger
---@field error? string|integer
---@field hint? string|integer
---@field info? string|integer
---@field warn? string|integer

---@class DiagnosticsColor: DiagnosticsInteger
---@field error? string|integer
---@field hint? string|integer
---@field info? string|integer
---@field warn? string|integer

---@class DiagnosticsSections
---@field [1]? 'error'
---@field [2]? 'warn'
---@field [3]? 'info'
---@field [4]? 'hint'

---@class Lualine.Components.Diagnostics: Lualine.Components.Spec
---@field [1] 'diagnostics'
---@field always_visible? boolean
---@field colored? boolean
---@field diagnostics_color? DiagnosticsColor
---@field sections? ('error'|'warn'|'info'|'hint')[]|DiagnosticsSections
---@field sources? ('nvim_lsp'|'nvim_diagnostic'|'nvim_workspace_diagnostic'|'coc'|'ale'|'vim_lsp')[]|fun(...): DiagnosticsInteger
---@field symbols? DiagnosticsColor
---@field update_in_insert? boolean

---@class DiffColor
---@field added string
---@field modified string
---@field removed string

---@class DiffSource: DiffColor
---@field added integer
---@field modified integer
---@field removed integer

---@class Lualine.Components.Diff: Lualine.Components.Spec
---@field [1] 'diff'
---@field colored? boolean
---@field diff_color? DiffColor
---@field source? integer|fun(...): (nil|DiffSource)
---@field symbols? DiffColor

---@class FileFormatSymbols
---@field dos string
---@field mac string
---@field unix string

---@class Lualine.Components.Fileformat: Lualine.Components.Spec
---@field [1] 'fileformat'
---@field symbols? FileFormatSymbols

---@class FileNameSymbols
---@field modified string
---@field newfile string
---@field readonly string
---@field unnamed string

---@class Lualine.Components.Filename: Lualine.Components.Spec
---@field [1] 'filename'
---@field file_status? boolean
---@field newfile_status? boolean
---@field path? 0|1|2|3|4
---@field shorting_target? integer
---@field symbols? FileNameSymbols

---@class FileTypeIcon
---@field [1]? string
---@field align string

---@class Lualine.Components.Filetype: Lualine.Components.Spec
---@field [1] 'filetype'
---@field colored? boolean
---@field icon? FileTypeIcon
---@field icon_only? boolean

---@class Lualine.Components.Searchcount: Lualine.Components.Spec
---@field [1] 'searchcount'
---@field maxcount? integer
---@field timeout? integer

---@class TabsSymbols
---@field modified string

---@class Lualine.Components.Tabs: Lualine.Components.Spec
---@field [1] 'tabs'
---@field fmt? fun(name: string, context: table?): string
---@field max_length? number
---@field mode? 0|1|2
---@field path? 0|1|2|3
---@field show_modified_status? boolean
---@field symbols? TabsSymbols
---@field tab_max_length? integer
---@field tabs_color? ComponentsColor
---@field use_mode_colors? boolean

---@class Lualine.Components.Windows: Lualine.Components.Spec
---@field diabled_buftypes? string[]
---@field filetype_names? table<string, string>
---@field max_length? number
---@field mode? 0|1|2
---@field show_filename_only? boolean
---@field show_modified_status? boolean
---@field use_mode_colors? boolean
---@field windows_color? ComponentsColor

---@class Lualine.Components.Filesize: Lualine.Components.Spec
---@field [1] 'filesize'

---@class Lualine.Components.Branch: Lualine.Components.Spec
---@field [1] 'branch'

---@class Lualine.Components.Encoding: Lualine.Components.Spec
---@field [1] 'encoding'

---@class Lualine.Components.Hostname: Lualine.Components.Spec
---@field [1] 'hostname'

---@class Lualine.Components.Mode
---@field [1] 'mode'
---@field fmt? fun(str: string): string

---@class Lualine.Components.Progress: Lualine.Components.Spec
---@field [1] 'progress'

---@class Lualine.Components.Location: Lualine.Components.Spec
---@field [1] 'location'

---@class Lualine.Components.Selectioncount: Lualine.Components.Spec
---@field [1] 'selectioncount'

---@alias Lualine.Components
---|Lualine.Components.Branch
---|Lualine.Components.Buffers
---|Lualine.Components.DateTime
---|Lualine.Components.Diagnostics
---|Lualine.Components.Diff
---|Lualine.Components.Encoding
---|Lualine.Components.Fileformat
---|Lualine.Components.Filename
---|Lualine.Components.Filesize
---|Lualine.Components.Filetype
---|Lualine.Components.Hostname
---|Lualine.Components.Location
---|Lualine.Components.Mode
---|Lualine.Components.Progress
---|Lualine.Components.Searchcount
---|Lualine.Components.Selectioncount
---|Lualine.Components.Spec
---|Lualine.Components.Tabs
---|Lualine.Components.Windows

---@class Lualine.ComponentsDict
---@field branch Lualine.Components.Branch
---@field buffers Lualine.Components.Buffers
---@field datetime Lualine.Components.DateTime
---@field diagnostics Lualine.Components.Diagnostics
---@field diff Lualine.Components.Diff
---@field encoding Lualine.Components.Encoding
---@field fileformat Lualine.Components.Fileformat
---@field filename Lualine.Components.Filename
---@field filesize Lualine.Components.Filesize
---@field filetype Lualine.Components.Filetype
---@field hostname Lualine.Components.Hostname
---@field location Lualine.Components.Location
---@field mode Lualine.Components.Mode
---@field progress Lualine.Components.Progress
---@field project? Project.LualineOpts
---@field searchcount Lualine.Components.Searchcount
---@field selectioncount Lualine.Components.Selectioncount
---@field tabs Lualine.Components.Tabs
---@field triforce? Triforce.LualineConfig
---@field windows Lualine.Components.Windows

---@alias LualineSection (Lualine.Components|SectionComponentStr|function)[]

---@class Lualine.Sections
---@field lualine_a LualineSection
---@field lualine_b LualineSection
---@field lualine_c LualineSection
---@field lualine_x LualineSection
---@field lualine_y LualineSection
---@field lualine_z LualineSection

local exists = require('user_api').check.module

---@param theme ''|'auto'|string
---@param force_auto boolean
---@return string theme
---@overload fun(): theme: string
---@overload fun(theme: ''|'auto'|string): theme: string
---@overload fun(theme: nil, force_auto: boolean): theme: string
local function theme_select(theme, force_auto)
  require('user_api').check.validate({
    theme = { theme, { 'string', 'nil' } },
    force_auto = { force_auto, { 'boolean', 'nil' } },
  })
  force_auto = force_auto ~= nil and force_auto or false
  if vim.list_contains({ 'auto', '' }, theme) or force_auto then
    return 'auto'
  end

  local themes = { 'tokyonight', 'catppuccin', 'nightfox', 'onedark' }
  if not vim.list_contains(themes, theme) then
    return 'auto'
  end

  for _, t in ipairs(themes) do
    if t == theme and exists(theme) then
      return theme
    end
  end
  return 'auto'
end

return { ---@type LazySpec
  'nvim-lualine/lualine.nvim',
  event = 'VeryLazy',
  version = false,
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  cond = not require('user_api').check.in_console(),
  config = function()
    local Components = { ---@type Lualine.ComponentsDict|table<string, Lualine.Components.Spec|fun(): component: string>
      branch = { 'branch' },
      battery = exists('battery') and {
        function()
          return require('battery').get_status_line()
        end,
      } or nil,
      buffers = {
        'buffers',
        buffers_color = { active = 'lualine_c_normal', inactive = 'lualine_c_inactive' },
        filetype_names = {
          NvimTree = 'Nvim Tree',
          TelescopePrompt = 'Telescope',
          alpha = 'Alpha',
          dashboard = 'Dashboard',
          fzf = 'FZF',
          lazy = 'Lazy',
          packer = 'Packer',
          qf = 'Quickfix',
          snacks_picker_input = 'Snacks Prompt',
        },
        max_length = math.floor(vim.o.columns / 4),
        symbols = { alternate_file = '#', directory = '', modified = ' ●' },
      },
      datetime = { 'datetime', style = 'uk' },
      diagnostics = {
        'diagnostics',
        always_visible = true,
        colored = true,
        diagnostics_color = {
          error = 'DiagnosticError',
          hint = 'DiagnosticHint',
          info = 'DiagnosticInfo',
          warn = 'DiagnosticWarn',
        },
        sections = { 'error', 'warn' },
        sources = { 'nvim_workspace_diagnostic' },
        symbols = { error = '󰅚 ', hint = '󰌶 ', info = ' ', warn = '󰀪 ' },
        update_in_insert = false,
      },
      diff = {
        'diff',
        colored = true,
        diff_color = { added = 'LualineDiffAdd', modified = 'LualineDiffChange', removed = 'LualineDiffDelete' },
        symbols = { added = '+', modified = '~', removed = '-' },
      },
      encoding = { 'encoding' },
      fileformat = { 'fileformat', symbols = { dos = '', mac = '', unix = '' } },
      filename = { 'filename', file_status = true, newfile_status = true, path = 4 },
      filesize = { 'filesize' },
      filetype = { 'filetype', colored = true, icon = { align = 'right' }, icon_only = false },
      hostname = { 'hostname' },
      location = { 'location' },
      mode = {
        'mode',
        fmt = function(str)
          return str:sub(1, 1)
        end,
      },
      ipynb = exists({ 'ipynb', 'ipynb.kernel' }) and {
        function()
          return require('ipynb.kernel').statusline()
        end,
        cond = function()
          return vim.bo.ft == 'ipynb' and require('ipynb.kernel').statusline_visible()
        end,
        color = function()
          return require('ipynb.kernel').statusline_color()
        end,
      } or nil,
      pomo = exists('pomo') and {
        function()
          local ok, pomo = pcall(require, 'pomo')
          if not (ok and pomo) then
            return ''
          end
          local timer = pomo.get_first_to_finish()
          return not timer and ''
            or ('󰄉 %02d:%02d:%02d'):format(
              math.floor(timer:time_remaining() / 3600),
              math.floor((timer:time_remaining() % 3600) / 60),
              timer:time_remaining() % 60
            )
        end,
      } or nil,
      project = exists({ 'project', 'lualine.components.project' }) and {
        'project',
        enclose_pair = { '(', ')' },
        format = 'short',
      } or nil,
      searchcount = { 'searchcount', maxcount = 999, timeout = 500 },
      selectioncount = { 'selectioncount' },
      tabs = {
        'tabs',
        mode = 2,
        path = 1,
        tab_max_length = math.floor(vim.o.columns / 3),
        tabs_color = { active = 'lualine_b_normal', inactive = 'lualine_b_inactive' },
      },
      triforce = exists({ 'triforce', 'lualine.components.triforce' }) and {
        'triforce',
        achievements = { enabled = false, index = 4, show_count = true },
        level = {
          bar = { chars = { empty = '○', filled = '●' }, length = 6 },
          enabled = true,
          show = { bar = true, level = true, xp = true },
        },
        session_time = { enabled = true, format = 'long', index = 1, show_duration = true },
        streak = { show_days = false },
      } or nil,
      windows = {
        'windows',
        disabled_buftypes = { 'help', 'prompt', 'quickfix', 'terminal' },
        max_length = math.floor(vim.o.columns / 5),
        windows_color = { active = 'lualine_z_normal', inactive = 'lualine_z_inactive' },
      },
    }

    ---@class LualineDefaults
    ---@field active Lualine.Sections
    ---@field inactive Lualine.Sections
    local Default = {
      active = {
        lualine_a = { Components.mode, Components.project },
        lualine_b = { Components.filename },
        lualine_c = { Components.diagnostics, Components.diff, Components.ipynb },
        lualine_x = { Components.triforce },
        lualine_y = { Components.fileformat, Components.filetype, Components.progress },
        lualine_z = { Components.location, Components.battery },
      },
      inactive = {
        lualine_a = {},
        lualine_b = { Components.filename, Components.filesize },
        lualine_c = { Components.ipynb },
        lualine_x = { Components.filetype },
        lualine_y = {},
        lualine_z = { Components.location },
      },
    }

    require('lualine').setup({
      extensions = { 'lazy', 'man', 'nvim-tree', 'toggleterm' },
      inactive_sections = Default.inactive,
      options = {
        always_divide_middle = false,
        component_separators = { left = '', right = '' },
        globalstatus = true,
        icons_enabled = true,
        ignore_focus = {},
        refresh = { statusline = 1000, tabline = 1000, winbar = 1000 },
        section_separators = { left = '', right = '' },
        theme = theme_select('catppuccin', true),
      },
      sections = Default.active,
    })
  end,
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
