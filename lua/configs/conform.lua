-- On my personal devices, I have NixOS so we should use a project's treefmt configuration,
-- Either look for treefmt.toml or pass `packages = [ config.treefmt.build.wrapper ];` into the project's devshell
-- For non-NixOS systems, either treefmt is installed or we already have the individual formatters
--
-- treefmt_or looks for treefmt and otherwise, the formatter
local function treefmt_or(formatter)
  return { "treefmt", formatter, stop_after_first = true }
end

local prettier = treefmt_or "prettier"
local clang_format = treefmt_or "clang-format"
local shfmt = treefmt_or "shfmt"

local options = {
  -- Default formatters, otherwise treefmt
  formatters_by_ft = {
    sh = shfmt,
    bash = shfmt,
    nix = treefmt_or "nixfmt",
    fortran = treefmt_or "fprettify",
    c = clang_format,
    cpp = clang_format,
    vue = prettier,
    typescript = prettier,
    javascript = prettier,
    css = prettier,
    html = prettier,
    json = prettier,
    jsonc = prettier,
    markdown = prettier,
    lua = treefmt_or "stylua",
    typst = treefmt_or "typstyle",
    python = treefmt_or "black",
    -- everything else
    ["_"] = { "treefmt" },
  },
  -- Look for treefmt configuration
  formatters = {
    treefmt = {
      cwd = require("conform.util").root_file { "flake.nix", "treefmt.toml", ".treefmt.toml" },
      -- Without a project root, treefmt must count as unavailable or the fallback never runs
      require_cwd = true,
    },
  },

  format_on_save = {
    lsp_format = "fallback",
    timeout_ms = 3000,
  },
}

return options
