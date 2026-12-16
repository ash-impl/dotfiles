local harpoon_keys = {
  {
    '<leader>a',
    function()
      require('harpoon'):list():add()
    end,
    desc = 'Harpoon add file',
  },
  {
    '<leader>ha',
    function()
      local harpoon = require 'harpoon'
      harpoon.ui:toggle_quick_menu(harpoon:list())
    end,
    desc = 'Harpoon menu',
  },
}
for i = 1, 10 do
  table.insert(harpoon_keys, {
    '<leader>' .. (i % 10),
    function()
      require('harpoon'):list():select(i)
    end,
    desc = 'Harpoon select ' .. i,
  })
end

return {
  { 'NMAC427/guess-indent.nvim', event = { 'BufReadPost', 'BufNewFile' }, opts = {} },
  {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {
      delay = 0,
      spec = {
        { '<leader>c', group = 'Code', mode = { 'n', 'x' } },
        { '<leader>g', group = 'Git' },
        { '<leader>h', group = 'Git hunk', mode = { 'n', 'x' } },
        { '<leader>s', group = 'Search' },
        { '<leader>t', group = 'Toggle' },
        { '<leader>u', group = 'UI' },
        { '<leader>x', group = 'Trouble' },
      },
    },
  },
  {
    'nvim-mini/mini.nvim',
    lazy = false,
    config = function()
      require('mini.icons').setup()
      MiniIcons.mock_nvim_web_devicons()
      require('mini.ai').setup { n_lines = 500 }
      require('mini.surround').setup()
      local statusline = require 'mini.statusline'
      statusline.setup()
      statusline.section_location = function()
        return '%2l:%-2v'
      end
    end,
  },
  {
    'folke/flash.nvim',
    event = 'VeryLazy',
    opts = {},
    keys = {
      {
        '<leader>ses',
        function()
          require('flash').jump()
        end,
        desc = 'Flash',
      },
      {
        '<leader>seS',
        function()
          require('flash').treesitter()
        end,
        desc = 'Flash treesitter',
      },
      {
        '<leader>ser',
        function()
          require('flash').treesitter_search()
        end,
        desc = 'Flash treesitter search',
      },
    },
  },
  {
    'ThePrimeagen/harpoon',
    branch = 'harpoon2',
    dependencies = { 'nvim-lua/plenary.nvim' },
    keys = harpoon_keys,
    config = function()
      require('harpoon'):setup()
    end,
  },
  {
    'folke/todo-comments.nvim',
    event = 'VimEnter',
    dependencies = { 'nvim-lua/plenary.nvim' },
    opts = { signs = false },
    keys = {
      {
        ']t',
        function()
          require('todo-comments').jump_next()
        end,
        desc = 'Next todo comment',
      },
      {
        '[t',
        function()
          require('todo-comments').jump_prev()
        end,
        desc = 'Previous todo comment',
      },
    },
  },
  {
    'folke/trouble.nvim',
    cmd = 'Trouble',
    opts = {},
    keys = {
      { '<leader>xx', '<cmd>Trouble diagnostics toggle<CR>', desc = 'Diagnostics (Trouble)' },
      { '<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<CR>', desc = 'Buffer diagnostics (Trouble)' },
      { '<leader>cs', '<cmd>Trouble symbols toggle focus=false<CR>', desc = 'Symbols (Trouble)' },
      { '<leader>cl', '<cmd>Trouble lsp toggle focus=false win.position=right<CR>', desc = 'LSP definitions/references (Trouble)' },
      { '<leader>xL', '<cmd>Trouble loclist toggle<CR>', desc = 'Location list (Trouble)' },
      { '<leader>xQ', '<cmd>Trouble qflist toggle<CR>', desc = 'Quickfix list (Trouble)' },
    },
  },
}
