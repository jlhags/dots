return {
	"j-hui/fidget.nvim",
	enabled = not vim.g.is_vscode,
	opts = function()
		local fidget = require("fidget")
		vim.notify = fidget.notify
		return {
			notification = {
				window = {
					winblend = 0,
				},
			},
		}
	end,
}
