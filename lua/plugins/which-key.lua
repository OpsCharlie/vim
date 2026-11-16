return {
  "folke/which-key.nvim",
  -- WhichKey helps you remember your Neovim keymaps
  lazy = false,
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = true })
      end,
      desc = "Buffer Local Keymaps (which-key)",
    },
  },
  config = function()
    require("which-key").setup({
      preset = "modern",
    })

    local wk = require("which-key")
    wk.add({
      { "<leader>t", group = "Toggle" },
      { "<leader>c", group = "Code" },
      { "<leader>g", group = "Git/Grep" },
      { "<leader>d", group = "Dap" },
      { "<leader>o", group = "Opencode" },
      { "<leader>f", group = "Find" },
      { "<leader>s", group = "Session/Scratch" },
      { "<leader>b", group = "Buffer/Bookmark" },
    })
  end,
}
