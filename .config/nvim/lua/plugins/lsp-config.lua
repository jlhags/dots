return {
	{
		"williamboman/mason.nvim",
		cmd = "Mason",
		config = function()
			require("mason").setup({
				registries = {
					"github:nvim-java/mason-registry",
					"github:mason-org/mason-registry",
				},
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		event = "BufReadPre",
		config = function()
			local capabilities = require("blink.cmp").get_lsp_capabilities()

			vim.lsp.config("ts_ls", {
				cmd = { vim.fn.stdpath("data") .. "/mason/bin/typescript-language-server", "--stdio" },
				capabilities = capabilities,
			})

		vim.lsp.config("terraform_ls", {
			cmd = { vim.fn.stdpath("data") .. "/mason/bin/terraform-ls", "serve" },
			capabilities = capabilities,
			init_options = {
				ignoreSingleFileWarning = true,
			},
		})

			vim.lsp.config("cssls", {
				capabilities = capabilities,
			})

			vim.lsp.config("tailwindcss", {
				capabilities = capabilities,
			})

			vim.lsp.config("solargraph", {
				capabilities = capabilities,
			})

		vim.lsp.config("pylsp", {
			cmd = { vim.fn.stdpath("data") .. "/mason/bin/pylsp" },
			capabilities = capabilities,
			settings = {
				pylsp = {
					plugins = {
						pycodestyle = {
							maxLineLength = 100,
						},
					},
				},
			},
		})

		vim.lsp.config("html", {
				on_attach = function(client)
					client.server_capabilities.documentFormattingProvider = false
					client.server_capabilities.documentRangeFormattingProvider = false
				end,
				capabilities = capabilities,
			})

			vim.lsp.config("lua_ls", {
				cmd = { vim.fn.stdpath("data") .. "/mason/bin/lua-language-server" },
				on_attach = function(client)
					client.server_capabilities.documentFormattingProvider = false
					client.server_capabilities.documentRangeFormattingProvider = false
				end,
				settings = {
					Lua = {
						diagnostics = {
							globals = { "vim" },
						},
					},
				},
				capabilities = capabilities,
			})

			vim.lsp.config("harper_ls", {
				capabilities = capabilities,
				settings = {
					["harper-ls"] = {
						userDictPath = "/Users/jhagofsky/.config/harper-ls/dictionary.txt",
						linters = {
							SentenceCapitalization = false,
							ToDoHyphen = false,
						},
					},
				},
			})

			vim.lsp.config("emmet_language_server", {
				capabilities = capabilities,
			})

		vim.api.nvim_create_autocmd("FileType", {
				pattern = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
				callback = function()
					vim.lsp.enable("ts_ls")
				end,
			})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "terraform", "tf" },
			callback = function()
				vim.lsp.enable("terraform_ls")
			end,
		})

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "css",
				callback = function()
					vim.lsp.enable("cssls")
				end,
			})

			vim.api.nvim_create_autocmd("FileType", {
				pattern = { "html", "css", "typescriptreact", "javascriptreact" },
				callback = function()
					vim.lsp.enable("tailwindcss")
				end,
			})

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "ruby",
				callback = function()
					vim.lsp.enable("solargraph")
				end,
			})

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "python",
				callback = function()
					vim.lsp.enable("pylsp")
				end,
			})

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "html",
				callback = function()
					vim.lsp.enable("html")
					vim.lsp.enable("emmet_language_server")
				end,
			})

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "lua",
				callback = function()
					vim.lsp.enable("lua_ls")
				end,
			})

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "markdown",
				callback = function()
					vim.lsp.enable("harper_ls")
				end,
			})

			vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, { border = "rounded" })
			vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(vim.lsp.handlers["signature_help"], {
				border = "single",
				close_events = { "CursorMoved", "BufHidden", "InsertCharPre" },
			})
		end,
		keys = {
			{
				"K",
				function()
					vim.lsp.buf.hover({ border = "single", max_height = 50, max_width = 100 })
				end,
				desc = "lsp hover",
			},
			{ "<leader>ca", vim.lsp.buf.code_action, desc = "code action" },
			{ "<leader>cs", vim.lsp.buf.signature_help, desc = "code signature" },
			{ "<space>rn", vim.lsp.buf.rename, desc = "rename entity" },
			{ "<leader>fl", vim.lsp.buf.format, desc = "format file" },
		},
	},
}
