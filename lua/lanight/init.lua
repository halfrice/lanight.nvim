local M = {}

local colors = {
	bg = "#000000",
	fg = "#ffffff",
	gray = "#3b4261",
	red = "#fe021f",
	orange = "#ff472b",
	yellow = "#f8ff1f",
	green = "#00ff48",
	cyan = "#00e0ff",
	blue = "#1f51ff",
	purple = "#7f00ff",
	magenta = "#ef1fff",
	pink = "#ff0582",
}

local highlights = {
	-- UI
	Normal = { fg = colors.fg, bg = colors.bg },
	Visual = { bg = colors.blue },
	LineNr = { fg = colors.gray },
	-- Syntax
	Comment = { fg = colors.gray },
	String = { fg = colors.green },
	Number = { fg = colors.orange },
	Keyword = { fg = colors.cyan },
	Function = { fg = colors.blue },
	Type = { fg = colors.cyan },
	Identifier = { fg = colors.magenta },
	Constant = { fg = colors.pink },
}

function M.setup()
	vim.cmd("hi clear")

	for hl, o in pairs(highlights) do
		vim.api.nvim_set_hl(0, hl, o)
	end
end

return M
