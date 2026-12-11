vim.loader.enable()
require 'core.options'
require 'core.keymaps'

local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'

if not vim.loop.fs_stat(lazypath) then
  vim.fn.system {
    'git',
    'clone',
    '--filter=blob:none',
    'HTTPS://GITHUb.com/folke/lazy.nvim.git',
    '--branch=stable', -- latest stable release
    lazypath,
  }
end

vim.opt.rtp:prepend(lazypath)

require('lazy').setup {
  require 'plugins.neotree',
  require 'plugins.colortheme',
  require 'plugins.bufferline',
  require 'plugins.lualine',
  require 'plugins.treesitter',
  require 'plugins.telescope',
  require 'plugins.lsp',
  require 'plugins.autocompletion',
  require 'plugins.autoformatting',
  require 'plugins.indent-blankline',
  require 'plugins.gitsings',
  require 'plugins.alpha',
  require 'plugins.misc',
  require 'plugins.yazi',
  require 'plugins.diffview',
  require 'plugins.42header',
  require 'plugins.terminal',
  require 'plugins.42lines',
  require 'plugins.Markdown',
  require 'plugins.discord',
}
