local pack = vim.pack
local kmap = vim.keymap

-- language servers
local function lsp_on_attach(_, bufnr)
  local function map(lhs, rhs, desc)
    vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
  end

  map("gd", vim.lsp.buf.definition, "Go to definition")
  map("gD", vim.lsp.buf.declaration, "Go to declaration")
  map("gr", vim.lsp.buf.references, "Find references")
  map("K", vim.lsp.buf.hover, "Hover")
  map("<leader>rn", vim.lsp.buf.rename, "Rename")
  map("<leader>ca", vim.lsp.buf.code_action, "Code action")
end

vim.lsp.config("pyright", {
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = { "pyproject.toml", "setup.py", "requirements.txt", "Pipfile", ".git" },
  on_attach = lsp_on_attach,
})

vim.lsp.config("bashls", {
  cmd = { "bash-language-server", "start" },
  filetypes = { "sh", "bash", "zsh" },
  root_markers = { ".git" },
  on_attach = lsp_on_attach,
})

vim.lsp.config("powershell_es", {
  -- Install the PowerShell Editor Services launcher and make it available on PATH.
  cmd = { "powershell-editor-services", "--stdio" },
  filetypes = { "ps1" },
  root_markers = { ".git" },
  on_attach = lsp_on_attach,
})

vim.lsp.enable({ "pyright", "bashls", "powershell_es" })

-- java
pack.add({
  'https://github.com/mfussenegger/nvim-jdtls',
})

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'java',
  callback = function(args)
    local root_dir = vim.fs.root(args.buf, { 'gradlew', 'mvnw', 'pom.xml', 'build.gradle', 'settings.gradle', '.git' })
    if not root_dir then
      return
    end

    require('jdtls').start_or_attach({
      -- workspace keyed by project root, not cwd (the launcher's default)
      cmd = { 'jdtls', '-data', vim.fn.stdpath('cache') .. '/jdtls/' .. vim.fn.sha256(root_dir):sub(1, 16) },
      root_dir = root_dir,
      init_options = { bundles = {} },
      on_attach = function(_, bufnr)
        local map = function(lhs, rhs, desc)
          vim.keymap.set('n', lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map('gd', vim.lsp.buf.definition, 'Go to definition')
        map('gD', vim.lsp.buf.declaration, 'Go to declaration')
        map('gr', vim.lsp.buf.references, 'Find references')
        map('gi', vim.lsp.buf.implementation, 'Go to implementation')
        map('gy', vim.lsp.buf.type_definition, 'Go to type definition')
        map('gO', vim.lsp.buf.document_symbol, 'Document symbols')
        map('<leader>ws', vim.lsp.buf.workspace_symbol, 'Workspace symbols')
        map('<leader>ci', vim.lsp.buf.incoming_calls, 'Incoming calls')
        map('<leader>co', vim.lsp.buf.outgoing_calls, 'Outgoing calls')
        map('<leader>rn', vim.lsp.buf.rename, 'Rename')
        map('<leader>ca', vim.lsp.buf.code_action, 'Code action')
        map('K', vim.lsp.buf.hover, 'Hover')
        map('<leader>oi', require('jdtls').organize_imports, 'Organize imports')
      end,
    })
  end,
})

