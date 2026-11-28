local g = vim.g
local o = vim.opt
local c = vim.cmd

local autocmd = vim.api.nvim_create_autocmd
local autogroup = vim.api.nvim_create_augroup

local kmap = vim.keymap
local command = vim.api.nvim_create_user_command

-- leader key
g.mapleader = " "
g.maplocalleader = " "

-- line numbers
o.number = true
o.relativenumber = true

-- line settings
o.smartindent = true
o.wrap = false
o.signcolumn = "yes"
o.colorcolumn = "120"

-- os integration
o.clipboard = "unnamedplus"

-- theme
o.termguicolors = true
c.colorscheme("catppuccin")

-- when scrolling leave 10 rows/cols
o.scrolloff = 10
o.sidescrolloff = 10

-- search options
o.incsearch = true
o.smartcase = true
o.ignorecase = true
o.hlsearch = false

-- split options
o.splitbelow = true
o.splitright = true
o.diffopt:append {"vertical"}

-- tab settings
o.tabstop = 2
o.shiftwidth = 2
o.expandtab = true
o.softtabstop = 2

-- show invisible characters
o.list = true
o.listchars = {
  tab = ">-",
  trail = ".",
  precedes = "<",
}

-- disable backup
o.backup = false
o.writebackup = false
o.swapfile = false

-- enhanced undo
o.undofile = true
o.undodir = vim.fn.stdpath("state") .. "/undo"

-- refresh file content
o.autoread = true
o.autowrite = false

-- ignore patterns when expanding files
o.wildignore:append {
  "**/.git/**",
  "**/node_modules/**",
  "**/dist/**", 
  "**/dist-staging/**"
}

-- autocommand to refresh file content when changed outside of nvim
-- Vimwiki/markdown buffers map '-' themselves; override it with mini.files.
autocmd("FileType", {
  pattern = { "markdown", "mediawiki", "vimwiki" },
  group = autogroup("markdown-keymaps", { clear = true }),
  callback = function(args)
    vim.keymap.set("n", "-", function()
      _G.open_mini_files()
    end, { buffer = args.buf, desc = "Open Mini Files" })
  end,
})

-- highlight when yanking
autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = autogroup("highlight-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- tmux: flag this pane as running nvim so tmux/.tmux.conf routes C-h/j/k/l here.
-- psmux reports the shell as the pane command, so the flag is set explicitly.
local tmux_pane = vim.env.TMUX_PANE
if vim.env.TMUX and tmux_pane and tmux_pane ~= "" then
  autocmd("VimEnter", {
    desc = "Mark tmux pane as running nvim",
    group = autogroup("tmux-nvim-flag", { clear = true }),
    callback = function()
      vim.fn.system({ "tmux", "set", "-p", "-t", tmux_pane, "@nvim_active", "1" })
    end,
  })
  autocmd("VimLeavePre", {
    desc = "Clear tmux pane nvim flag",
    group = autogroup("tmux-nvim-flag", { clear = false }),
    callback = function()
      vim.fn.system({ "tmux", "set", "-p", "-u", "-t", tmux_pane, "@nvim_active" })
    end,
  })
end

-- key mappings
-- map common mistyped commands
command('W', 'w', { nargs = 0 })
command('Q', 'q', { nargs = 0 })
command('Qa', 'qa', { nargs = 0 })
command('Wq', 'wq', { nargs = 0 })
command('WQ', 'wq', { nargs = 0 })

-- visual mode mappings
kmap.set('v', '<leader>j', "<cmd>'<,'>!jq<cr>")
kmap.set('v', '<leader>r', '"hy:%s/<C-r>h//gc<left><left><left>')

-- insert mode mappins
kmap.set('i', 'jj', '<esc>')

-- buffer navigation
kmap.set("n", "<leader>bn", ":bnext<CR>", { desc = "Next buffer" })
kmap.set("n", "<leader>bp", ":bprevious<CR>", { desc = "Previous buffer" })

kmap.set('n', '<C-h>', '<C-w>h', { desc = 'Move to left pane' })
kmap.set('n', '<C-j>', '<C-w>j', { desc = 'Move to lower pane' })
kmap.set('n', '<C-k>', '<C-w>k', { desc = 'Move to upper pane' })
kmap.set('n', '<C-l>', '<C-w>l', { desc = 'Move to right pane' })

-- split and resize
kmap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split window vertically" })
kmap.set("n", "<leader>sh", ":split<CR>", { desc = "Split window horizontally" })
kmap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
kmap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
kmap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
kmap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- indenting in visual mode
kmap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
kmap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

