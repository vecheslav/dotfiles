local M = {}

M.servers = {
  -- Lua
  lua_ls = {
    settings = {
      Lua = {
        diagnostics = { globals = { "vim", "Utils" } },
        workspace = {
          checkThirdParty = false,
          library = {
            vim.env.VIMRUNTIME,
          },
          maxPreload = 100000,
          preloadFileSize = 10000,
        },
      },
    },
  },

  -- Rust
  rust_analyzer = {
    settings = {
      ["rust-analyzer"] = {
        check = {
          command = "clippy",
          extraArgs = { "--no-deps" },
        },
        diagnostics = {
          disabled = { "inactive-code" },
        },
        cargo = {
          allFeatures = true,
          loadOutDirsFromCheck = true,
          buildScripts = {
            enable = true,
          },
        },
        procMacro = {
          enable = true,
          -- ignored = {
          -- 	["async-trait"] = { "async_trait" },
          -- 	["napi-derive"] = { "napi" },
          -- 	["async-recursion"] = { "async_recursion" },
          -- },
        },
        files = {
          excludeDirs = {
            ".direnv",
            ".git",
            ".github",
            ".gitlab",
            "bin",
            "node_modules",
            "target",
            "venv",
            ".venv",
          },
        },
      },
    },
  },

  -- C/C++
  clangd = {
    filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
  },

  -- Typescript
  -- ts_ls = {},
  tsc = {},

  -- Python
  pyright = {
    settings = {
      pyright = {
        disableOrganizeImports = true,
      },
    },
  },
  -- Python (Ruff)
  ruff = {
    init_options = {
      settings = {
        lineLength = 100,
        configurationPreference = "filesystemFirst",
      },
    },
    on_attach = function(client, bufnr)
      if client.name == "ruff" then
        -- Disable hover in favor of Pyright
        client.server_capabilities.hoverProvider = false
      end

      M.on_attach(client, bufnr)
    end,
  },

  -- Move (Sui). Install/update: `suiup install move-analyzer` (keep in sync with `sui`)
  move_analyzer = {
    cmd = { "move-analyzer" },
    filetypes = { "move" },
    root_markers = { "Move.toml" },
    -- Read by Sui's move-analyzer on initialize (see move-analyzer/src/analyzer.rs)
    init_options = {
      lintLevel = "default", -- "none" | "default" | "all"
      inlayHintsType = true,
      inlayHintsParam = true,
      autoImports = true,
    },
  },
}

function M.on_attach(_, bufnr)
  local map = vim.keymap.set
  local function opts(desc)
    return { buffer = bufnr, desc = "LSP: " .. desc }
  end

  -- Add custom keybindings for lsp
  map("n", "gd", vim.lsp.buf.definition, opts("Go to definition"))
  map("n", "gy", vim.lsp.buf.type_definition, opts("Go to type definition"))
  map("n", "gi", vim.lsp.buf.implementation, opts("Go to implementation"))
  map("n", "gr", vim.lsp.buf.rename, vim.tbl_extend("force", opts("Rename"), { nowait = true }))
  map({ "n", "v" }, "<leader>a", vim.lsp.buf.code_action, opts("Code action"))
end

function M.on_init(client, _)
  if client:supports_method("textDocument/semanticTokens") then
    client.server_capabilities.semanticTokensProvider = nil
  end
end

function M.default_capabilities()
  local capabilities = vim.lsp.protocol.make_client_capabilities()
  capabilities.textDocument.semanticTokens = nil

  return capabilities
end

M.capabilities = require("blink.cmp").get_lsp_capabilities(M.default_capabilities())

return M
