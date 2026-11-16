return {
  "dhruvasagar/vim-table-mode",
  -- An awesome automatic table creator & formatter.
  lazy = true,
  ft = { "markdown" },
  init = function()
    vim.g.table_mode_disable_tableize_mappings = 1
  end,
}
