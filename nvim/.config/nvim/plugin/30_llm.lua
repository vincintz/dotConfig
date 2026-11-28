local pack = vim.pack
local kmap = vim.keymap

-- Copilot
vim.pack.add({
  'https://github.com/CopilotC-Nvim/CopilotChat.nvim',
  'https://github.com/github/copilot.vim',
  'https://github.com/nvim-lua/plenary.nvim',
})
vim.cmd.packadd('plenary.nvim')
vim.cmd.packadd('CopilotChat.nvim')
vim.cmd.packadd('copilot.vim')
require('CopilotChat').setup({
  trusted_tools = false,
  picker = 'telescope',
  window = {
    layout = 'float',
    width = 0.9,
    height = 0.80,
  },
  show_help = false,
})
kmap.set('n', '<leader>1', '<cmd>CopilotChatModels<cr>', { desc = 'Select Copilot Model' })
kmap.set('n', '<leader>2', '<cmd>CopilotChatToggle<cr>', { desc = 'Toggle Copilot Chat' })
vim.cmd.packadd('telescope.nvim')
require('telescope').setup({
  defaults = {
    preview = {
      treesitter = false,
    },
  },
  pickers = {
    live_grep = {
      additional_args = function()
        return {"--hidden"}
      end
    },
  },
})
kmap.set('n', '<leader>3', function()
  require('CopilotChat').ask('/Review', {
    resources = { 'gitdiff:staged', 'gitdiff:unstaged' },
  })
end, { desc = 'Review code changes' })
kmap.set('v', '<leader>zr', function()
  require('CopilotChat').ask('/Review', {
    resources = { 'selection' },
  })
end, { desc = 'Review selection' })

-- pi-nvim (bridge to pi coding agent)
pack.add({
  'https://github.com/carderne/pi-nvim',
})
require('pi-nvim').setup({
  set_default_keymaps = true,
})

