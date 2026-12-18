return {
  {
    "stevearc/conform.nvim",
    lazy = true,
    cmd = "ConformInfo",
    keys = {
      {
        "<leader>=",
        function()
          require("conform").format({ lsp_fallback = true })
        end,
        desc = "Format file",
      },
    },
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        rust = { "rustfmt" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        c = { "clang_format" },
        cpp = { "clang_format" },
        toml = { "taplo" },
        move = { "prettier_move" },
      },
      formatters = {
        stylua = {
          prepend_args = { "--indent-type", "Spaces", "--indent-width", "2" },
        },
        -- Enable nightly toolchain for rustfmt
        rustfmt = {
          options = {
            default_edition = "2024",
          },
          prepend_args = { "+nightly", "--unstable-features" },
        },
        -- Move (Sui): `npm i -g @mysten/prettier-plugin-move`
        -- Respects .prettierrc in the package (e.g. printWidth, tabWidth)
        prettier_move = {
          command = "prettier-move",
          args = { "--stdin-filepath", "$FILENAME" },
          stdin = true,
        },
      },
    },
    config = function(_, opts)
      require("conform").setup(opts)
    end,
  },
}
