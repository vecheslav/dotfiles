return {
  -- Multi cursor
  {
    "mg979/vim-visual-multi",
    event = { "BufReadPost", "BufNewFile", "BufWritePre", "VeryLazy" },
    branch = "master",
    init = function()
      vim.g.VM_leader = "gm"
      vim.g.VM_show_warnings = 0
      vim.g.VM_set_statusline = 0 -- disable VM's statusline updates to prevent clobbering
      vim.g.VM_silent_exit = 1
      vim.g.VM_maps = {
        ["Add Cursor Down"] = "<C-A-j>",
        ["Add Cursor Up"] = "<C-A-k>",
        ["I Return"] = "<S-CR>",
      }

      vim.api.nvim_create_autocmd("User", {
        pattern = "visual_multi_start",
        callback = function()
          require("nvim-autopairs").disable()
        end,
      })
      vim.api.nvim_create_autocmd("User", {
        pattern = "visual_multi_exit",
        callback = function()
          require("nvim-autopairs").enable()
        end,
      })
    end,
  },
  -- Autoclose pairs/brackets
  {
    "windwp/nvim-autopairs",
    event = "VeryLazy",
    opts = {
      disable_filetype = { "TelescopePrompt", "vim" },
    },
    config = function(_, opts)
      require("nvim-autopairs").setup(opts)
    end,
  },
  -- Comments
  -- FIXME: Neovim has his built-in commenting https://github.com/neovim/neovim/pull/28176
  -- But for now it has minimal functionality.
  -- {
  -- 	"numToStr/Comment.nvim",
  -- 	event = "VeryLazy",
  -- 	config = function()
  -- 		require("Comment").setup()
  -- 	end,
  -- },
  -- Helper to remember shortcuts
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      delay = 600,
      win = {
        padding = { 1, 0 },
        title = false,
      },
      icons = {
        rules = false,
      },
      show_help = false,
      show_keys = false,
    },
  },
  {
    "jakewvincent/mkdnflow.nvim",
    config = function()
      require("mkdnflow").setup({
        to_do = {
          statuses = {
            complete = { marker = "x" },
          },
        },
        mappings = {
          MkdnNextLink = { "n", "]i" },
          MkdnPrevLink = { "n", "[i" },
          MkdnTableNextCell = false,
          MkdnTablePrevCell = false,
        },
      })
    end,
  },
  {
    "3rd/image.nvim",
    build = false,
    opts = {
      processor = "magick_cli",
      backend = "kitty",
      integrations = {},
      max_width = 100,
      max_height = 12,
      max_height_window_percentage = math.huge,
      max_width_window_percentage = math.huge,
      window_overlap_clear_enabled = true,
      window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
    },
  },
}
