return {
  "mfussenegger/nvim-lint",
  -- An asynchronous linter plugin
  event = { "BufReadPost", "BufNewFile", "BufWritePost" },
  config = function()
    local lint = require("lint")
    local cfg = require("config.lint")
    lint.linters_by_ft = cfg.linters_by_ft

    vim.list_extend(lint.linters.markdownlint.args, { "-c", vim.fn.expand("~/.config/markdownlint.yaml") })
    table.insert(lint.linters.codespell.args, 1, "--builtin")
    table.insert(lint.linters.codespell.args, 2, "clear,rare,code")

    local function try_lint(buf)
      if vim.fn.getfsize(vim.api.nvim_buf_get_name(buf)) > vim.g.bigfile_size_limit then
        return
      end
      lint.try_lint()
      lint.try_lint(cfg.all)
    end

    vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost", "InsertLeave" }, {
      group = vim.api.nvim_create_augroup("nvim_lint", { clear = true }),
      callback = function(ev)
        try_lint(ev.buf)
      end,
    })
    try_lint(vim.api.nvim_get_current_buf())
  end,
}
