vim.g.mapleader = ' '

-- require('mini.comment').setup()
vim.cmd.colorscheme("alabaster")

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.autowrite = true
vim.opt.autoread = true
vim.opt.cursorline = true
vim.opt.colorcolumn = "80"

vim.o.ignorecase = true
vim.o.smartcase = true

vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0

mini = {}
mini.pick = require('mini.pick')
-- PLUGIN SETUP
require('mini.pairs').setup()
mini.pick.setup()

-- KEYMAP
vim.keymap.set('n', '[d', '[<C-D>', { remap = true })
vim.keymap.set('n', ']d', ']<C-D>', { remap = true })
vim.keymap.set('n', '[i', '[<C-I>', { remap = true })
vim.keymap.set('n', ']i', ']<C-I>', { remap = true })

vim.keymap.set('n', '<leader>m', ':make ')

vim.keymap.set('n', '<leader>co', vim.cmd.copen)
vim.keymap.set('n', '<leader>cc', vim.cmd.cc)
vim.keymap.set('n', '<leader>cm', vim.cmd.make)

vim.keymap.set('n', '<leader>lo', vim.cmd.lopen)
vim.keymap.set('n', '<leader>ll', vim.cmd.ll)
vim.keymap.set('n', '<leader>lm', vim.cmd.lmake)

vim.keymap.set('n', '<leader>sf', mini.pick.builtin.files)
vim.keymap.set('n', '<leader>sg', mini.pick.builtin.grep_live)
vim.keymap.set('n', '<leader><space>', mini.pick.builtin.buffers)
