return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	init = function()
		vim.api.nvim_create_autocmd("User", {
			pattern = "OilActionsPost",
			callback = function(event)
				if event.data.actions.type == "move" then
					Snacks.rename.on_rename_file(event.data.actions.src_url, event.data.actions.dest_url)
				end
			end,
		})
	end,
	keys = {
		{
			"<leader>sd",
			function()
				Snacks.dashboard()
			end,
			desc = "Dashboard",
			mode = "n",
		},
		{
			"<leader>fc",
			function()
				Snacks.dashboard.pick("files", { cwd = vim.fn.stdpath("config") })
			end,
			desc = "Find config",
			mode = "n",
		},
		{
			"<leader>bd",
			function()
				Snacks.bufdelete()
			end,
			desc = "Buffer delete",
			mode = "n",
		},
		{
			"<leader>ba",
			function()
				Snacks.bufdelete.all()
			end,
			desc = "Buffer delete all",
			mode = "n",
		},
		{
			"<leader>bo",
			function()
				Snacks.bufdelete.other()
			end,
			desc = "Buffer delete other",
			mode = "n",
		},
		{
			"<leader>bz",
			function()
				Snacks.zen()
			end,
			desc = "Toggle Zen Mode",
			mode = "n",
		},
		{
			"gd",
			function()
				Snacks.picker.lsp_definitions()
			end,
			desc = "Goto Definition",
		},
		{
			"gD",
			function()
				Snacks.picker.lsp_declarations()
			end,
			desc = "Goto Declaration",
		},
		{
			"gr",
			function()
				Snacks.picker.lsp_references()
			end,
			nowait = true,
			desc = "References",
		},
		{
			"gI",
			function()
				Snacks.picker.lsp_implementations()
			end,
			desc = "Goto Implementation",
		},
		{
			"<leader>gp",
			function()
				Snacks.picker.gh_pr()
			end,
			desc = "GitHub Pull Requests (open)",
		},
		{
			"<leader>gP",
			function()
				Snacks.picker.gh_pr({ state = "all" })
			end,
			desc = "GitHub Pull Requests (all)",
		},
		-- {
		-- 	"gy",
		-- 	function()
		-- 		Snacks.picker.lsp_type_definitions()
		-- 	end,
		-- 	desc = "Goto T[y]pe Definition",
		-- },
		{
			"<leader>ss",
			function()
				Snacks.picker.lsp_symbols()
			end,
			desc = "LSP Symbols",
		},
		{
			"<leader>sS",
			function()
				Snacks.picker.lsp_workspace_symbols()
			end,
			desc = "LSP Workspace Symbols",
		},
		-- Migrated from Telescope
		{
			"<leader>ff",
			function()
				Snacks.picker.files()
			end,
			desc = "find files",
		},
		{
			"<leader>fg",
			function()
				Snacks.picker.grep()
			end,
			desc = "file grep",
		},
		{
			"<leader>fk",
			function()
				Snacks.picker.keymaps()
			end,
			desc = "file keymaps",
		},
		{
			"<leader>fb",
			function()
				Snacks.picker.buffers()
			end,
			desc = "find open buffers",
		},
		{
			"<leader>fq",
			function()
				Snacks.picker.qflist()
			end,
			desc = "find in quickfix",
		},
		{
			"<leader>tc",
			function()
				Snacks.picker.colorschemes()
			end,
			desc = "choose color scheme",
		},
		{
			"<leader>ft",
			function()
				Snacks.picker.todo_comments()
			end,
			desc = "find open todos",
		},
		{
			"<leader><leader>",
			function()
				Snacks.picker.recent()
			end,
			desc = "search recent",
		},
		{
			"<leader>fm",
			function()
				Snacks.picker.lsp_symbols({ symbols = { "method", "function" } })
			end,
			desc = "find methods in file",
		},
		{
			"<leader>pws",
			function()
				Snacks.picker.grep_word()
			end,
			desc = "find word in file",
		},
		{
			"<leader>pWs",
			function()
				local word = vim.fn.expand("<cWORD>")
				Snacks.picker.grep({ search = word })
			end,
			desc = "find Word in files",
		},
		{
			"<leader>hp",
			function()
				local harpoon = require("harpoon")
				local list = harpoon:list()

				-- Convert harpoon items to picker items
				local items = {}
				for idx, item in ipairs(list.items) do
					table.insert(items, {
						idx = idx,
						value = item.value,
						text = vim.fn.fnamemodify(item.value, ":~:."), -- relative path
						file = item.value,
						pos = { 1, 0 }, -- go to line 1
					})
				end

				Snacks.picker.pick({
					items = items,
					format = function(item, picker)
						return {
							{ tostring(item.idx) .. ". ", "Number" },
							{ item.text, "Normal" },
						}
					end,
					prompt = "󰀱 ",
					title = "Harpoon Files",
					confirm = function(picker, item)
						if item then
							harpoon:list():select(item.idx)
						end
						picker:close()
					end,
					win = {
						input = {
							keys = {
								["<c-x>"] = {
									function(picker)
										local item = picker:current()
										if item then
											harpoon:list():removeAt(item.idx)
											picker:refresh()
										end
									end,
									mode = { "n", "i" },
									desc = "Remove from Harpoon",
								},
							},
						},
					},
				})
			end,
			desc = "Harpoon Picker",
		},
	},
	opts = {
		bigfile = { enabled = false },
		dashboard = {
			sections = {
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 1 },
				{ pane = 2, icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
				{ pane = 2, icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
				{
					pane = 2,
					icon = " ",
					title = "Git Status",
					section = "terminal",
					enabled = function()
						return Snacks.git.get_root() ~= nil
					end,
					cmd = "git status --short --branch --renames",
					height = 5,
					padding = 1,
					ttl = 5 * 60,
					indent = 3,
				},
				{ section = "startup" },
			},
		},
		explorer = { enabled = false },
		indent = { enabled = true },
		input = { enabled = false },
		picker = {
			enabled = true,
			layout = {
				preset = "telescope", -- floating window with input at bottom
			},
			win = {
				input = {
					keys = {
						["<a-d>"] = { "toggle_hidden", mode = { "i", "n" } },
					},
				},
			},
		},
		notifier = { enabled = false },
		quickfile = { enabled = false },
		scope = { enabled = false },
		scroll = { enabled = true },
		terminal = { enabled = true },
		statuscolumn = { enabled = false },
		words = { enabled = false },
		image = { enabled = false },
		rename = { enabled = true },
		zen = {
			enabled = true,
			toggles = {
				ufo = true,
				dim = true,
				git_signs = false,
				diagnostics = false,
				line_number = true,
				relative_number = true,
				signcolumn = "no",
				indent = false,
			},
		},
	},
	config = function(_, opts)
		require("snacks").setup(opts)

		Snacks.toggle.new({
			id = "ufo",
			name = "Enable/Disable ufo",
			get = function()
				return require("ufo").inspect()
			end,
			set = function(state)
				if state == nil then
					require("noice").enable()
					require("ufo").enable()
					vim.o.foldenable = true
					vim.o.foldcolumn = "1"
				else
					require("noice").disable()
					require("ufo").disable()
					vim.o.foldenable = false
					vim.o.foldcolumn = "0"
				end
			end,
		})
	end,
}
