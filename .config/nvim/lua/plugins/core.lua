return {
  {
    'williamboman/mason.nvim',
    config = true,
    event = 'VeryLazy',
  },

  {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    opts = {
      sign_priority = 100,

      signs = {
        add = { text = '┃' },
        change = { text = '┃' },
        changedelete = { text = '◢' },
        delete = { text = '◢' },
        topdelete = { text = '◥' },
        untracked = { text = '┋' },
      },

      signs_staged = {
        add = { text = '┃' },
        change = { text = '┃' },
        changedelete = { text = '◢' },
        delete = { text = '◢' },
        topdelete = { text = '◥' },
        untracked = { text = '┋' },
      },
    },
  },

  {
    'AndrewRadev/splitjoin.vim',
    init = function()
      vim.g.splitjoin_join_mapping = ''
      vim.g.splitjoin_ruby_hanging_args = 0
      vim.g.splitjoin_split_mapping = ''
    end,
  },

  {
    url = 'https://codeberg.org/andyg/leap.nvim',
    event = 'VeryLazy',
  },

  {
    'nvim-zh/colorful-winsep.nvim',
    config = true,
    event = 'WinLeave',
  },

  {
    'stevearc/oil.nvim',
    config = true,
    opts = {
      use_default_keymaps = false,
      keymaps = {
        ['<CR>'] = 'actions.select',
      },
      view_options = {
        show_hidden = true,
      },
    },
  },

  {
    'akinsho/git-conflict.nvim',
    config = true,
    event = 'VeryLazy',
  },

  {
    'b0o/SchemaStore.nvim',
    lazy = true,
  },

  {
    'echasnovski/mini.pairs',
    config = true,
    event = 'InsertEnter',
  },

  {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = {
      'nvim-treesitter/nvim-treesitter',
      'nvim-tree/nvim-web-devicons',
    },
    opts = {
      completions = { lsp = { enabled = true } },
    },
  },

  {
    'christoomey/vim-tmux-navigator',
    event = 'VeryLazy',
    enabled = vim.env.TMUX ~= nil and vim.env.TMUX ~= '',
  },

  {
    'baggiponte/rex-navigator.nvim',
    event = 'VeryLazy',
    main = 'rex-navigator',
    config = function()
      if
        (vim.env.REX_SESSION or '') == '' and (vim.env.REX_BLOCK or '') ~= ''
      then
        vim.env.REX_SESSION = vim.env.REX_BLOCK
      end

      require('rex-navigator').setup()
    end,
  },

  { 'AndrewRadev/switch.vim', event = 'VeryLazy' },
  { 'c-brenn/phoenix.vim', event = 'VeryLazy' },
  { 'elixir-editors/vim-elixir', event = 'VeryLazy' },
  { 'kchmck/vim-coffee-script', event = 'VeryLazy' },
  { 'machakann/vim-highlightedyank', event = 'VeryLazy' },
  { 'mfussenegger/nvim-ansible' },
  { 'mracos/mermaid.vim', event = 'VeryLazy' },
  { 'rust-lang/rust.vim', event = 'VeryLazy' },
  { 'tmux-plugins/vim-tmux', event = 'VeryLazy' },
  { 'tpope/vim-abolish' },
  { 'tpope/vim-apathy', event = 'VeryLazy' },
  { 'tpope/vim-bundler', event = 'VeryLazy' },
  { 'tpope/vim-commentary', event = 'VeryLazy' },
  { 'tpope/vim-endwise', event = 'VeryLazy' },
  { 'tpope/vim-fugitive', event = 'VeryLazy' },
  { 'tpope/vim-git', event = 'VeryLazy' },
  { 'tpope/vim-rake', event = 'VeryLazy' },
  { 'tpope/vim-repeat', event = 'VeryLazy' },
  { 'tpope/vim-rhubarb', event = 'VeryLazy' },
  { 'tpope/vim-sleuth' },
  { 'tpope/vim-speeddating', event = 'VeryLazy' },
  { 'tpope/vim-surround', event = 'VeryLazy' },
  { 'tpope/vim-unimpaired', event = 'VeryLazy' },
  { 'udalov/kotlin-vim' },
  { 'windwp/nvim-ts-autotag', event = 'VeryLazy' },
}
