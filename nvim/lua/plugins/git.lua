return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPost", "BufNewFile", "BufWritePre", "VeryLazy" },
    opts = {
      signs = {
        add = { text = "+" },
        change = { text = "-" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
        untracked = { text = "┆" },
      },
      on_attach = function(bufnr)
        if vim.b[bufnr].bigfile then
          return false
        end

        local function opts(desc)
          return { buffer = bufnr, desc = desc }
        end

        local map = vim.keymap.set

        map("n", "[h", "<cmd>Gitsigns prev_hunk<cr>", opts("Previous hunk"))
        map("n", "]h", "<cmd>Gitsigns next_hunk<cr>", opts("Next hunk"))
        map("n", "<leader>hc", "<cmd>Gitsigns toggle_current_line_blame<cr>", opts("Toggle current line blame"))
        map("n", "<leader>hh", "<cmd>Gitsigns preview_hunk_inline<cr>", opts("Preview hunk"))
      end,
    },
  },
  {
    "NeogitOrg/neogit",
    cmd = "Neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "esmuellert/codediff.nvim",
      "nvim-telescope/telescope.nvim",
    },
    keys = {
      { "<leader>gg", "<cmd>Neogit<cr>", desc = "Git status" },
    },
    config = function()
      -- FIX: https://github.com/NeogitOrg/neogit/issues/2008
      -- Patched here (not in `init`) so codediff stays lazy-loaded until Neogit opens.
      local ok, view = pcall(require, "codediff.ui.view")
      if ok and view.create then
        local original_create = view.create
        local path = require("codediff.core.path")

        view.create = function(session_config, filetype, on_ready)
          if session_config.mode == "explorer" and not session_config.panel then
            session_config.panel = {
              name = "explorer",
              data = session_config.explorer_data or {},
            }
            session_config.original = session_config.original or path.empty()
            session_config.modified = session_config.modified or path.empty()
          end
          return original_create(session_config, filetype, on_ready)
        end
      end

      require("neogit").setup({
        kind = "split",
      })
    end,
  },
  {
    "esmuellert/codediff.nvim",
    cmd = "CodeDiff",
    keys = {
      { "<leader>gd", "<cmd>CodeDiff<cr>", desc = "Git diff" },
      { "<leader>gh", "<cmd>CodeDiff history<cr>", desc = "Git diff history" },
    },
    opts = {
      explorer = {
        icons = {
          folder_closed = "▶",
          folder_open = "▼",
        },
      },
    },
  },
  -- {
  --   "sindrets/diffview.nvim",
  --   event = "VeryLazy",
  --   keys = {
  --     { "<leader>gd", "<cmd>DiffviewOpen<cr>",        desc = "Git diffview" },
  --     { "<leader>gf", "<cmd>DiffviewFileHistory<cr>", desc = "Git diffview file history" },
  --   },
  --   config = function()
  --     require("diffview").setup({
  --       use_icons = false,
  --       enhanced_diff_hl = true,
  --       file_panel = {
  --         listing_style = "list",
  --       },
  --       keymaps = {
  --         view = {
  --           { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close diffview tab" } },
  --         },
  --         file_panel = {
  --           { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close diffview tab" } },
  --         },
  --         file_history_panel = {
  --           { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close diffview tab" } },
  --         },
  --       },
  --     })
  --
  --     -- Border overrides
  --     -- require("diffview.ui.panel").Panel.default_config_float.border = "none"
  --   end,
  -- },
}
