local INFO = vim.log.levels.INFO
local User = require('user_api')

---@param ... any
function _G.notify_inspect(...)
  local txt = '' ---@type string
  for i = 1, select('#', ...) do
    local selection = select(i, ...) --[[@as string]]
    if selection == nil then
      selection = 'nil'
    elseif not vim.list_contains({ 'string', 'number', 'boolean' }, type(selection)) then
      selection = vim.inspect(selection, { indent = '', newline = ' ' })
    else
      selection = tostring(selection)
    end

    txt = ('%s%s%s'):format(txt, i == 1 and '' or '\n', selection)
  end
  vim.notify(txt, INFO)
end

vim.g.loaded_perl_provider = 0

User.config.keymaps.set_leader('<Space>')
require('user_api.opts').setup({
  -- clipboard = 'unnamedplus', -- Uncomment to use system clipboard
  autoindent = true,
  autoread = true,
  background = 'dark',
  backspace = 'indent,eol,start',
  backup = false,
  belloff = 'all',
  cmdwinheight = 25,
  colorcolumn = '101',
  confirm = true,
  copyindent = true,
  encoding = 'utf-8',
  equalalways = true,
  errorbells = false,
  expandtab = true,
  ff = 'unix',
  fileignorecase = User.check.is_windows(),
  foldenable = false,
  foldmethod = 'manual',
  fo = 'jlnopw/',
  hlg = 'en',
  hidden = true,
  hlsearch = true,
  ignorecase = false,
  inccommand = 'nosplit',
  incsearch = true,
  matchtime = 30,
  menuitems = 50,
  mouse = '',
  number = true,
  preserveindent = true,
  relativenumber = false,
  rightleft = false,
  ruler = true,
  scrolloff = 2,
  secure = false,
  sessionoptions = 'buffers,tabpages,globals',
  shiftwidth = 4,
  showmatch = true,
  showmode = false,
  showtabline = 2,
  signcolumn = 'yes',
  smartindent = true,
  smarttab = true,
  softtabstop = 4,
  spell = false,
  splitbelow = true,
  splitkeep = 'screen',
  splitright = true,
  switchbuf = 'usetab,uselast',
  ts = 4,
  title = true,
  wrap = false,
}, false, true)

User.disable_netrw() ---Disable `netrw` regardless of whether `nvim_tree/neo_tree` exist or not

