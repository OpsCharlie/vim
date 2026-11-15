return {
  {
    "mason-org/mason.nvim",
    -- Neovim package manager for LSP servers, DAP servers, linters, and formatters.
    lazy = true,
    cmd = { "Mason", "MasonInstall", "MasonUpdate" },
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    -- Integration between Mason and nvim-lspconfig.
    lazy = true,
    event = { "BufReadPost", "BufNewFile", "FileType" },
    dependencies = {
      "neovim/nvim-lspconfig",
      "saghen/blink.cmp",
    },
    opts = {
      automatic_enable = true,
    },
    config = function(_, opts)
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })
      vim.lsp.config("ansiblels", {
        filetypes = { "ansible" },
      })
      -- bashls advertises documentFormattingProvider but its formatter is a no-op.
      -- Unclaim it so <leader>cf (vim.lsp.buf.format) can't delegate formatting to it
      -- and silently skip the real shfmt (none-ls) source.
      vim.lsp.config("bashls", {
        on_init = function(client)
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end,
      })

      require("mason-lspconfig").setup(opts)
    end,
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    -- Automatically install and manage LSP servers, DAP servers, linters, and formatters.
    lazy = true,
    -- event = { "BufReadPost", "BufNewFile", "FileType" },
    cmd = { "MasonToolsInstall", "MasonToolsUpdate" },
    dependencies = { "mason-org/mason.nvim" },
    opts = require("config.mason"),
  },
}
