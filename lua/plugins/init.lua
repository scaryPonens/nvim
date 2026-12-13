return {
	{
		"stevearc/conform.nvim",
		-- event = 'BufWritePre', -- uncomment for format on save
		opts = require "configs.conform",
	},

	-- These are some examples, uncomment them if you want to see them work!
	{
		"neovim/nvim-lspconfig",
		config = function()
			require "configs.lspconfig"
		end,
	},
	{
		'stevearc/oil.nvim',
		---@module 'oil'
		---@type oil.SetupOpts
		opts = {},
		-- Optional dependencies
		dependencies = { { "nvim-mini/mini.icons", opts = {} } },
		-- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
		-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
		config = function()
			require("oil").setup {
				default_file_explorer = true,
				columns = { "icon" },
				delete_to_trash = true,
				view_options = {
					show_hidden = true,
				},
				-- open parent dir in current window.
				vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" }),

				-- open parent directory floating window.
				vim.keymap.set("n", "<space>-", require("oil").toggle_float)
			}
		end,
		lazy = false,
	},
	{
		"ellisonleao/glow.nvim",
		config = true,
		cmd = "Glow",
		ft = "markdown", -- optional: lazy load on markdown files
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-mini/mini.icons",
		},
		---@module 'render-markdown'
		---@type render.md.UserConfig
		opts = {},
		ft = { "markdown" },
	},
	{
		"delphinus/md-render.nvim",
		version = "*",
		dependencies = {
			{ "nvim-tree/nvim-web-devicons", version = "*" }, -- optional: file type icons in code blocks
			{ "delphinus/budoux.lua", version = "*" }, -- optional: CJK phrase-level line breaking
		},
		keys = {
			{ "<leader>mp", "<Plug>(md-render-preview)",     desc = "Markdown preview (toggle)" },
			{ "<leader>mt", "<Plug>(md-render-preview-tab)", desc = "Markdown preview in tab (toggle)" },
			{ "<leader>md", "<Plug>(md-render-demo)",        desc = "Markdown render demo" },
		},
	},
  {
    "rust-lang/rust.vim",
    ft = "rust",
    init = function()
      vim.g.rustfmt_autosave = 1
    end,
  },
  {
    "goolord/alpha-nvim",
    dependencies = { "nvim-mini/mini.icons" },
    lazy = false,
    config = function()
      require "configs.alpha"
    end,
  },
  {
    "karb94/neoscroll.nvim",
    opts = {},
  },
	-- test new blink

	-- {
		-- 	"nvim-treesitter/nvim-treesitter",
		-- 	opts = {
			-- 		ensure_installed = {
				-- 			"vim", "lua", "vimdoc",
				--      "html", "css"
				-- 		},
				-- 	},
				-- },
      }
