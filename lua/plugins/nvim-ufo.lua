return {
  -- UFO folding
  "kevinhwang91/nvim-ufo",
  dependencies = {
    "kevinhwang91/promise-async",
  },
  event = "BufReadPost",
  keys = {
    { "zR", function() require("ufo").openAllFolds() end,               desc = "Open all folds", },
    { "zM", function() require("ufo").closeAllFolds() end,              desc = "Close all folds", },
    { "zP", function() require("ufo").peekFoldedLinesUnderCursor() end, desc = "Preview fold", },
  },
  opts = {
    provider_selector = function(bufnr, filetype, buftype)
      if filetype == "opencode_output" then
        return ""
      end
      return { "treesitter", "indent" }
    end,
  },

  init = function()
    vim.o.fillchars = [[eob: ,fold: ,foldopen:,foldsep: ,foldclose:]]
    vim.o.foldlevel = 99 -- Using ufo provider need a large value, feel free to decrease the value
    vim.o.foldlevelstart = 99
    vim.o.foldenable = true
  end,
}
