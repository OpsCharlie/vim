return {
  -- Markdown rendering for Neovim with scaled headings.
  'etieppo/scaled_markdown.nvim',
  ft = { 'markdown', 'copilot-chat', 'opencode_output' },
  init = function()
    -- The plugin defines its groups with `default = true`, so these explicit
    -- definitions are respected. (catppuccin defaults italics to red and bolds to red.)
    -- Body-color italic.
    vim.api.nvim_set_hl(0, 'ScaledMarkdownTextEmphasis', {
      fg = '#cdd6f4',
      italic = true,
    })
    -- Bright white bold for visual distinction.
    vim.api.nvim_set_hl(0, 'ScaledMarkdownTextStrongEmphasis', {
      fg = '#ffffff',
      bold = true,
    })
  end,
  config = function()
    require('scaled_markdown').setup({
      enabled = true,
      file_types = { 'markdown', 'copilot-chat', 'opencode_output' },
      renderer = 'graphics',
      terminal = {
        graphics_protocol = 'auto',
        allow_tmux_passthrough = true,
      },
      reveal = {
        cursor_line = true,
        visual_selection = true,
      },
      -- Flat blue default for non-heading elements (quote bars, code borders, etc.)
      gradient = {
        colors = { "#89b4fa" },
      },
      -- Match Obsidian's default heading sizes (line_height == em relative to body text)
      mods = {
        heading = {
          style = 'accent',
          -- Catppuccin mocha rainbow1-6 (per-level heading colors)
          h1 = { fg = '#f38ba8', graphics = { line_height = 2 } },
          h2 = { fg = '#fab387', graphics = { line_height = 1.5 } },
          h3 = { fg = '#f9e2af', graphics = { line_height = 1.3 } },
          h4 = { fg = '#a6e3a1', graphics = { line_height = 1.1 } },
          h5 = { fg = '#74c7ec', graphics = { line_height = 0.9 } },
          h6 = { fg = '#b4befe', style = 'accent', graphics = { line_height = 0.8 } },
        },
        -- Dimmed, full-width code block border (content syntax colors are unaffected).
        -- A large min_width forces the border to always span the full buffer width.
        code_block = {
          fg = '#6c7086',
          min_width = 1000,
        },
      },
    })
  end,
}

