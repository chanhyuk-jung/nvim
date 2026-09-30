return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").install({ "python", "javascript", "typescript" })

		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "python", "javascript", "typescript" },
			callback = function()
				vim.treesitter.start()
			end,
		})
	end,
}
