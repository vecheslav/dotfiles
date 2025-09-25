-- Comments (Move)
vim.api.nvim_create_autocmd("FileType", {
  pattern = "move",
  callback = function()
    vim.opt_local.commentstring = "// %s"
    vim.b.block_comment = { "/*", "*/" }
  end,
})
