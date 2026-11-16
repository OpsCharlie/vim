return {
  "stevearc/conform.nvim",
  -- Lightweight yet powerful formatter plugin for Neovim
  cmd = { "ConformInfo" },
  keys = {
    { "<leader>cf", function() require("conform").format() end, desc = "Format File" },
  },
  opts = require("config.conform"),
}
