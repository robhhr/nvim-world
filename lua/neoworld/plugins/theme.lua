vim.opt.guicursor = 'n-v-c-sm:block-Cursor,i-ci-ve:ver25-Cursor,r-cr-o:hor20-Cursor'

require("ayu").setup {
  overrides = {
    Comment = { italic = false },
    Cursor  = { bg = '#FFE496' },
    LineNr  = { fg = '#d9d9d9' },
    Visual  = { bg = '#544b2d' },
  },
}
