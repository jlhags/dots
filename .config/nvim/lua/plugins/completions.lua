return {
	{
		"saghen/blink.cmp",
		dependencies = "rafamadriz/friendly-snippets",

		event = "InsertEnter",
		version = "v0.*",

		opts = {
			snippets = { preset = "luasnip" },
			appearance = {
				use_nvim_cmp_as_default = true,
				nerd_font_variant = "mono",
			},

			sources = {
				default = { "lsp", "path", "snippets", "buffer", "dadbod" },
				providers = {
					dadbod = { name = "Dadbod", module = "vim_dadbod_completion.blink" },
				},
				per_filetype = {
					codecompanion = { "codecompanion" },
				},
			},

			signature = {
				enabled = true,
				window = {
					border = "single",
				},
			},
			completion = {
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 500,
					window = {
						border = "single",
					},
				},
				trigger = { 
					prefetch_on_insert = false,
					show_on_insert_on_trigger_character = false,
				},
			},
		},
		-- allows extending the providers array elsewhere in your config
		-- without having to redefine it
		opts_extend = { "sources.default" },
	},
}
