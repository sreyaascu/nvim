-- This file can be loaded by calling `lua require('plugins')` from your init.vim

-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
  -- Packer can manage itself

  use 'wbthomason/packer.nvim'
  use {
	  'nvim-telescope/telescope.nvim', tag = '0.1.8',
	  -- or                            , branch = '0.1.x',
	  requires = { {'nvim-lua/plenary.nvim'} }
  }
use {
    'rose-pine/neovim',
    as = 'rose-pine',
    config = function()
        require("rose-pine").setup({
            variant = "auto", -- auto, main, moon, or dawn
            dark_variant = "main", -- main, moon, or dawn
            dim_inactive_windows = false, -- dims inactive windows
            extend_background_behind_borders = true,

            enable = {
                terminal = true,
                legacy_highlights = true,
                migrations = true,
            },

            styles = {
                bold = true,
                italic = false, -- Disable italics completely
                transparency = false,
            },
        })

        vim.cmd("colorscheme rose-pine")
    end
}
use("sphamba/smear-cursor.nvim")
use { 'nvim-telescope/telescope-fzf-native.nvim', run = 'make' }
use ('ThePrimeagen/vim-be-good')
use('ThePrimeagen/harpoon')
use {
	"nvim-treesitter/nvim-treesitter",
	run = ":TSUpdate",
	branch = "master",
}
use('mbbill/undotree')
use('tpope/vim-fugitive')
use ('mfussenegger/nvim-jdtls')
--use({
 -- 'plasticboy/vim-markdown',
  --requires = { 'godlygeek/tabular' },
--})
--use {
    --"github/copilot.vim"
--}

--use {
 -- "sphamba/smear-cursor.nvim",
  --config = function()
   -- require("smear_cursor").setup({
    --  cursor_color = "#ffffff",

     -- stiffness = 0.8,
      --trailing_stiffness = 0.6,
      --stiffness_insert_mode = 0.7,
      --trailing_stiffness_insert_mode = 0.7,
      --damping = 0.95,
      --damping_insert_mode = 0.95,
      --distance_stop_animating = 0.5,
    --})
  --end,
--}
use {
    "numToStr/Comment.nvim",
    opts = {},
}

use { "scottmckendry/cyberdream.nvim" }
use {
	'VonHeikemen/lsp-zero.nvim',
	requires = {
		-- LSP Support
		{'neovim/nvim-lspconfig'},
		{'williamboman/mason.nvim'},
		{'williamboman/mason-lspconfig.nvim'},

		-- Autocompletion
		{'hrsh7th/nvim-cmp'},
		{'hrsh7th/cmp-buffer'},
		{'hrsh7th/cmp-path'},
		{'saadparwaiz1/cmp_luasnip'},
		{'hrsh7th/cmp-nvim-lsp'},
		{'hrsh7th/cmp-nvim-lua'},

		-- Snippets
		{'L3MON4D3/LuaSnip'},
		{'rafamadriz/friendly-snippets'},
	}
}
use {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
        require("nvim-autopairs").setup {}
    end
}
end)
