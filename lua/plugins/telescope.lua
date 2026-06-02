return {
    'nvim-telescope/telescope.nvim', version = '*',
    opts = {
      defaults = {
        file_ignore_patterns = {
          'node_modules'
        }
      }
    },
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    }
}
