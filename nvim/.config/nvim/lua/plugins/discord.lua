return {
  {
    'vyfor/cord.nvim',
    build = ':Cord update',
    opts = {
      -- Global coding timer
      extensions = {
        persistent_timer = {
          scope = 'global',
          mode = 'active',
          save_on = { 'exit', 'focus_change', 'periodic' },
          save_interval = 30,
        },
      },

      -- Privacy + funny activity descriptions
      text = {
        default = 'Working in Neovim',

        workspace = 'Working on a project',
        editing = function(opts)
          local quotes = {
            c = 'Crying while writing C',
            lua = 'Configuring Neovim',
            python = 'helloworld("print")',
            sh = 'i use shell btw',
            bash = 'i use shell btw',
          }

          return quotes[opts.filetype] or 'Writing code'
        end,

        viewing = 'Reading code',
        terminal = 'Fighting the terminal',
        docs = 'Reading documentation',
        vcs = 'Committing my mistakes',
        diagnostics = 'Fixing my own mistakes',
        test = 'Breaking things on purpose',
        debug = 'Looking for my mistakes',
        file_browser = 'Browsing files',
        plugin_manager = 'Managing Neovim plugins',
        lsp = 'Asking LSP for help',
        notes = 'Taking notes',
        games = 'Playing a game',
        dashboard = 'Deciding what to do',
      },
    },
  },
}
