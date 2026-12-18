local MAX_SIZE = 1.5 * 1024 * 1024 -- bytes
local MAX_LINE_LENGTH = 1000 -- average chars per line (minified files)

vim.filetype.add({
  pattern = {
    [".*"] = {
      function(path, buf)
        if not path or not buf or vim.bo[buf].filetype == "bigfile" then
          return
        end
        if path ~= vim.fs.normalize(vim.api.nvim_buf_get_name(buf)) then
          return
        end
        local size = vim.fn.getfsize(path)
        if size <= 0 then
          return
        end
        local lines = vim.api.nvim_buf_line_count(buf)
        if size > MAX_SIZE or (size - lines) / lines > MAX_LINE_LENGTH then
          vim.b[buf].bigfile = true
          return "bigfile"
        end
      end,
      { priority = math.huge },
    },
  },
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("bigfile", { clear = true }),
  pattern = "bigfile",
  callback = function(ev)
    local buf = ev.buf
    local path = vim.api.nvim_buf_get_name(buf)
    local ft = vim.filetype.match({ buf = buf, filename = path }) or ""

    vim.b[buf].bigfile = true
    vim.b[buf].completion = false -- blink.cmp

    vim.opt_local.foldmethod = "manual"
    vim.opt_local.spell = false
    vim.opt_local.conceallevel = 0
    vim.bo[buf].swapfile = false
    vim.bo[buf].undofile = false
    vim.bo[buf].synmaxcol = 200

    -- Cheap regex highlighting instead of treesitter
    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(buf) then
        vim.bo[buf].syntax = ft
      end
    end)

    -- vim.notify(
    --   ("Big file mode (%s): treesitter, LSP and heavy plugins are disabled"):format(vim.fn.fnamemodify(path, ":t")),
    --   vim.log.levels.INFO
    -- )
  end,
})
