return { ---@type vim.lsp.ClientConfig
  cmd = { 'tombi', 'lsp' },
  filetypes = { 'toml' },
  root_markers = { 'tombi.toml', 'pyproject.toml', '.git' },
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
