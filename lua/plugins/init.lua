local uses = {
	"kylechui/nvim-surround",
	"windwp/nvim-autopairs",
	"chentoast/marks.nvim",
}

for i, value in ipairs(uses) do
	table.remove(uses, i)
	table.insert(uses, i, {
		value,
		config = true,
	})
end

return vim.list_extend(uses, {
	"sitiom/nvim-numbertoggle",
	"b0o/schemastore.nvim",
	"tpope/vim-repeat",
	"isobit/vim-caddyfile",
	{
		"saecki/crates.nvim",
		config = true,
	},
})
