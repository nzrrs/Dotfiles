return {
  {
    'iamcco/markdown-preview.nvim',
    ft = { 'markdown' },
    build = 'cd app && npx --yes yarn install',
    init = function()
      vim.g.mkdp_auto_start = 0
    end,
  },
}
