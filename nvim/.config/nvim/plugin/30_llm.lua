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

vim.g.copilot_enabled = false
vim.g.copilot_no_tab_map = true
local function set_copilot_accept(buf)
  vim.keymap.set("i", "<C-j>", 'copilot#Accept("\\<CR>")', {
    buffer = buf,
    expr = true,
    replace_keycodes = false,
    silent = true,
  })
end

set_copilot_accept(nil)

-- Some wiki plugins install buffer-local insert-mode mappings that otherwise
-- override the global Copilot accept mapping (vimwiki is one of them).
vim.api.nvim_create_autocmd({ 'BufEnter', 'InsertEnter' }, {
  desc = 'Ensure Copilot accept works in every buffer',
  callback = function(args)
    set_copilot_accept(args.buf or 0)
  end,
})

-- pi-nvim (bridge to pi coding agent)
pack.add({
  'https://github.com/carderne/pi-nvim',
})
require('pi-nvim').setup({
  set_default_keymaps = true,
})

