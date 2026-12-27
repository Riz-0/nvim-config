return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	opts = {},
	build = ":TSUpdate",
	config = function()
		local languages = { "lua", "python", "html", "css", "javascript" }

		require("nvim-treesitter").install(languages)

		vim.api.nvim_create_autocmd("FileType", {
			pattern = languages,
			callback = function ()
				vim.treesitter.start()
			end
		})
	end,
}
