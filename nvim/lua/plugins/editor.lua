return {
  {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    cmd = { "NvimTreeToggle", "NvimTreeFocus" },
    keys = {
      {
        "<leader>e",
        function()
          if vim.fn.bufname():match("NvimTree_") then
            vim.cmd("NvimTreeToggle")
          else
            vim.cmd("NvimTreeFocus")
          end
        end,
        desc = "Toggle file explorer",
      },
    },
    config = function()
      require("nvim-tree").setup({
        prefer_startup_root = false,
        sync_root_with_cwd = true,
        respect_buf_cwd = false,
        auto_reload_on_write = false,
        disable_netrw = true,
        hijack_netrw = true,
        hijack_cursor = true,
        filters = {
          dotfiles = false,
          git_ignored = true,
          custom = { ".git$" },
        },
        diagnostics = {
          enable = true,
          icons = {
            hint = "●",
            info = "●",
            warning = "●",
            error = "●",
          },
        },
        filesystem_watchers = {
          enable = true,
          ignore_dirs = {
            "target",
            "build",
            "node_modules",
            ".cache",
            ".venv",
            ".git",
          },
        },
        update_focused_file = {
          enable = true,
          update_root = false,
        },
        view = {
          width = 36,
          -- cursorline = false,
        },
        -- trash = {
        --   cmd = "trash",
        -- },
        git = {
          enable = true,
          ignore = true,
        },
        renderer = {
          add_trailing = true,
          indent_width = 2,
          highlight_git = "name",
          indent_markers = {
            enable = true,
            icons = { corner = "│", edge = "│", item = "│", bottom = "─", none = " " },
          },
          icons = {
            git_placement = "right_align",
            -- padding ={
            --   icon = "  ",
            -- },
            show = {
              file = true,
              folder = true,
              folder_arrow = false,
              git = false,
            },
            glyphs = {
              default = "≡",
              git = {
                unstaged = "m",
                staged = "a",
                unmerged = "u",
                renamed = "r",
                untracked = "u",
                deleted = "d",
                ignored = "",
              },
              folder = {
                -- default = "󰉋",
                -- empty = "󰉋",
                -- empty_open = "󰝰",
                -- open = "󰝰",
                -- symlink = "󰉒",
                -- symlink_open = "󰉒",
                -- arrow_open = "",
                -- arrow_closed = "",
                default = "▶",
                empty = "▶",
                empty_open = "▼",
                open = "▼",
                symlink = "▶",
                symlink_open = "▼",
                arrow_open = "▼",
                arrow_closed = "▶",
              },
            },
          },
        },
      })
    end,
  },
  {
    "m4xshen/smartcolumn.nvim",
    event = { "BufReadPost", "BufNewFile", "BufWritePre" },
    opts = {
      colorcolumn = "100",
      editorconfig = true,
      disabled_filetypes = { "help", "text", "markdown", "bigfile" },
    },
  },
  {
    "j-hui/fidget.nvim",
    opts = {
      progress = {
        display = {
          done_icon = "✓",
        },
      },
      notification = {
        window = {
          x_padding = 1,
          y_padding = 1,
          avoid = { "NvimTree" },
        },
      },
    },
  },
  {
    "brianhuster/live-preview.nvim",
    dependencies = {
      "nvim-telescope/telescope.nvim",
    },
    keys = {
      { "<leader>pp", "<cmd>LivePreview start<cr>", desc = "Live preview" },
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    config = function()
      local function kiss()
        return "KEEP IT SIMPLE!"
      end

      require("lualine").setup({
        options = {
          icons_enabled = false,
          section_separators = "",
          component_separators = "",
        },
        extensions = {
          {
            sections = {
              lualine_b = {
                kiss,
              },
            },
            filetypes = { "NvimTree" },
          },
        },
        sections = {
          lualine_y = {
            function()
              if not vim.b["visual_multi"] then
                return ""
              end
              local ok, infos = pcall(vim.fn.VMInfos)
              local total = ok and infos["total"] or 0
              return "%#VM_StatusLine#MULTI " .. total
            end,
            "progress",
          },
        },
      })
    end,
  },
  {
    "benlubas/molten-nvim",
    version = "^1.0.0", -- use version <2.0.0 to avoid breaking changes
    build = ":UpdateRemotePlugins",
    init = function()
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_virt_text_output = true
      vim.g.molten_auto_open_output = false
      vim.g.molten_virt_lines_off_by_1 = true
      vim.g.molten_wrap_output = true
      vim.g.molten_virt_text_max_lines = 20
    end,
    keys = {
      { "<leader>mi", ":MoltenInit<CR>", desc = "Molten: Initialize the plugin", mode = "n" },
    },
  },
}
