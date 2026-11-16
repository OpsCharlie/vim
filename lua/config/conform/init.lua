local prettier = { "prettier" }

return {
  formatters_by_ft = {
    python = { "black" },
    sh = { "shellharden", "shfmt" },
    go = { "gofmt" },
    make = { "mbake" },
    javascript = prettier,
    javascriptreact = prettier,
    typescript = prettier,
    typescriptreact = prettier,
    vue = prettier,
    css = prettier,
    scss = prettier,
    less = prettier,
    html = prettier,
    json = prettier,
    jsonc = prettier,
    yaml = prettier,
    ansible = prettier,
    markdown = prettier,
    graphql = prettier,
    handlebars = prettier,
  },
  default_format_opts = {
    lsp_format = "fallback",
  },
  formatters = {
    shfmt = {
      prepend_args = { "-i", "4", "-ci" },
    },
    mbake = {
      command = "mbake",
      args = { "format", "$FILENAME" },
      stdin = false,
    },
  },
}
