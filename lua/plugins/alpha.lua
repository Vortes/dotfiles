return {
  'goolord/alpha-nvim',
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },

  config = function()
    local alpha = require 'alpha'
    local dashboard = require 'alpha.themes.dashboard'

    dashboard.section.header.val = {
      '                                                                                   ',
      '                                                                                   ',
      '                       *((##*                                                      ',
      '                   /###%%#%&&&%,                           .%((//(/.              ',
      '                   #%%&&&&@@@@@@@*                        #%#&%@&%%##%%            ',
      '                  &&&@@@@@@@@@@@@@   .**(/(,*,/,*,       &@@@@@@@@@&&%%%*          ',
      '                  @@@@@@@@@@&@*                         %@@@@@@@@@@@@&&&&          ',
      '                   @@@@%/,               ,                 /@&%@@@@@@@&&&*         ',
      '                    &@,                 .                      /%@@@@@@@&.         ',
      '                 .(..                  ,                         *#@@@@@#          ',
      '               .(                                                 .@@@@*           ',
      '               #                                                    (              ',
      '              ,             *%@%             .@@@@&*                 ,             ',
      '           *            /@@@@@@&            @@@@@@@@&                .*           ',
      '           ,            @@@@@@@@,   ...  .   .@@@@@@@@@                 /          ',
      '           /           @@@@@@/                  *&@@@@@&                           ',
      '          /           ,@&@@@.    %@@@@@@@@@,     .#@@@&&                 ,         ',
      '          #            (%%%/    *@@@@@@@@@%*      *&%#(*                 /         ',
      '          *        .     .           /                   , .,.                     ',
      '           .                /                     *                      *         ',
      '           *                #.    ./%,%/.      ,%                       /..        ',
      '           .,                                                        ,,*  *        ',
      '             %*                                 (%%#%%(,          *&*..    ,       ',
      '            ,/**#@%,**         ........ ...    #&&&@&&&%%%&(,#@@@@@&##%(%%#,,.     ',
      '           .%@@@@@@@@@@@@@@@@@@@@@@@&@@@@@@@@@(@@@@@@&&@@%&%%&&&#@@@@@@@@&&&%(,    ',
      '           (%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@.@@@@@@@@@@@@@@@&&%&@%&@@@@@@@@@%#,   ',
      '         *&@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@/@@@@@@@@@@@@@@@@@@@@&%&&*&@@@@@@&&#.  ',
      '         &@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@/@@@@@@@@@@@@@@@@@@@@@&@@@&&(@@@@@@&%* ',
      '       .#@@@@@@@@@@@@@@@@@@@@@@@@@@@&@@@%@@@(@@@@@@@@@@@@@@@@@@@@@@@@@&@@@@##@@@@#.',
      '       /@@@@@@@@@@@%%&%@&##%&#%/(@(&#%%###%&%@/@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@&/',
      '      @@@@@@@@@@%((/((**,.,,,,*,,.,*.*.,*,,,,.. @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@/',
      '     .@@@@@@@@@/.*   .                           @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@(',
    }
    -- Add MRU (Most Recently Used) section with keybindings
    local mru = require('alpha.themes.theta').config.layout[4]
    mru.val = {
      { type = 'text',    val = 'Recent files', opts = { hl = 'SpecialComment', shrink_margin = false, position = 'center' } },
      { type = 'padding', val = 1 },
      {
        type = 'group',
        val = function()
          return { require('alpha.themes.theta').mru(0, vim.fn.getcwd(), 9) }
        end,
        opts = { shrink_margin = false },
      },
    }

    dashboard.config.layout = {
      { type = 'padding', val = 2 },
      dashboard.section.header,
      { type = 'padding', val = 2 },
      mru,
      dashboard.section.footer,
    }

    alpha.setup(dashboard.config)
  end,
}
