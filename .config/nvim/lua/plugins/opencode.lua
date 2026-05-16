return {
	"NickvanDyke/opencode.nvim",
	event = "VeryLazy",
	dependencies = {
		-- Recommended for `ask()` and `select()`.
		-- Required for `snacks` provider.
		---@module 'snacks' <- Loads `snacks.nvim` types for configuration intellisense.
		"folke/snacks.nvim",
	},
	config = function()
		---@type opencode.Opts
		vim.g.opencode_opts = {
			provider = {
				enabled = "snacks",
				snacks = {
					terminal = {
						win = {
							width = 0.3,
							height = 0.3,
						},
					},
				},
			},
		}
	end,
	keys = {
		{
			"<leader>ot",
			function()
				require("opencode").toggle()
			end,
			desc = "Toggle",
		},
		{
			"<leader>oA",
			function()
				require("opencode").ask()
			end,
			desc = "Ask",
		},
		{
			"<leader>oa",
			function()
				require("opencode").ask("@this: ")
			end,
			desc = "Ask about this",
			mode = "n",
		},
		{
			"<leader>oa",
			function()
				require("opencode").ask("@this: ")
			end,
			desc = "Ask about selection",
			mode = "v",
		},
		{
			"<leader>o+",
			function()
				require("opencode").prompt("@buffer")
			end,
			desc = "Add buffer to prompt",
			mode = "n",
		},
		{
			"<leader>o+",
			function()
				require("opencode").prompt("@this")
			end,
			desc = "Add selection to prompt",
			mode = "v",
		},
		{
			"<leader>on",
			function()
				require("opencode").command("session.new")
			end,
			desc = "New session",
		},
		{
			"<S-C-u>",
			function()
				require("opencode").command("session.half.page.up")
			end,
			desc = "Messages half page up",
		},
		{
			"<S-C-d>",
			function()
				require("opencode").command("session.half.page.down")
			end,
			desc = "Messages half page down",
		},
		{
			"<leader>os",
			function()
				require("opencode").select()
			end,
			desc = "Select prompt",
			mode = { "n", "v" },
		},
		{
			"<leader>oe",
			function()
				require("opencode").prompt("Explain @this and its context")
			end,
			desc = "Explain this code",
		},
	},
	init = function()
		vim.opt.autoread = true
	end,
}
