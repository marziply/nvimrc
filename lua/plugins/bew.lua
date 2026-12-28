local web = vim.fn.expand("~/dev/lab/web/lang")

return {
	{
		name = "bew",
		dir = web .. "/nvim",
		cond = vim.uv.fs_stat(web) ~= nil,
		lazy = false,
		build = function()
			local parsers = vim.fn.stdpath("data") .. "/site/parser"

			vim.fn.mkdir(parsers, "p")
			vim.system({
				"tree-sitter",
				"build",
				"--output",
				parsers .. "/bew.so",
				web .. "/tree_sitter_bew",
			}):wait()
		end,
	},
}
