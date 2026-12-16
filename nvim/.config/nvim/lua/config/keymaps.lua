local map = vim.keymap.set

map('n', '<Esc>', '<cmd>nohlsearch<CR>')
map('i', 'jk', '<Esc>')
map('n', ';', ':', { desc = 'Command-line mode' })
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

map('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

map('i', '<C-b>', '<C-o>^', { desc = 'Beginning of line' })
map('i', '<C-e>', '<End>', { desc = 'End of line' })

map('n', 'J', 'mzJ`z', { desc = 'Join lines, keep cursor' })
map('n', '<C-d>', '<C-d>zz', { desc = 'Half page down, centered' })
map('n', '<C-u>', '<C-u>zz', { desc = 'Half page up, centered' })
map('n', '<leader>d', '"_d', { desc = 'Delete without yanking' })

map('x', '<', '<gv', { desc = 'Dedent, keep selection' })
map('x', '>', '>gv', { desc = 'Indent, keep selection' })
map('x', 'J', ":m '>+1<CR>gv=gv", { desc = 'Move selection down', silent = true })
map('x', 'K', ":m '<-2<CR>gv=gv", { desc = 'Move selection up', silent = true })

map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Diagnostics to location list' })
map('n', '<leader>lf', vim.diagnostic.open_float, { desc = 'Line diagnostics' })
