local servers = {
  clangd = {},
  gopls = {
    settings = {
      gopls = {
        staticcheck = true,
        gofumpt = true,
      },
    },
  },
  jsonls = {},
  lua_ls = {
    settings = {
      Lua = {
        completion = { callSnippet = 'Replace' },
        diagnostics = { disable = { 'missing-fields' } },
      },
    },
  },
  pylsp = {
    settings = {
      pylsp = {
        plugins = {
          pycodestyle = { enabled = false },
          pyflakes = { enabled = false },
          mccabe = { enabled = false },
          pylint = { enabled = true },
        },
      },
    },
  },
  svelte = {},
  ts_ls = {},
}

return {
  {
    'folke/lazydev.nvim',
    ft = 'lua',
    opts = {
      library = {
        { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
      },
    },
  },
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      { 'mason-org/mason.nvim', opts = {} },
      'mason-org/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',
      { 'j-hui/fidget.nvim', opts = {} },
      -- Loaded first so its capabilities reach every server.
      'saghen/blink.cmp',
    },
    config = function()
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('config-lsp-attach', { clear = true }),
        callback = function(event)
          local function map(keys, func, desc)
            vim.keymap.set('n', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
          end
          -- grn, gra and the rest of the gr* defaults come from Neovim; these
          -- swap the list-based ones for pickers.
          map('gd', Snacks.picker.lsp_definitions, 'Goto definition')
          map('grD', Snacks.picker.lsp_declarations, 'Goto declaration')
          map('grr', Snacks.picker.lsp_references, 'References')
          map('gri', Snacks.picker.lsp_implementations, 'Goto implementation')
          map('grt', Snacks.picker.lsp_type_definitions, 'Goto type definition')
          map('gO', Snacks.picker.lsp_symbols, 'Document symbols')
          map('gW', Snacks.picker.lsp_workspace_symbols, 'Workspace symbols')
        end,
      })

      for name, server in pairs(servers) do
        vim.lsp.config(name, server)
      end

      -- Install through Mason only what the system doesn't already provide,
      -- so NixOS can supply its own binaries.
      local ensure_installed = vim.tbl_filter(function(name)
        local cmd = vim.lsp.config[name] and vim.lsp.config[name].cmd
        return type(cmd) ~= 'table' or vim.fn.executable(cmd[1]) == 0
      end, vim.tbl_keys(servers))
      table.insert(ensure_installed, 'stylua')
      if vim.fn.executable 'prettier' == 0 then
        table.insert(ensure_installed, 'prettier')
      end
      if vim.fn.has 'win32' == 1 then
        table.insert(ensure_installed, 'powershell-editor-services')
      end

      require('mason-lspconfig').setup { automatic_enable = false }
      require('mason-tool-installer').setup { ensure_installed = ensure_installed }
      vim.lsp.enable(vim.tbl_keys(servers))
    end,
  },
}
