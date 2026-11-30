local pack = vim.pack
local kmap = vim.keymap

-- essentials
pack.add({
  'https://github.com/vimwiki/vimwiki',
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/rachartier/tiny-cmdline.nvim',
})

require("vim._core.ui2").enable({})

-- vim.pack installs these under pack/*/opt; load their runtime paths explicitly
-- before modules in lua/config/vimpack.lua are required.
vim.cmd.packadd('plenary.nvim')
vim.cmd.packadd('telescope.nvim')
vim.cmd.packadd('vimwiki')

-- navigate
pack.add({
  'https://github.com/mrjones2014/smart-splits.nvim'
})
-- at a tmux edge, hand focus to the neighbouring tmux pane instead of wrapping
local tmux_flags = { left = '-L', right = '-R', up = '-U', down = '-D' }
require('smart-splits').setup({
  move = {
    at_edge = function(ctx)
      local flag = tmux_flags[ctx.direction]
      if vim.env.TMUX and flag then
        vim.fn.system({ 'tmux', 'select-pane', flag })
      else
        ctx.wrap()
      end
    end,
  },
})
kmap.set('n', '<A-h>', require('smart-splits').resize_left)
kmap.set('n', '<A-j>', require('smart-splits').resize_down)
kmap.set('n', '<A-k>', require('smart-splits').resize_up)
kmap.set('n', '<A-l>', require('smart-splits').resize_right)
kmap.set('n', '<C-h>', require('smart-splits').move_cursor_left)
kmap.set('n', '<C-j>', require('smart-splits').move_cursor_down)
kmap.set('n', '<C-k>', require('smart-splits').move_cursor_up)
kmap.set('n', '<C-l>', require('smart-splits').move_cursor_right)
kmap.set('n', '<C-\\>', '<cmd>wincmd p<cr>')

kmap.set('n', 'fg', '<cmd>Telescope git_files theme=ivy<cr>')
kmap.set('n', 'fs', '<cmd>Telescope live_grep hidden=true theme=ivy<cr>')
kmap.set('n', 'fb', '<cmd>Telescope buffers theme=ivy<cr>')
kmap.set('n', 'ff', '<cmd>Telescope find_files hidden=true theme=ivy<cr>')
kmap.set('n', '<f1>', '<cmd>Telescope help_tags theme=ivy<cr>')
kmap.set('n', '<leader>q', '<cmd>Telescope quickfix theme=ivy<cr>')

