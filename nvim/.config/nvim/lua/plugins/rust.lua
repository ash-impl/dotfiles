return {
  {
    'mrcjkb/rustaceanvim',
    version = '^9',
    -- rustaceanvim loads itself on Rust files.
    lazy = false,
    init = function()
      -- codelldb is picked up from PATH or Mason.
      vim.g.rustaceanvim = {
        server = {
          default_settings = {
            ['rust-analyzer'] = {
              cargo = { allFeatures = true },
              imports = {
                granularity = { group = 'module' },
                prefix = 'self',
              },
            },
          },
        },
      }
    end,
  },
  { 'rust-lang/rust.vim', ft = 'rust' },
  {
    'saecki/crates.nvim',
    event = 'BufRead Cargo.toml',
    opts = {
      completion = { cmd = { enabled = true } },
      lsp = { enabled = true, actions = true, completion = true, hover = true },
    },
  },
}
