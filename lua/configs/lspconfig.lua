require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls" }
vim.lsp.enable(servers)
vim.lsp.enable({
	"lua_ls",
	"clangd",
	"fortls",
	"tinymist",
	"basedpyright",
	"nixd",
	"bashls",
	"ts_ls",
	"vue_ls",
	"jsonls",
	"cssls",
	"html",
  "markdown",
  "markdown_inline"
})

vim.lsp.config("ltex_plus", {
  cmd = {"ltex-ls-plus"},
  filetypes = {"tex", "plaintex", "bib", "markdown", "typst", "typ" },
  settings = {
    ltex = {
      language = "en-GB",
      additionalRules = {enablePickyRules = true,}
    }
  };
})
vim.lsp.enable("ltex_plus")
-- read :h vim.lsp.config for changing options of lsp servers 
