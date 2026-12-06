vim.opt.guicursor = 'n-v-c-sm:block-Cursor,i-ci-ve:ver25-Cursor,r-cr-o:hor20-Cursor'

require("ayu").setup {
  -- function so it re-evaluates whenever 'background' flips
  overrides = function()
    local dark = vim.o.background == 'dark'
    return {
      Comment = { italic = false },
      Cursor  = { bg = dark and '#FFE496' or '#FFAA33' },
      LineNr  = { fg = dark and '#d9d9d9' or '#8A9199' },
      Visual  = { bg = dark and '#544b2d' or '#FADDB4' },
    }
  end,
}
