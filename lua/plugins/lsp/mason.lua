return {
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {
          -- LSP
        "intelephense", 
        "ts_ls",
        "html",
        "cssls",
        "tailwindcss",
        "lua_ls",
        "emmet_ls",
        "pyright",
        "eslint",
        "clangd",
        "asm"
      },
      registries = {
        "github:mason-org/mason-registry",
        "github:Crashdummyy/mason-registry",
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
