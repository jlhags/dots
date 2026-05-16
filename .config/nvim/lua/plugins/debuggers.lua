return {
	"mfussenegger/nvim-dap",
	lazy = true,
	dependencies = {
		"rcarriga/nvim-dap-ui",
		"leoluz/nvim-dap-go",
		"nvim-neotest/nvim-nio",
	},
	config = function()
		local dap = require("dap")
		local dapui = require("dapui")
		require("dap-go").setup()
		dapui.setup()
		dap.listeners.before.attach.dapui_config = function()
			dapui.open()
		end
		dap.listeners.before.launch.dapui_config = function()
			dapui.open()
		end
		dap.listeners.before.event_terminated.dapui_config = function()
			dapui.close()
		end
		dap.listeners.before.event_exited.dapui_config = function()
			dapui.close()
		end
		vim.api.nvim_set_hl(0, "DapBreakpoint", { fg = "#F7768E" })
		vim.fn.sign_define("DapBreakpoint", { text = "", texthl = "DapBreakpoint", linehl = "", numhl = "" })
	end,
	keys = {
		{ "<F5>", function() require("dap").continue() end, desc = "dap continue" },
		{ "<F10>", function() require("dap").step_over() end, desc = "dap step over" },
		{ "<F11>", function() require("dap").step_into() end, desc = "dap step into" },
		{ "<F12>", function() require("dap").step_out() end, desc = "dap step out" },
		{ "<Leader>db", function() require("dap").toggle_breakpoint() end, desc = "dap toggle breakpoint" },
		{ "<Leader>dB", function() require("dap").set_breakpoint() end, desc = "dap set breakpoint" },
		{ "<Leader>dlp", function() require("dap").set_breakpoint(nil, nil, vim.fn.input("Log point message: ")) end, desc = "dap show log point message" },
		{ "<Leader>dr", function() require("dap").repl.open() end, desc = "dap repl open" },
		{ "<Leader>dl", function() require("dap").run_last() end, desc = "dap run last" },
		{ "<Leader>de", function() require("dapui").eval() end, desc = "evaluate" },
		{ "<Leader>dh", function() require("dap.ui.widgets").hover() end, mode = { "n", "v" }, desc = "dap hover" },
		{ "<Leader>dp", function() require("dap.ui.widgets").preview() end, mode = { "n", "v" }, desc = "dap preview" },
		{ "<Leader>df", function() local widgets = require("dap.ui.widgets"); widgets.centered_float(widgets.frames) end, desc = "dap show frames" },
		{ "<Leader>ds", function() local widgets = require("dap.ui.widgets"); widgets.centered_float(widgets.scopes) end, desc = "dap show scopes" },
	},
}
