local status_ok, conform = pcall(require, "conform")
if not status_ok then
  return
end

conform.setup({
  format_on_save = function()
    if vim.g.format_on_save then
      return {
        lsp_format = "fallback",
        async = false,
      }
    end
  end,
  formatters_by_ft = {
    lua = { "stylua" },
    php = { "phpcbf" },
    javascript = { "eslint_d", "prettier" },
    typescript = { "eslint_d", "prettier" },
    javascriptreact = { "eslint_d", "prettier" },
    typescriptreact = { "eslint_d", "prettier" },
    json = { "prettier" },
    yaml = { "prettier" },
    html = { "prettier" },
    css = { "prettier" },
    scss = { "prettier" },
    markdown = { "prettier" },
    astro = { "prettier" }, -- needs prettier-plugin-astro in the project's devDeps
  },
  formatters = {
    phpcbf = {
      cwd = require("conform.util").root_file({ "phpcs.xml.dist", "phpcs.xml", "composer.json", ".git" }),
    },
  },
})
