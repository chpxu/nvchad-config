local direnvSetup = {
  -- Path to the direnv executable
  bin = "direnv",

  -- Whether to automatically load direnv when entering a directory with .envrc
  autoload_direnv = true,
  -- Servers can attach before the environment is ready, so restart them once it is
  auto_restart_lsp = true,

  -- Statusline integration
  statusline = {
    -- Enable statusline component
    enabled = true,
    -- Icon to display in statusline
    icon = "󱚟",
  },

  -- Keyboard mappings
  keybindings = {
    allow = "<Leader>da",
    deny = "<Leader>dd",
    reload = "<Leader>dr",
    edit = "<Leader>de",
  },

  -- Notification settings
  notifications = {
    -- Log level (vim.log.levels.INFO, ERROR, etc.)
    level = vim.log.levels.INFO,
    -- Don't show notifications during autoload
    silent_autoload = true,
  },
}

-- Use a tool from PATH when it exists, otherwise let the plugin use its own default
local function if_executable(name, value)
  if vim.fn.executable(name) == 1 then
    return value or name
  end
end

return {

  { import = "nvchad.blink.lazyspec" },
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- uncomment for format on save
    -- Must be a function: configs.conform requires conform.nvim, which is not installed
    -- yet when lazy.nvim reads this file on a new machine
    opts = function()
      return require "configs.conform"
    end,
  },
  {
    "chpxu/conquest-lsp",
    lazy = false, -- needed for filetype detection
  },
  {
  "saghen/blink.cmp",
  opts = {
    completion = { ghost_text = { enabled = true }, trigger = {
      -- Allow space as trigger for CONQUEST files
        show_on_blocked_trigger_characters = function()
          if vim.bo.filetype == "conquest" or vim.bo.filetype == "conquest_ion" then
            return { "\n", "\t" }
          end
          return { " ", "\n", "\t" }
        end,
      },
 },
  },
},
  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- test new blink

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "vimdoc",
        "html",
        "css",
        "fortran",
        "typst",
        "latex",
        "python",
        "c",
        "cpp",
        "typescript",
        "tsx",
        "javascript",
        "vue",
        "nix",
        "bash",
        "json",
        "yaml",
        "toml",
        "cmake",
        "make",
      },
    },
  },
  {
    "NotAShelf/direnv.nvim",
    lazy = false, -- defaults.lazy is true and nothing else would load it
    cond = function()
      return vim.fn.executable "direnv" == 1
    end,
    config = function()
      require("direnv").setup(direnvSetup)
    end,
  },
  {
    "andymass/vim-matchup",
    lazy = false,
    init = function()
      vim.g.matchup_treesitter_stopline = 500
      -- There is a serious error on vim files for me
      vim.g.matchup_treesitter_disabled = { "vim" }
    end,
  },
  {
    "chpxu/neogen",
    cmd = "Neogen",
    opts = {},
  },
  {
    "chomosuke/typst-preview.nvim",
    ft = "typst",
    version = "1.*",
    opts = function()
      return {
        open_cmd = if_executable("firefox-devedition", "firefox-devedition %s -P default --class typst-preview"),
        -- When these are nil, :TypstPreviewUpdate downloads them (non-NixOS only)
        dependencies_bin = {
          tinymist = if_executable "tinymist",
          websocat = if_executable "websocat",
        },
      }
    end,
  },
}
