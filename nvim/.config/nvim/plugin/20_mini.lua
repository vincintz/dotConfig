local pack = vim.pack
local kmap = vim.keymap

-- mini
vim.pack.add({
  'https://github.com/nvim-mini/mini.files',
  'https://github.com/nvim-mini/mini.notify',
  'https://github.com/nvim-mini/mini.icons',
})
local mn_files = require('mini.files')
local mn_notify = require('mini.notify')
mn_files.setup({
  mappings = {
    close = "<Esc>",
    synchronize = "<CR>",
    go_in = "L",
    go_in_plus = "l",
    reset = ",",
    reveal_cwd = ".",
  },
  windows = {
    preview = true,
  },
})
local function open_mini_files()
  -- toggle: close() returns true when an explorer was open
  if mn_files.close() then
    return
  end
  local buf_name = vim.api.nvim_buf_get_name(0)
  local path = vim.fn.filereadable(buf_name) == 1 and buf_name or vim.fn.getcwd()
  mn_files.open(path)
  mn_files.reveal_cwd()
end
_G.open_mini_files = open_mini_files
kmap.set("n", "-", open_mini_files, { desc = "Open Mini Files" })
vim.api.nvim_create_autocmd("User", {
  pattern = "MiniFilesBufferCreate",
  callback = function(args)
    kmap.set("n", "-", function() mn_files.close() end, { buffer = args.data.buf_id, desc = "Close Mini Files" })
  end,
})

mn_notify.setup()


