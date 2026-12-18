return {
  {
    "catppuccin/nvim",
    lazy = false,
    priority = 1000,
    config = function()
      local utils = require("catppuccin.utils.colors")
      local colors = require("plugins.ui.colors")

      require("catppuccin").setup({
        show_end_of_buffer = true,
        kitty = false, -- To avoid color offset in kitty
        color_overrides = {
          all = colors,
        },
        integrations = {
          indent_blankline = {
            scope_color = "overlay0",
            colored_indent_levels = false,
          },
        },
        highlight_overrides = {
          all = function(c)
            return {
              -- SYNTAX
              ["@variable.parameter"] = { fg = c.rosewater },
              ["@variable.builtin"] = { fg = c.peach },
              ["@module"] = { fg = c.text },
              ["@string.documentation"] = { fg = c.green },
              Function = { fg = c.sky },
              Comment = { fg = c.overlay0 },
              Todo = { fg = c.text, bg = c.base, style = { "italic" } },
              SpecialComment = { fg = c.overlay0 },
              Operator = { fg = c.maroon },
              -- EDITOR
              ColorColumn = { bg = c.mantle },
              Cursor = { fg = c.base, bg = c.text },
              CursorLine = { bg = utils.darken(c.surface0, 0.5, c.base) },
              LineNr = { fg = c.surface1 },
              Whitespace = { fg = c.surface0 },
              Visual = { bg = "#176080", fg = c.text, style = {} },
              Folded = { fg = c.overlay1, bg = c.surface0 },
              Pmenu = { bg = c.mantle, fg = c.overlay2 },
              PmenuSel = { bg = c.surface0, fg = c.blue },
              ScrollbarColumn = { bg = c.surface0, fg = c.surface0 },
              TelescopeNormal = { bg = c.base },
              TelescopeTitle = { fg = c.blue },
              TelescopeSelection = { fg = c.text, bg = c.surface0, style = { "bold" } },
              TelescopeBorder = { fg = c.surface0 },
              NormalFloat = { fg = c.text, bg = c.mantle },
              FloatBorder = { fg = c.surface1, bg = c.mantle },
              StatusLine = { fg = c.text, bg = c.mantle },
              StatusLineNC = { fg = c.surface1, bg = c.mantle },
              VertSplit = { fg = c.surface0 },
              WinSeparator = { fg = c.surface0 },
              NvimTreeFolderName = { fg = c.text },
              NvimTreeFolderIcon = { fg = c.overlay2 },
              NvimTreeFileIcon = { fg = c.overlay2 },
              NvimTreeExecFile = { fg = c.text },
              NvimTreeImageFile = { fg = c.text },
              NvimTreeSpecialFile = { fg = c.text },
              NvimTreeGitIgnored = { fg = c.overlay0 },
              -- GIT
              NvimTreeGitFileDeletedHL = { fg = c.text },
              NvimTreeGitFileDirtyHL = { fg = c.text },
              NvimTreeGitFileIgnoredHL = { fg = c.overlay1 },
              NvimTreeGitFileMergeHL = { fg = c.text },
              NvimTreeGitFileNewHL = { fg = c.text },
              NvimTreeGitFileRenamedHL = { fg = c.text },
              NvimTreeGitFileStagedHL = { fg = c.text },

              NvimTreeFolderArrowClosed = { fg = c.overlay1 },
              NvimTreeFolderArrowOpen = { fg = c.overlay1 },
              NvimTreeIndentMarker = { fg = c.surface1 },
              NvimTreeOpenedFolderName = { fg = c.text },
              NvimTreeWinSeparator = { fg = c.surface0, bg = c.none },
              NvimTreeEmptyFolderName = { fg = c.text },
              NvimTreeNormal = { fg = c.text, bg = c.none },
              NeogitWinSeparator = { fg = c.surface0 },
              NeogitFloatBorder = { fg = c.surface0 },
              NeogitDiffContextHighlight = {
                bg = utils.darken(c.surface0, 0.6, c.crust),
              },
              CodeDiffExplorerSelected = { bg = utils.darken(c.surface0, 0.6, c.crust) },
              VM_StatusLine = { fg = c.base, bg = c.text, style = { "bold" } },
              VM_Mono = { fg = c.base, bg = c.yellow },
              IndentLine = { fg = c.surface0 },
              IndentLineCurrent = { fg = c.overlay0 },
              CopilotStatusLine = { fg = c.peach, bg = c.mantle },
              CopilotEnabledStatusLine = { fg = c.green, bg = c.mantle },
              -- More colors for icons
              MiniIconsAzure = { fg = "#abb5dd", style = {} },
              MiniIconsBlue = { fg = c.blue, style = {} },
              MiniIconsCyan = { fg = c.teal, style = {} },
              MiniIconsGreen = { fg = c.green, style = {} },
              MiniIconsGrey = { fg = c.overlay2, style = {} },
              MiniIconsOrange = { fg = c.peach, style = {} },
              MiniIconsPurple = { fg = c.maroon, style = {} },
              MiniIconsRed = { fg = c.red, style = {} },
              MiniIconsYellow = { fg = c.yellow, style = {} },
            }
          end,
        },
      })

      vim.g.terminal_color_15 = colors.overlay0
      vim.cmd("colorscheme catppuccin")
    end,
  },
  {
    "brenoprata10/nvim-highlight-colors",
    config = function()
      require("nvim-highlight-colors").setup({
        exclude_filetypes = { "bigfile" },
      })
    end,
  },
  {
    "echasnovski/mini.icons",
    opts = require("plugins.ui.icons"),
    lazy = true,
    specs = {
      { "nvim-tree/nvim-web-devicons", enabled = false, optional = true },
    },
    init = function()
      package.preload["nvim-web-devicons"] = function()
        local mini_icons = require("mini.icons")
        local default_icon = "≡"
        local default_get = mini_icons.get
        mini_icons.get = function(category, name)
          local _, hl, is_default = default_get(category, name)
          return default_icon, hl, is_default
        end
        mini_icons.mock_nvim_web_devicons()

        return package.loaded["nvim-web-devicons"]
      end
    end,
  },
  {
    "saghen/blink.indent",
    opts = {
      static = {
        char = "▏",
      },
      scope = {
        char = "▏",
        enabled = false,
      },
      blocked = {
        filetypes = { include_defaults = true, "bigfile" },
      },
    },
  },
  -- {
  -- 	"rachartier/tiny-inline-diagnostic.nvim",
  -- 	event = "VeryLazy",
  -- 	config = function()
  -- 		require("tiny-inline-diagnostic").setup({
  -- 			multiple_diag_under_cursor = true,
  -- 			signs = {
  -- 				arrow = " ←  ",
  -- 				up_arrow = " ↑  ",
  -- 			},
  -- 		})
  -- 	end,
  -- },
}
