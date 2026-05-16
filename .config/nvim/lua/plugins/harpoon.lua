return {

	"ThePrimeagen/harpoon",
	enabled = true,
	branch = "harpoon2",
	dependencies = {
		"nvim-lua/plenary.nvim",
	},

	-- ----------------------------------------------------------------------- }}}
	-- {{{ Define events to load Harpoon.

	keys = function()
		local harpoon = require("harpoon")

		return {
			-- Harpoon marked files 1 through 4
			{
				"<leader>h1",
				function()
					harpoon:list():select(1)
				end,
				desc = "Harpoon buffer 1",
			},
			{
				"<leader>h2",
				function()
					harpoon:list():select(2)
				end,
				desc = "Harpoon buffer 2",
			},
			{
				"<leader>h3",
				function()
					harpoon:list():select(3)
				end,
				desc = "Harpoon buffer 3",
			},
			{
				"<leader>h4",
				function()
					harpoon:list():select(4)
				end,
				desc = "Harpoon buffer 4",
			},

			-- Harpoon user interface.
			{
				"<leader>hl",
				function()
					harpoon.ui:toggle_quick_menu(harpoon:list())
				end,
				desc = "Harpoon Toggle Menu",
			},
			{
				"<leader>ha",
				function()
					harpoon:list():add()
				end,
				desc = "Harpoon add file",
			},

			-- Use native Harpoon UI (same as <leader>hl)
			{
				"<leader>hh",
				function()
					harpoon.ui:toggle_quick_menu(harpoon:list())
				end,
				desc = "Open Harpoon window",
			},
		}
	end,

	-- ----------------------------------------------------------------------- }}}
	-- {{{ Use Harpoon defaults or my customizations.

	opts = function(_, opts)
		opts.settings = {
			save_on_toggle = false,
			sync_on_ui_close = false,
			save_on_change = true,
			enter_on_sendcmd = false,
			tmux_autoclose_windows = false,
			excluded_filetypes = { "harpoon", "alpha", "dashboard", "gitcommit" },
			mark_branch = false,
			key = function()
				return vim.loop.cwd()
			end,
		}
	end,

	-- ----------------------------------------------------------------------- }}}
	-- {{{ Configure Harpoon.

	config = function(_, opts)
		require("harpoon").setup(opts)
	end,

	-- ----------------------------------------------------------------------- }}}
}
