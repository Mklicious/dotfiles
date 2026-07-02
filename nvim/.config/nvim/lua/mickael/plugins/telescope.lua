return {
    'nvim-telescope/telescope.nvim', version = '0.2.*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    "nvim-tree/nvim-web-devicons",
    },
    config = function()
      local telescope = require('telescope')
      local builtin = require('telescope.builtin')
      telescope.setup({
        defaults = {
          file_ignore_patterns = {},   -- n’ignore rien par défaut
          hidden = true,               -- montre fichiers cachés (.env, etc.)
        },
        pickers = {
          find_files = {
            hidden = true,             -- important pour Nx (apps/.cache, libs, etc.)
            no_ignore = false,         -- si tu veux voir les fichiers ignorés -> passe à true
          }
        },
        extensions = {
          fzf = {
            fuzzy = true,
            override_generic_sorter = true,
            override_file_sorter = true,
            case_mode = "smart_case",
          },
        }
      })

      vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = 'Telescope find files' })
      vim.keymap.set('n', '<leader>sF',
        function()
          builtin.find_files({ hidden = true, no_ignore = true })
        end,
      { desc = 'Telescope find  all files' })
      vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = 'Telescope live grep' })

      vim.keymap.set('n', '<leader>sG',
        function()
          builtin.live_grep({
            additional_args = function()
              return { "--no-ignore", "--hidden", "--follow" }
            end})
        end,
      { desc = 'Telescope live grep all files' })
      vim.keymap.set('n', '<leader> ', builtin.buffers, { desc = 'Telescope buffers' })
      vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

      -- Nest
      -- Recherche dans /apps uniquement
      vim.keymap.set('n', '<leader>sa', function()
        builtin.find_files({ cwd = "apps", hidden = true })
      end, { desc = 'Find files in apps/' })

      -- Recherche dans /libs uniquement
      vim.keymap.set('n', '<leader>sl', function()
        builtin.find_files({ cwd = "libs", hidden = true })
      end, { desc = 'Find files in libs/' })

      -- Grep dans apps/*
      vim.keymap.set('n', '<leader>sgA', function()
        builtin.live_grep({
          cwd = "apps",
          additional_args = function()
            return { "--hidden", "--follow" }
          end
        })
      end, { desc = 'Live grep in apps/' })

      -- Grep dans libs/*
      vim.keymap.set('n', '<leader>sgL', function()
        builtin.live_grep({
          cwd = "libs",
          additional_args = function()
            return { "--hidden", "--follow" }
          end
        })
      end, { desc = 'Live grep in libs/' })
    end,
}
