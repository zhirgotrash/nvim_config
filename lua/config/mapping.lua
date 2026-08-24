vim.g.mapleader = " "

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

vim.keymap.set('n', '<C-n>', '<cmd>Neotree toggle<cr>', { desc = 'Toggle Neo-tree' })

vim.keymap.set('n', '<space>e', vim.diagnostic.open_float, { desc = 'Show line diagnostics' })

vim.keymap.set('n', '<F5>', function() require('dap').continue() end, { desc = 'Запуск/Продолжение' })
vim.keymap.set('n', '<F10>', function() require('dap').step_over() end, { desc = 'Шаг обхода (Step Over)' })
vim.keymap.set('n', '<F11>', function() require('dap').step_into() end, { desc = 'Шаг внутрь (Step Into)' })
vim.keymap.set('n', '<F12>', function() require('dap').step_out() end, { desc = 'Шаг наружу (Step Out)' })
vim.keymap.set('n', '<Leader>b', function() require('dap').toggle_breakpoint() end, { desc = 'Точка останова' })

