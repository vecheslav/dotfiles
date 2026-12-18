return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("mason-lspconfig").setup({
        -- Better to install some servers manually.
        -- E.g rust-analyzer may have poor compatibility if it is not installed manually
        ensure_installed = { "lua_ls", "clangd", "tsc", "pyright", "ruff" },
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local config = require("plugins.lsp.config")

      -- vim.lsp.config("*", {
      --   on_attach = config.on_attach,
      --   on_init = config.on_init,
      --   capabilities = config.capabilities,
      -- })

      for server, opts in pairs(config.servers) do
        -- local merged_opts = vim.tbl_deep_extend("force", {}, opts or {})
        local merged_opts = vim.tbl_deep_extend("force", {
          on_attach = config.on_attach,
          on_init = config.on_init,
          capabilities = config.capabilities,
        }, opts or {})
        vim.lsp.config(server, merged_opts)
      end

      -- Manual enable servers
      vim.lsp.enable("rust_analyzer")
      vim.lsp.enable("move_analyzer")
    end,
  },
  {
    "quarto-dev/quarto-nvim",
    dependencies = { "jmbuhr/otter.nvim", "nvim-treesitter/nvim-treesitter" },
    ft = { "quarto" },
    opts = {
      lspFeatures = { languages = { "python" }, chunks = "all" },
      codeRunner = { enabled = true, default_method = "molten" },
    },
    keys = {
      {
        "<localleader>r",
        function()
          require("quarto.runner").run_cell()
        end,
        ft = "quarto",
        desc = "Run cell",
      },
      {
        "<localleader>a",
        function()
          require("quarto.runner").run_above()
        end,
        ft = "quarto",
        desc = "Run cell and above",
      },
      {
        "<localleader>A",
        function()
          require("quarto.runner").run_all()
        end,
        ft = "quarto",
        desc = "Run all cells",
      },
      {
        "<localleader>l",
        function()
          require("quarto.runner").run_line()
        end,
        ft = "quarto",
        desc = "Run line",
      },
    },
  },
}
