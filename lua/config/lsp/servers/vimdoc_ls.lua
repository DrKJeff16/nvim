return { ---@type vim.lsp.ClientConfig
  cmd = { 'vimdoc-language-server' },
  filetypes = { 'help' },
  root_markers = { 'doc', '.git' },
  workspace_required = false,
}
-- vim: set ts=2 sts=2 sw=2 et ai si sta:
