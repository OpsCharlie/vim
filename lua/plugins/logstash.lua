return {
  "robbles/logstash.vim",
  -- highlights configuration files for logstash
  lazy = true,
  ft = { "logstash" },
  config = function()
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("logstash_buffer", { clear = true }),
      pattern = "logstash",
      callback = function(ev)
        vim.opt_local.tabstop = 4
        vim.opt_local.shiftwidth = 4
        vim.keymap.set(
          "n",
          "<F2>",
          ":%s/^\\s*<CR>:g/{/+ normal >G<CR>:g/}/normal <G<CR>:g/{.*}/:><CR>:g/\\[/+ normal >G<CR>:g/\\]/normal <G<CR>:g/\\[.*\\]/:><CR>",
          { buffer = ev.buf }
        )
      end,
    })
  end,
}
