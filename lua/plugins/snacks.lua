local function plugin_keys(keys)
	local ret = {}

	for k, v in pairs(keys) do
		local map = {
			"<leader>" .. k,
		}

		if type(v) == "string" then
			table.insert(map, function()
				Snacks.picker[v]()
			end)
		else
			table.insert(map, v)
		end

		table.insert(ret, map)
	end

	return ret
end

local function win_key(name)
	return {
		name,
		mode = {
			"n",
			"i",
		},
	}
end

-- Only one LSP picker runs at a time. A new press cancels the previous one.
local lsp_picker = nil
local lsp_notify_id = "lsp_picker_search"

local function lsp_key(bind, source, label)
	return {
		bind,
		function()
			if lsp_picker and not lsp_picker.closed then
				lsp_picker:close()
			end

			Snacks.notifier.notify(("Searching %s…"):format(label), "info", {
				id = lsp_notify_id,
				title = "LSP",
				timeout = false,
			})

			lsp_picker = Snacks.picker[source]({
				-- Never open an empty window while the request is running.
				show_delay = math.huge,
				on_show = function()
					Snacks.notifier.hide(lsp_notify_id)
				end,
				on_close = function(picker)
					if picker == lsp_picker then
						Snacks.notifier.hide(lsp_notify_id)
					end
				end,
			})
		end,
	}
end

local enabled = {
	enabled = true,
}

local disabled = {
	enabled = false,
}

return {
	{
		"folke/snacks.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			styles = {
				notification = {
					wo = {
						wrap = true,
					},
				},
			},
			picker = {
				enabled = true,
				sources = {
					lsp_references = {
						auto_confirm = false,
					},
					lsp_implementations = {
						auto_confirm = false,
					},
					lsp_type_definitions = {
						auto_confirm = false,
					},
				},
				win = {
					input = {
						keys = {
							["<c-u>"] = win_key("preview_scroll_up"),
							["<c-d>"] = win_key("preview_scroll_down"),
						},
					},
				},
			},
			indent = {
				enabled = true,
				animate = disabled,
			},
			notifier = {
				enabled = true,
				timeout = 6000,
				top_down = false,
				width = {
					min = 40,
					max = 0.3,
				},
			},
			notify = enabled,
			dashboard = enabled,
			debug = enabled,
			git = enabled,
			statuscolumn = enabled,
		},
		keys = vim.list_extend(
			plugin_keys({
				["*"] = "grep_word",
				q = "qflist",
				u = "undo",
				bb = "buffers",
				ff = "files",
				fg = "grep",
				ch = "command_history",
				sh = "search_history",
				ss = "spelling",
				mp = "man",
				ma = "marks",
				re = "registers",
				lo = "diagnostics_buffer",
				lr = "lsp_references",
				li = "lsp_implementations",
				ld = "lsp_definitions",
				gl = "git_log",
				gb = "git_branches",
				gs = "git_status",
				cc = function()
					Snacks.picker.files({
						cwd = "~/.config",
					})
				end,
				nl = function()
					Snacks.picker.files({
						cwd = "~/.config/nvim/lua",
					})
				end,
				nc = function()
					Snacks.picker.files({
						cwd = "~/.config/nvim/config",
					})
				end,
				nh = function()
					Snacks.notifier.show_history()
				end,
			}),
			{
				lsp_key("grr", "lsp_references", "references"),
				lsp_key("gri", "lsp_implementations", "implementations"),
				lsp_key("grt", "lsp_type_definitions", "type definitions"),
			}
		),
	},
}
