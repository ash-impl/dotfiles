---@param name string picker source
---@param opts? table
local function pick(name, opts)
  return function()
    Snacks.picker[name](opts)
  end
end

return {
  'folke/snacks.nvim',
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    bigfile = { enabled = true },
    dashboard = { enabled = true },
    explorer = { enabled = true },
    indent = { enabled = true },
    input = { enabled = true },
    notifier = { enabled = true, timeout = 3000 },
    picker = { enabled = true },
    quickfile = { enabled = true },
    scope = { enabled = true },
    statuscolumn = { enabled = true },
    words = { enabled = true },
  },
  keys = {
    -- Files and buffers
    { '<leader><leader>', pick 'buffers', desc = 'Buffers' },
    { '<leader>sf', pick 'files', desc = 'Files' },
    { '<leader>sn', pick('files', { cwd = vim.fn.stdpath 'config' }), desc = 'Neovim config files' },
    { '<leader>s.', pick 'recent', desc = 'Recent files' },
    { '<leader>sP', pick 'projects', desc = 'Projects' },
    {
      '\\',
      function()
        Snacks.explorer()
      end,
      desc = 'File explorer',
    },

    -- Grep
    { '<leader>/', pick 'lines', desc = 'Search in buffer' },
    { '<leader>sg', pick 'grep', desc = 'Grep' },
    { '<leader>sw', pick 'grep_word', desc = 'Grep word or selection', mode = { 'n', 'x' } },
    { '<leader>s/', pick 'grep_buffers', desc = 'Grep open buffers' },

    -- Everything else
    { '<leader>ss', pick 'pickers', desc = 'Pickers' },
    { '<leader>sr', pick 'resume', desc = 'Resume last picker' },
    { '<leader>s"', pick 'registers', desc = 'Registers' },
    { '<leader>sa', pick 'autocmds', desc = 'Autocmds' },
    { '<leader>sc', pick 'command_history', desc = 'Command history' },
    { '<leader>sC', pick 'commands', desc = 'Commands' },
    { '<leader>sd', pick 'diagnostics', desc = 'Diagnostics' },
    { '<leader>sD', pick 'diagnostics_buffer', desc = 'Buffer diagnostics' },
    { '<leader>sh', pick 'help', desc = 'Help pages' },
    { '<leader>sH', pick 'highlights', desc = 'Highlights' },
    { '<leader>si', pick 'icons', desc = 'Icons' },
    { '<leader>sj', pick 'jumps', desc = 'Jumps' },
    { '<leader>sk', pick 'keymaps', desc = 'Keymaps' },
    { '<leader>sl', pick 'loclist', desc = 'Location list' },
    { '<leader>sm', pick 'marks', desc = 'Marks' },
    { '<leader>sM', pick 'man', desc = 'Man pages' },
    { '<leader>sp', pick 'lazy', desc = 'Plugin specs' },
    { '<leader>sq', pick 'qflist', desc = 'Quickfix list' },
    { '<leader>su', pick 'undo', desc = 'Undo history' },
    { '<leader>uC', pick 'colorschemes', desc = 'Colorschemes' },
    { '<leader>n', pick 'notifications', desc = 'Notification history' },

    -- Git
    { '<leader>gb', pick 'git_branches', desc = 'Git branches' },
    { '<leader>gl', pick 'git_log', desc = 'Git log' },
    { '<leader>gL', pick 'git_log_line', desc = 'Git log for line' },
    { '<leader>gf', pick 'git_log_file', desc = 'Git log for file' },
    { '<leader>gs', pick 'git_status', desc = 'Git status' },
    { '<leader>gS', pick 'git_stash', desc = 'Git stash' },
    { '<leader>gd', pick 'git_diff', desc = 'Git diff (hunks)' },
    {
      '<leader>gB',
      function()
        Snacks.gitbrowse()
      end,
      desc = 'Open in browser',
      mode = { 'n', 'x' },
    },
    {
      '<leader>gg',
      function()
        Snacks.lazygit()
      end,
      desc = 'Lazygit',
    },

    -- Other
    {
      '<leader>z',
      function()
        Snacks.zen()
      end,
      desc = 'Zen mode',
    },
    {
      '<leader>Z',
      function()
        Snacks.zen.zoom()
      end,
      desc = 'Zoom window',
    },
    {
      '<leader>.',
      function()
        Snacks.scratch()
      end,
      desc = 'Scratch buffer',
    },
    {
      '<leader>S',
      function()
        Snacks.scratch.select()
      end,
      desc = 'Select scratch buffer',
    },
    {
      '<leader>cR',
      function()
        Snacks.rename.rename_file()
      end,
      desc = 'Rename file',
    },
    {
      '<leader>un',
      function()
        Snacks.notifier.hide()
      end,
      desc = 'Dismiss notifications',
    },
    {
      '<C-/>',
      function()
        Snacks.terminal()
      end,
      desc = 'Terminal',
    },
    {
      -- What many terminals send for <C-/>.
      '<C-_>',
      function()
        Snacks.terminal()
      end,
      desc = 'which_key_ignore',
    },
    {
      ']]',
      function()
        Snacks.words.jump(vim.v.count1)
      end,
      desc = 'Next reference',
      mode = { 'n', 't' },
    },
    {
      '[[',
      function()
        Snacks.words.jump(-vim.v.count1)
      end,
      desc = 'Previous reference',
      mode = { 'n', 't' },
    },
    {
      '<leader>N',
      function()
        Snacks.win {
          file = vim.api.nvim_get_runtime_file('doc/news.txt', false)[1],
          width = 0.6,
          height = 0.6,
          wo = { spell = false, wrap = false, signcolumn = 'yes', statuscolumn = ' ', conceallevel = 3 },
        }
      end,
      desc = 'Neovim news',
    },
  },
  init = function()
    vim.api.nvim_create_autocmd('User', {
      pattern = 'VeryLazy',
      callback = function()
        _G.dd = function(...)
          Snacks.debug.inspect(...)
        end
        _G.bt = function()
          Snacks.debug.backtrace()
        end

        Snacks.toggle.option('spell', { name = 'Spelling' }):map '<leader>us'
        Snacks.toggle.option('wrap', { name = 'Wrap' }):map '<leader>uw'
        Snacks.toggle.option('relativenumber', { name = 'Relative Number' }):map '<leader>uL'
        Snacks.toggle.diagnostics():map '<leader>ud'
        Snacks.toggle.line_number():map '<leader>ul'
        Snacks.toggle.option('conceallevel', { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 }):map '<leader>uc'
        Snacks.toggle.treesitter():map '<leader>uT'
        Snacks.toggle.option('background', { off = 'light', on = 'dark', name = 'Dark Background' }):map '<leader>ub'
        Snacks.toggle.inlay_hints():map '<leader>uh'
        Snacks.toggle.indent():map '<leader>ug'
        Snacks.toggle.dim():map '<leader>uD'
      end,
    })
  end,
}
