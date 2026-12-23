direnvSetup = {
  -- Path to the direnv executable
  bin = "direnv",

  -- Whether to automatically load direnv when entering a directory with .envrc
  autoload_direnv = true,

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

return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- test new blink
  { import = "nvchad.blink.lazyspec" },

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
      },
    },
  },
  {
    "NotAShelf/direnv.nvim",
    config = function()
      require("direnv").setup(direnvSetup)
    end,
  },
  {
    "andymass/vim-matchup",
    init = function()
      -- modify your configuration vars here
      vim.g.matchup_treesitter_stopline = 500

      -- or call the setup function provided as a helper. It defines the
      -- configuration vars for you
      require("match-up").setup {
        treesitter = {
          stopline = 500,
        },
      }
    end,
    -- or use the `opts` mechanism built into `lazy.nvim`. It calls
    -- `require('match-up').setup` under the hood
    ---@type matchup.Config
    opts = {
      treesitter = {
        stopline = 500,
      },
    },
  },
  {
    "chpxu/neogen",
    cmd = "Neogen",
    config = true,
    opts = {},
  },
  {
    -- This is meant to be used in a NixOS setup, so do not install individually as NixOS cannot run
    -- dynamically
    "mason-org/mason.nvim",
    opts = {
      PATH = "skip",
    },
  },
  {
    "chomosuke/typst-preview.nvim",
    lazy = false, -- or ft = 'typst'
    version = "1.*",
    opts = {
      debug = false,
      open_cmd = "firefox-devedition %s -P default --class typst-preview",
      dependencies_bin = {
        tinymist = "tinymist",
        websocat = "websocat",
      },
    }, -- lazy.nvim will implicitly calls `setup {}`
  },
}
