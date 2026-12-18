return {
  {
    "nvim-telescope/telescope.nvim",
    lazy = false,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope-ui-select.nvim",
    },
    keys = {
      -- Files
      { "<leader>ff", "<cmd>Telescope find_files<cr>", mode = { "n", "v" }, desc = "Telescope: Find files" },
      { "<leader>`", "<cmd>Telescope buffers<cr>", mode = { "n", "v" }, desc = "Telescope: Find buffers" },
      {
        "<leader><space>",
        "<cmd>Telescope oldfiles<cr>",
        mode = { "n", "v" },
        desc = "Telescope: Find recent files",
      },
      {
        "<leader>fo",
        "<cmd>Telescope lsp_document_symbols<cr>",
        mode = { "n", "v" },
        desc = "Telescope: Find symbols",
      },
      -- Search
      { "<leader>/", "<cmd>Telescope live_grep<cr>", desc = "Telescope: Live grep" },
      {
        "<leader>/",
        '"zy<cmd>Telescope live_grep<CR><C-r>z',
        mode = "x",
        desc = "Telescope: Live grep",
      }, -- live grep with selection
      { "<leader>:", "<cmd>Telescope command_history<cr>", desc = "Telescope: Command history" },
      {
        "<leader>fc",
        "<cmd>Telescope current_buffer_fuzzy_find<cr>",
        desc = "Telescope: Find in current buffer",
      },
      -- Marks/Help
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Telescope: Help page" },
      { "<leader>fm", "<cmd>Telescope marks<cr>", desc = "Telescope: Find marks" },
      -- LSP
      { "<leader>fr", "<cmd>Telescope lsp_references<cr>", desc = "Telescope: Find references" },
      -- Diagnostics
      { "<leader>fd", "<cmd>Telescope diagnostics bufnr=0<cr>", desc = "Telescope: Buffer diagnostics" },
      { "<leader>fD", "<cmd>Telescope diagnostics<cr>", desc = "Telescope: Workspace diagnostics" },
      -- Git
      { "<leader>fb", "<cmd>Telescope git_branches<cr>", desc = "Telescope: Git branches" },
    },
    config = function()
      local actions = require("telescope.actions")
      local telescope = require("telescope")

      require("telescope.pickers.layout_strategies").right_pane =
        require("plugins.telescope.layout_strategies").right_pane()
      require("telescope.pickers.layout_strategies").bottom_pane =
        require("plugins.telescope.layout_strategies").bottom_pane()

      telescope.setup({
        defaults = {
          file_ignore_patterns = {
            "^.git/",
            "^.cache/",
            "^.venv/",
            "^node_modules/",
            "^build/",
            "^dist/",
            "^target/",
          },
          sorting_strategy = "ascending",
          -- sorting_strategy = "descending",
          layout_strategy = "right_pane",
          borderchars = {
            prompt = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
            results = { "─", "│", "─", "│", "│", "│", "┘", "└" },
            preview = { "─", "│", "─", "│", "├", "┤", "┘", "└" },
          },
          results_title = "",
          preview_title = "",
          prompt_prefix = "> ",
          selection_caret = "",
          entry_prefix = "",
          get_status_text = function(_)
            -- local total = self.stats.processed or 0
            -- local matches = total - (self.stats.filtered or 0)
            --
            -- return string.format("󰈲 %s", matches)
            return ""
          end,
          multi_icon = "",
          preview = { msg_bg_fillchar = " " },
          path_display = { "truncate" },
          -- preview = false,
          mappings = {
            i = {
              ["<esc>"] = actions.close,
              ["<C-j>"] = actions.cycle_history_next,
              ["<C-k>"] = actions.cycle_history_prev,
              ["<C-c>"] = actions.delete_buffer,
            },
            n = {
              ["dd"] = actions.delete_buffer,
            },
          },
        },
      })

      telescope.load_extension("ui-select")
    end,
  },
}
