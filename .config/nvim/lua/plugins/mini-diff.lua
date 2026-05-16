return {
	"nvim-mini/mini.diff",
	version = "*",
	enable = true,
	opts = {},
	keys = {
		{ "<leader>gd", ":lua MiniDiff.toggle_overlay(0)<cr>", desc = "Toggle Diff overlay" },
	},
}
