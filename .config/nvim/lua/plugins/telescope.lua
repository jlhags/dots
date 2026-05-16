-- Minimal Telescope config kept for extensions compatibility
-- Most functionality migrated to Snacks picker (see snacks.lua)
return {
	{
		"nvim-telescope/telescope-ui-select.nvim",
	},
	{
		"nvim-telescope/telescope.nvim",
		lazy = true,
		cmd = "Telescope",
		dependencies = { "nvim-lua/plenary.nvim", { "nvim-telescope/telescope-fzf-native.nvim", build = "make" } },
		opts = {
			pickers = {
				find_files = {
					hidden = false,
				},
			},
			extensions = {
				fzf = {},
			},
		},
		config = function(_, opts)
			require("telescope").setup(opts)
			require("telescope").load_extension("ui-select")
			-- Note: Most Telescope keybindings have been migrated to Snacks picker
			-- Only keeping minimal config for TodoTelescope and other extensions
		end,
	},
}
