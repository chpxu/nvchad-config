--local options = {
 -- formatters_by_ft = {
  --  lua = { "stylua" },
    -- css = { "prettier" },
    -- html = { "prettier" },
  --},

  -- format_on_save = {
  --   -- These options will be passed to conform.format()
  --   timeout_ms = 500,
  --   lsp_fallback = true,
  -- },
--}
local conformSetup = {
	formatters_by_ft = {

		sh = { "shfmt" },
		bash = { "shfmt" },
		-- Nix
		nix = { "nixfmt" },
		-- Fortran
		fortran = { "fprettify" },
		-- C / C++
		c = { "clang_format" },
		cpp = { "clang_format" },
		-- Web (Vue 3 / TS / JS / CSS / JSON / Markdown)
		vue = { "prettier" },
		typescript = { "prettier" },
		javascript = { "prettier" },
		css = { "prettier" },
		html = { "prettier" },
		json = { "prettier" },
		jsonc = { "prettier" },
		markdown = { "prettier" },
		-- Lua (NvChad default formatter)
		lua = { "stylua" },
		typst = { "typstyle" },
	},

	-- Format on save (remove if you prefer manual triggering)
	format_on_save = {
		-- lsp_fallback = true
		lsp_format = "fallback",
		timeout_ms = 500,
	},
}

--return {
--
--	{
--		"stevearc/conform.nvim",
--		config = function()
--			require("conform").setup(conformSetup)
--		end,
--	},
--	
--}
return conformSetup
