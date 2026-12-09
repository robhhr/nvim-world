local mason_lspconfig = require("mason-lspconfig")
local cmp_nvim_lsp = require("cmp_nvim_lsp")

vim.o.winborder = "rounded"

vim.diagnostic.config({
  float = { source = true },
})

local ensure_installed = {
  "eslint",
  "ts_ls",
  "intelephense",
  "lua_ls",
  "tailwindcss",
  "cssls",
  "html",
  "vimls",
  "graphql",
  "gopls",
  "astro",
  "sqls", -- table/column completion needs a DB connection in ~/.config/sqls/config.yml
}

-- Add nvim-cmp's richer completion capabilities to every server
vim.lsp.config("*", {
  capabilities = cmp_nvim_lsp.default_capabilities(),
})

local custom_opts = {
  intelephense = {
    root_markers = { "wp-config.php", "wp-includes", "index.php", "composer.json", ".git" },
  },
  lua_ls = {
    settings = {
      Lua = {
        diagnostics = { globals = { "vim", "hl" } },
        workspace = { checkThirdParty = false },
        telemetry = { enable = false },
      },
    },
  },
  tailwindcss = {
    filetypes = {
      "html",
      "css",
      "scss",
      "sass",
      "javascript",
      "javascriptreact",
      "typescript",
      "typescriptreact",
      "vue",
      "svelte",
      "astro",
      "php",
      "blade",
      "markdown",
    },
  },
  cssls = {
    settings = {
      css = {
        lint = {
          unknownAtRules = "ignore",
        },
      },
    },
    filetypes = { "css", "scss", "less" },
  },
  gopls = {
    settings = {
      gopls = {
        analyses = {
          unusedparams = true,
          unusedwrite = true,
          nilness = true,
          useany = true,
          ST1000 = false,
        },
      },
    },
  },
}

for server_name, opts in pairs(custom_opts) do
  vim.lsp.config(server_name, opts)
end

mason_lspconfig.setup({
  ensure_installed = ensure_installed,
  automatic_enable = true,
})

local lsp_group = vim.api.nvim_create_augroup("neoworld_lsp", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
  group = lsp_group,
  callback = function(args)
    local opts = { buffer = args.buf, silent = true }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "LSP: Definition" }))
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, vim.tbl_extend("force", opts, { desc = "LSP: Implementation" }))
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  group = lsp_group,
  pattern = "*.go",
  callback = function(args)
    if not vim.g.format_on_save then
      return
    end

    local client = vim.lsp.get_clients({ bufnr = args.buf, name = "gopls" })[1]
    if not client then
      return
    end

    local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
    params.context = { only = { "source.organizeImports" }, diagnostics = {} }

    local result = vim.lsp.buf_request_sync(args.buf, "textDocument/codeAction", params, 1000)
    for _, res in pairs(result or {}) do
      for _, action in pairs(res.result or {}) do
        if action.edit then
          vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
        end
      end
    end
  end,
})
