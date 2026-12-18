return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    init = function()
      -- Additional parsers not included in nvim-treesitter
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          -- Move (Sui). Official grammar from the Sui monorepo; update with `:TSInstall! move`
          require("nvim-treesitter.parsers").move = {
            install_info = {
              url = "https://github.com/MystenLabs/sui",
              location = "external-crates/move/tooling/tree-sitter",
            },
          }
        end,
      })
    end,
  },
  {
    "MeanderingProgrammer/treesitter-modules.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("treesitter-modules").setup({
        ensure_installed = {
          "vimdoc",
          "c",
          "cpp",
          "javascript",
          "typescript",
          "tsx",
          "html",
          "css",
          "rust",
          "lua",
          "python",
          "dockerfile",
          "yaml",
          "json",
          "graphql",
          "proto",
          "move",
        },
        sync_install = false,
        highlight = {
          enable = true,
          disable = { "toml" },
        },
        indent = { enable = true },
      })
    end,
  },
}
