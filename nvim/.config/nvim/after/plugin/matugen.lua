-- Load dynamic matugen colors if generated, and live-reload on SIGUSR1
local matugen_path = vim.fn.expand '~/.cache/matugen/nvim-colors.lua'

local function apply_matugen()
  if vim.fn.filereadable(matugen_path) == 1 then
    local ok, err = pcall(dofile, matugen_path)
    if not ok then
      vim.notify('matugen colorscheme error: ' .. tostring(err), vim.log.levels.WARN)
    end
  end
end

apply_matugen()

vim.api.nvim_create_autocmd('Signal', {
  pattern = 'SIGUSR1',
  group = vim.api.nvim_create_augroup('matugen-reload', { clear = true }),
  callback = function()
    vim.schedule(apply_matugen)
  end,
})
