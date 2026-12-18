return {
  {
    "saghen/blink.cmp",
    dependencies = { "rafamadriz/friendly-snippets" },
    version = "1.9.1",
    opts = {
      -- Disable cmp in visual multi mode
      -- enabled = function() return not vim.b["visual_multi"] end,
      keymap = {
        preset = "enter",
        -- ['<CR>'] = { 'accept', 'fallback' },
        ["<C-u>"] = { "scroll_documentation_up", "fallback" },
        ["<C-d>"] = { "scroll_documentation_down", "fallback" },
        -- ['<Tab>'] = { 'snippet_forward', 'fallback' },
        -- ['<S-Tab>'] = { 'snippet_backward', 'fallback' },
      },
      appearance = {
        nerd_font_variant = "mono",
      },
      completion = {
        list = {
          selection = {
            auto_insert = false,
          },
        },
        menu = {
          draw = {
            columns = {
              { "label", "kind", gap = 1 },
            },
          },
        },
        documentation = { auto_show = true, auto_show_delay_ms = 0 },
      },
      sources = {
        default = { "lsp", "snippets", "buffer", "path" },
        min_keyword_length = 2,
      },
      fuzzy = { implementation = "prefer_rust_with_warning" },
      cmdline = {
        enabled = false,
      },
    },
    opts_extend = { "sources.default" },
  },
}
