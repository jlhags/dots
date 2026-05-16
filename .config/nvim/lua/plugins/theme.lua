return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		enabled = true,
		priority = 1000,
		config = function()
			require("tokyonight").setup({
				style = "moon",
				enabled = false,
				transparent = true,
				on_colors = function(colors)
					colors.bg = "#101219"
					colors.bg_float = "#1A1B26"
				end,
			})

			if not vim.g.is_vscode then
				vim.cmd.colorscheme("tokyonight-storm")
			end
		end,
	},
	{
		"rose-pine/neovim",
		name = "rose-pine",
		priority = 1000,
		lazy = false,
		enabled = false,
		config = function()
			require("rose-pine").setup({
				styles = {
					transparency = true,
				},
			})
			vim.cmd.colorscheme("rose-pine")
		end,
	},
	{
		"eldritch-theme/eldritch.nvim",
		enabled = false,
		priority = 1000,
		opts = {},
	},
}
