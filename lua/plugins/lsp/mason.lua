return {
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {
          -- LSP
        "intelephense", 
        -- Formatter
        "php-cs-fixer", 
        -- Linter
        "phpstan",
        "ts_ls",
        "html",
        "cssls",
        "tailwindcss",
        "lua_ls",
        "emmet_ls",
        "pyright",
        "eslint",
      }
    },
    dependencies = {
      {
    "mason-org/mason.nvim",
    opts = {
        ui = {
            icons = {
                package_installed = "✓",
                package_pending = "➜",
                package_uninstalled = "✗"
            }
        }
    }
},
"neovim/nvim-lspconfig"

    }
  }
}
