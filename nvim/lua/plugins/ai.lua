return {
  {
    "supermaven-inc/supermaven-nvim",
    config = function()
      require("supermaven-nvim").setup({
        keymaps = {
          accept_suggestion = "<Tab>",
          clear_suggestion = "<C-Tab>",
          -- accept_word = "<S-w>",
        },
        condition = function()
          return vim.b.bigfile == true
        end,
      })
    end,
  },
  -- {
  --   "folke/sidekick.nvim",
  --   lazy = false,
  --   opts = {
  --     nes = {
  --       enabled = true,
  --     },
  --     ui = {
  --       icons = { nes = "▶" },
  --     },
  --   },
  --   keys = {
  --     {
  --       "<Tab>",
  --       function()
  --         if require("sidekick").nes_jump_or_apply() then
  --           return
  --         end
  --         return "<Tab>"
  --       end,
  --       mode = { "i", "n" },
  --       expr = true,
  --       desc = "Goto/Apply Next Edit Suggestion",
  --     },
  --   }
  -- },
  -- {
  --   "zbirenbaum/copilot.lua",
  --   cmd = "Copilot",
  --   event = "InsertEnter",
  --   build = ":Copilot auth",
  --   opts = {
  --     panel = { enabled = false },
  --     suggestion = {
  --       enabled = true,
  --       auto_trigger = true,
  --       keymap = {
  --         accept = "<S-Tab>",
  --         accept_line = "<Tab>",
  --         dismiss = "<C-Tab>",
  --       }
  --     },
  --   },
  --   config = function(_, opts)
  --     require("copilot").setup(opts)
  --   end,
  -- },
}