local Config = require('config')
Config('lazy', {
  Comment = true,
  alpha = false,
  autopairs = false,
  barbar = true,
  blink = true,
  blink_cmp = true,
  blink_indent = true,
  blink_lib = true,
  blink_pairs = true,
  bmessages = false,
  bookmarks = false,
  boolean_toggle = true,
  buffer_sticks = false,
  bufferline = false,
  ccc = false,
  cheaty = false,
  checkmate = false,
  classlayout = false,
  code_runner = false,
  codedocs = false,
  color_skimer = false,
  colorizer = true,
  colorschemes = true,
  conform = true,
  copy_python_path = false,
  data = false,
  diffview = false,
  dooku = false,
  doxygen = false,
  doxygen_previewer = false,
  drop = false,
  dropbar = false,
  echo = false,
  fff = false,
  firenvim = false,
  flash = false,
  focus = true,
  fzf_lua = true,
  fzf_nerdfont = false,
  git_co_author = false,
  git_gh_co = false,
  git_ghactions = true,
  git_ghrelease = false,
  git_gitsigns = true,
  git_guh = false,
  git_hunk = false,
  git_inlinediff = false,
  git_lazygit = false,
  git_neogit = false,
  git_rehunk = false,
  git_utils = false,
  goto_preview = false,
  helpview = true,
  hlargs = false,
  hoversplit = false,
  ibl = false,
  image = false,
  ipynb = false,
  lastplace = true,
  local_session = false,
  log_highlight = false,
  lsp = true,
  lsp_better_diagnostic = false,
  lsp_clangd = true,
  lsp_custom_diagnostic_highlight = false,
  lsp_fidget = false,
  lsp_lazydev = true,
  lsp_lspsaga = false,
  lsp_toggle = false,
  lspkind = true,
  lualine = true,
  luaref = true,
  markdoc = false,
  markdown = false,
  markdown_follow_md_links = false,
  markdown_mdview = false,
  markdown_outline = false,
  markdown_pipetable = false,
  markdown_render = true,
  markdown_toc = false,
  mason = true,
  match = false,
  migrate = false,
  mini_animate = false,
  mini_base16 = false,
  mini_basics = true,
  mini_bufremove = true,
  mini_cmdline = false,
  mini_cursorword = false,
  mini_diff = false,
  mini_extra = true,
  mini_icons = true,
  mini_input = true,
  mini_mini = true,
  mini_move = true,
  mini_pairs = false,
  mini_pick = false,
  mini_splitjoin = true,
  mini_starter = true,
  mini_test = false,
  mini_trailspace = true,
  music_player = false,
  neo_tree = true,
  neorg = false,
  noice = true,
  notify = true,
  nvim_test = false,
  nvim_tree = false,
  oil = true,
  oil_git = true,
  orgmode = true,
  outline = true,
  paredit = false,
  persistence = false,
  picker = true,
  pipenv = true,
  pomo = false,
  pomodoro = false,
  possession = false,
  precognition = false,
  project = true,
  python_import = true,
  rainbow_delimiters = false,
  real_icons = false,
  record_key = false,
  refer = false,
  referencer = false,
  replua = false,
  satellite = false,
  scope = true,
  screenkey = true,
  scrollbar = false,
  shebang = true,
  smart_backspace = false,
  smart_paste = true,
  smoothcursor = false,
  snacks = true,
  startuptime = true,
  store = true,
  styler = false,
  stylua = false,
  syntax_codeowners = true,
  syntax_gentoo = true,
  syntax_tridactyl = true,
  telescope = true,
  tmux = true,
  tobira = false,
  todo = false,
  todo_comments = true,
  toggleterm = true,
  toml = true,
  triforce = true,
  ts = true,
  ts_autotag = false,
  ts_commentstring = true,
  ts_context = true,
  ts_enable = false,
  ts_endwise = true,
  ts_vimdoc = true,
  twilight = false,
  web_devicons = true,
  wezterm_config = true,
  which_colorscheme = true,
  which_key = true,
  window_picker = false,
  yanky = false,
  zen_mode = false,
})

User.config.keymaps.set({
  n = { ['<C-/>'] = { ':silent! normal gcc<CR><Up>', User.maps.desc('Toggle Comment') } },
  v = { ['<C-/>'] = { ":'<,'>normal gcc<CR><Up>", User.maps.desc('Toggle Comment') } },
}, { defaults = true })

User.setup() -- Initialize the User API

Config('autocmds')

Config('colorschemes', 'tokyonight')
-- Config('colorschemes', 'catppuccin')
-- Config('colorschemes', 'everblush')
-- Config('colorschemes', 'calvera')
-- Config('colorschemes', 'lavender')
-- Config('colorschemes', 'flow')
-- Config('colorschemes', 'thorn')
-- Config('colorschemes', 'nightfox')
-- Config('colorschemes', 'conifer')
-- Config('colorschemes', 'tokyodark')
-- Config('colorschemes', 'spaceduck')

if vim.fn.has('nvim-0.12') == 1 then
  vim.cmd.packadd('nohlsearch')
  vim.cmd.packadd('nvim.difftool')
  vim.cmd.packadd('nvim.undotree')

  -- require('vim._core.ui2').enable({
  --   dialog = { height = 0.5 },
  --   enable = true,
  --   msg = { height = 0.5 },
  --   pager = { height = 0.999 },
  --   targets = 'pager',
  -- })
end

Config('lsp')

-- vim: set ts=2 sts=2 sw=2 et ai si sta:
