return {
  'TheLeoP/powershell.nvim',
  -- Windows only. `cond` (not `enabled`) keeps lazy from dropping it from the
  -- shared lockfile when it runs on Linux.
  cond = vim.fn.has 'win32' == 1,
  ft = 'ps1',
  ---@type powershell.user_config
  opts = {
    -- Prefer PowerShell 7, fall back to the Windows PowerShell 5.1 that ships with Windows.
    shell = vim.fn.executable 'pwsh' == 1 and 'pwsh' or 'powershell',
    bundle_path = vim.fn.stdpath 'data' .. '/mason/packages/powershell-editor-services',
  },
}
