return {
  linters_by_ft = {
    python = { "pylint" },
    markdown = { "markdownlint" },
    go = { "golangcilint" },
    htmldjango = { "djlint" },
    ["jinja.html"] = { "djlint" },
    django = { "djlint" },
    make = { "mbake" },
  },
  all = { "codespell" },
}
