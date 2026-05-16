vim.deprecate = (function(overriden)
	return function(_, _, _, xx)
		if xx == "nvim-lspconfig" then
			return
		end
		return overriden(_, _, _, xx)
	end
end)(vim.deprecate)

vim.g.loaded_matchit = 1

vim.g.is_vscode = vim.env.VSCODE_PID ~= nil

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end

vim.opt.rtp:prepend(lazypath)

require("vim-options")
require("keymaps")

require("lazy").setup({
	spec = {
		{ import = "plugins" },
	},
	defaults = {
		lazy = true,
	},
	performance = {
		rtp = {
			disabled_plugins = {
				"gzip",
				"matchit",
				"netrwPlugin",
				"tarPlugin",
				"tohtml",
				"tutor",
				"zipPlugin",
			},
		},
	},
	rocks = {
		hererocks = true,
		enabled = true,
	},
})

vim.api.nvim_create_autocmd("User", {
	pattern = "VeryLazy",
	callback = function()
		require("user")
	end,
})
