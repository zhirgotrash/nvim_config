require("config.lazy")
require("config.mapping")
require("config.lsp")

local opts = vim.opt
vim.o.background = "dark"
vim.cmd.colorscheme 'midnight'

-- line numbers
opts.nu = true
opts.relativenumber = true

-- Indenting
opts.tabstop = 2
opts.softtabstop = 2
opts.shiftwidth = 2
opts.expandtab = true
opts.smartindent = true
