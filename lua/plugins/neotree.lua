return {
  'nvim-neo-tree/neo-tree.nvim',
  branch = 'v3.x',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',
    'nvim-tree/nvim-web-devicons', -- optional, but recommended
  },
  opts = {
    window = {
      width = '20%',
    },
    filesystem = {
      filtered_items = {
        visible = true,
        hide_dotfiles = false,
      },
    },
    lazy = false, -- neo-tree will lazily load itself
    vim.keymap.set('n', '<leader>e', '<Cmd>Neotree toggle<CR>'),
  },
}
