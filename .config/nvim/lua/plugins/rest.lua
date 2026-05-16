return {
	"rest-nvim/rest.nvim",
	lazy = true,
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		-- ensure the `http` parser is installed by Treesitter
		opts = function(_, opts)
			opts.ensure_installed = opts.ensure_installed or {}
			table.insert(opts.ensure_installed, "http")
		end,
		{ "vhyrro/luarocks.nvim", opts = {} },
	},
	build = ":Rocks install rest.nvim",
	-- Optionally lazy-load on HTTP filetype or specific commands/keys
	ft = "http",
	keys = {
		{ "<leader>rr", "<cmd>Rest run<cr>", desc = "Run REST request" },
		{ "<leader>res", "<cmd>Rest env select<cr>", desc = "Select REST env" },
	},
}
