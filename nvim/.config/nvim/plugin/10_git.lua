local pack = vim.pack
local kmap = vim.keymap

-- git
pack.add({
  'https://github.com/tpope/vim-fugitive',
})
vim.api.nvim_exec([[
  function! ToggleGitStatus()
    echo &l:filetype
    if &l:filetype == 'fugitive'
      close
    else
      Git
      resize 10
    endif
  endfunction

  function! ToggleGitBlame()
    if &l:filetype == 'fugitiveblame'
      close
    else
      G blame
    endif
  endfunction
]], false)
kmap.set('n', '<leader>gg', "<cmd>call ToggleGitStatus()<cr>")
kmap.set('n', '<leader>gb', "<cmd>call ToggleGitBlame()<CR>")

pack.add({
  'https://github.com/lewis6991/gitsigns.nvim',
})
require("gitsigns").setup {
  on_attach = function(bufnr)
    local gitsigns = require('gitsigns')

    local function map(mode, l, r, opts)
      opts = opts or {}
      opts.buffer = bufnr
      kmap.set(mode, l, r, opts)
    end

    -- Navigation
    map('n', ']c', function()
      if vim.wo.diff then
        vim.cmd.normal({']c', bang = true})
      else
        gitsigns.nav_hunk('next')
      end
    end)

    map('n', '[c', function()
      if vim.wo.diff then
        vim.cmd.normal({'[c', bang = true})
      else
        gitsigns.nav_hunk('prev')
      end
    end)

    -- Toggles
    map('n', '<leader>tb', gitsigns.toggle_current_line_blame)
    map('n', '<leader>tw', gitsigns.toggle_word_diff)
  end
}

-- git-worktree
pack.add({
  'https://github.com/ThePrimeagen/git-worktree.nvim',
  'https://github.com/nvim-lua/plenary.nvim',
})
vim.cmd.packadd('plenary.nvim')
vim.cmd.packadd('git-worktree.nvim')
require("git-worktree").setup({
  change_directory_command = "cd",
  update_on_change = true,
  update_on_change_command = "e .",
  clearjumps_on_change = true,
  autopush = false,
})
-- telescope extension
local status_ok, telescope = pcall(require, "telescope")
if status_ok then
    telescope.load_extension("git_worktree")
end
-- Toggle existing worktrees / Delete a worktree
vim.keymap.set("n", "<leader>gw", function()
    require('telescope').extensions.git_worktree.git_worktrees()
end, { desc = "List/Switch Git Worktrees" })
