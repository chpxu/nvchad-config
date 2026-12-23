require("nvchad.configs.lspconfig").defaults()

vim.lsp.config("ltex_plus", {
  filetypes = { "tex", "plaintex", "bib", "markdown", "typst" },
  settings = {
    ltex = {
      language = "en-GB",
      additionalRules = { enablePickyRules = true },
    },
  },
})

-- vue_ls forwards TypeScript requests to ts_ls, which needs the Vue plugin and filetype
local vue_bin = vim.fn.exepath "vue-language-server"
if vue_bin ~= "" then
  local root = vim.fs.dirname(vim.fs.dirname(vim.uv.fs_realpath(vue_bin) or vue_bin))
  for _, path in ipairs {
    root .. "/lib/language-tools/packages/language-server", -- nixpkgs
    vim.fn.stdpath "data" .. "/mason/packages/vue-language-server/node_modules/@vue/language-server", -- mason
  } do
    if vim.uv.fs_stat(path) then
      vim.lsp.config("ts_ls", {
        filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
        init_options = {
          plugins = { { name = "@vue/typescript-plugin", location = path, languages = { "vue" } } },
        },
      })
      break
    end
  end
end

vim.lsp.enable {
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
  "ltex_plus",
}
