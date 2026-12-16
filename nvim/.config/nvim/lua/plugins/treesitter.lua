return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    local ts = require 'nvim-treesitter'
    ts.install {
      'bash',
      'c',
      'diff',
      'go',
      'html',
      'javascript',
      'json',
      'lua',
      'luadoc',
      'markdown',
      'markdown_inline',
      'query',
      'rust',
      'svelte',
      'tsx',
      'typescript',
      'vim',
      'vimdoc',
    }

    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('config-treesitter', { clear = true }),
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang then
          return
        end
        local function enable()
          if vim.api.nvim_buf_is_valid(args.buf) and pcall(vim.treesitter.start, args.buf, lang) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end
        if vim.treesitter.language.add(lang) then
          enable()
        elseif vim.tbl_contains(ts.get_available(), lang) then
          -- Install missing parsers on first use.
          ts.install(lang):await(function()
            vim.schedule(enable)
          end)
        end
      end,
    })
  end,
}
