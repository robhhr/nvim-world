local M = {}

function M.setup()
  require("ufo").setup({
    close_fold_kinds_for_ft = {
      default = { "imports", "comment" },
      json = { "array" },
      c = { "comment", "region" },
    },
  })
end

function M.peek_or_hover()
  local winid = require("ufo").peekFoldedLinesUnderCursor()
  if not winid then
    if #vim.lsp.get_clients({ bufnr = 0, method = "textDocument/hover" }) > 0 then
      vim.lsp.buf.hover()
    else
      vim.api.nvim_feedkeys("K", "n", false)
    end
  end
end

return M
