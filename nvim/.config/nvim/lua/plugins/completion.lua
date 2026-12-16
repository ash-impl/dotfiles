return {
  {
    'saghen/blink.cmp',
    version = '1.*',
    dependencies = {
      {
        'L3MON4D3/LuaSnip',
        -- v2.5.0, the latest tag, still calls the deprecated vim.F.if_nil.
        -- Go back to '2.*' after the next release.
        version = false,
        build = (vim.fn.has 'win32' == 0 and vim.fn.executable 'make' == 1) and 'make install_jsregexp' or nil,
        dependencies = {
          {
            'rafamadriz/friendly-snippets',
            config = function()
              require('luasnip.loaders.from_vscode').lazy_load()
            end,
          },
        },
        opts = {},
      },
      'folke/lazydev.nvim',
    },
    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
      keymap = { preset = 'default' },
      completion = {
        documentation = { auto_show = true, auto_show_delay_ms = 500 },
      },
      sources = {
        default = { 'lsp', 'path', 'snippets', 'lazydev' },
        providers = {
          lazydev = { module = 'lazydev.integrations.blink', score_offset = 100 },
        },
      },
      snippets = { preset = 'luasnip' },
      signature = { enabled = true },
    },
  },
  {
    'nvim-svelte/nvim-svelte-snippets',
    dependencies = 'L3MON4D3/LuaSnip',
    opts = {},
  },
  { 'windwp/nvim-autopairs', event = 'InsertEnter', opts = {} },
}
