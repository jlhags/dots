return {
	"nvim-lualine/lualine.nvim",
	event = "VeryLazy",
	enabled = not vim.g.is_vscode,
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		options = {
			component_separators = { left = "|", right = "|" },
			section_separators = { left = "", right = "" },
		},
		sections = {
			lualine_x = {
				"rest",
				-- {
				-- 	function()
				-- 		return " "
				-- 	end,
				-- 	color = function()
				-- 		local status = require("sidekick.status").get()
				-- 		if status then
				-- 			return status.kind == "Error" and "DiagnosticError"
				-- 				or status.busy and "DiagnosticWarn"
				-- 				or "Special"
				-- 		end
				-- 	end,
				-- 	cond = function()
				-- 		local status = require("sidekick.status")
				-- 		return status.get() ~= nil
				-- 	end,
				-- },
			},
			lualine_c = {
				"buffers",
			},
		},
	},
}
