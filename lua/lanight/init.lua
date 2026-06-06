local M = {}

function M.setup()
	vim.cmd("hi clear")

	local colors = require("lanight.colors")
	local groups = {
		require("lanight.groups.base").get(colors),
		require("lanight.groups.treesitter").get(colors),
	}

	for _, highlights in ipairs(groups) do
		for highlight, opts in pairs(highlights) do
			opts = type(opts) == "string" and { link = opts } or opts
			---@cast opts vim.api.keyset.highlight
			vim.api.nvim_set_hl(0, highlight, opts)
		end
	end
end

return M
