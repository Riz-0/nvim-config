return {
	"evergardentheme/nvim",
	lazy = false,
	priority = 1000,
	opts = {
		editor = {
			transparent_background = true,
		},
		overrides = {
			LineNr = { fg = "#99a7a1" },
		},
	},
	config = function(_, opts)
		require("evergarden").setup(opts)
		vim.cmd.colorscheme("evergarden")
	end,
}
