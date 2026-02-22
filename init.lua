vim.g.mapleader = ' '

require('mini.comment').setup()
require("ef-themes").setup({
    light = "ef-spring", -- Ef-theme to select for light backgrounds
    dark = "ef-dark", -- Ef-theme to select for dark backgrounds
    transparent = false,
    styles = {
        -- Set specific styles for specific highlight groups
        -- Can be any valid attr-list value. See `:h nvim_set_hl`
        comments = { bold = true },
        keywords = { bold = true },
        functions = {},
        variables = {},
        classes = { bold = true },
        types = { bold = true },

    diagnostic = "default", -- Can be "full"
    pickers = "default", -- Can be "borderless"
  },

  modules = {
      -- Enable/Disable highlights for a module
      -- See `h: ef-themes-modules` for the list of available modules
      blink = true,
      fzf = false,
      mini = true,
      semantic_tokens = false,
      snacks = false,
      treesitter = true,
  },

  options = {
      compile = true, -- Whether to compile a theme
      compile_path = vim.fn.stdpath("cache") .. "/ef-themes", -- Directory in which to place compiled themes
  },
})
vim.cmd.colorscheme("ef-theme") -- To use the default colorscheme defined above

telescope = require('telescope')
telescope.setup()
telescope.load_extension('fzy_native')
telescope.builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>sf', telescope.builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>sg', telescope.builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader><leader>', telescope.builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>sh', telescope.builtin.help_tags, { desc = 'Telescope help tags' })

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.autowrite = true
vim.opt.autoread = true
vim.opt.cursorline = true
vim.opt.colorcolumn = "80"

vim.keymap.set('n', '<leader>m', ':make ')

vim.keymap.set('n', '<leader>co', vim.cmd.copen)
vim.keymap.set('n', '<leader>cc', vim.cmd.cc)
vim.keymap.set('n', '<leader>cm', vim.cmd.make)

vim.keymap.set('n', '<leader>lo', vim.cmd.lopen)
vim.keymap.set('n', '<leader>ll', vim.cmd.ll)
vim.keymap.set('n', '<leader>lm', vim.cmd.lmake)
