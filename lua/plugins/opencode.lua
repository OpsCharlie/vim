-- return {}

return {
  "sudo-tee/opencode.nvim",
  keys = {
    { '<leader>to',  desc = 'Toggle opencode' },
    { '<leader>o/',  desc = 'OC quick_chat',    mode = { 'n', 'x' } },
    { '<leader>ocm', desc = 'OC commit message' },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    'folke/snacks.nvim', -- For file picker functionality
    -- 'hrsh7th/nvim-cmp',
    -- 'nvim-telescope/telescope.nvim',
  },
  config = function()
    local opencode_config = require('config.opencode')

    require("opencode").setup({
      preferred_picker = 'snacks',
      preferred_completion = 'blink',
      default_mode = 'plan',
      keymap = {
        editor = {
          ["<leader>to"] = { "toggle" },
          ['<leader>ocm'] = { opencode_config.run_commit_message_prompt, desc = 'OC commit message' },
        },
        input_window = {
          ['<cr>'] = { 'submit_input_prompt', mode = { 'n' } },        -- Submit prompt (normal mode)
          ['<esc>'] = false,
          ['<C-c>'] = { 'cancel' },                                    -- Cancel opencode request while it is running,
          ['~'] = { 'mention_file', mode = 'i' },                      -- Pick a file and add to context. See File Mentions section
          ['@'] = { 'mention', mode = 'i' },                           -- Insert mention (file/agent)
          ['/'] = { 'slash_commands', mode = 'i' },                    -- Pick a command to run in the input window
          ['<up>'] = { 'prev_prompt_history', mode = { 'n', 'i' } },   -- Navigate to previous prompt in history
          ['<down>'] = { 'next_prompt_history', mode = { 'n', 'i' } }, -- Navigate to next prompt in history
          ['<M-m>'] = { 'switch_mode' },                               -- Switch between modes (build/plan)
          ['<tab>'] = {
            function()
              local cmp = require('blink.cmp')
              if cmp.is_menu_visible() then
                cmp.select_next()
              else
                cmp.show()
              end
            end,
            mode = { 'i', 's' },
          }, -- Tab completion
          ['<S-Tab>'] = {
            function()
              local cmp = require('blink.cmp')
              if cmp.is_menu_visible() then
                cmp.select_prev()
                return ''
              end
              return '<S-Tab>'
            end,
            mode = { 'i', 's' },
            expr = true,
          }, -- Tab completion
        },
      },
      ui = {
        position = 'right',
        window_width = 0.40,
        icons = {
          preset = 'nerdfonts', -- Try text icons instead of emoji
        },
        input = {
          text = {
            wrap = false, -- Wraps text inside input window
          },
        },
        output = {
          tools = {
            use_folds = false,
          },
        },
      },
      context = {
        cursor_data = {
          enabled = true,
        },
        diagnostics = {
          warn = true,
          error = true,
        },
      },
    })


    opencode_config.setup_user_commands()
  end,
}
