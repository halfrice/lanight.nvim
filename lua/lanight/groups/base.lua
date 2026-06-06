local M = {}

---@param colors lanight.Colors
function M.get(colors)
	---@type table<string, vim.api.keyset.highlight|string>
	local highlights = {
		-- UI
		Normal = { fg = colors.fg, bg = colors.bg },
		Visual = { bg = colors.blue },
		LineNr = { fg = colors.gray }, -- Line numbers (gutter)

		-- Comments
		Comment = { fg = colors.gray },

		-- Constants & Literals
		Constant = { fg = colors.pink }, -- Inherited by: Boolean, Number, Float
		Number = { fg = colors.orange },
		Character = { fg = colors.green }, -- Character literals ('c', '\n')

		-- Strings
		String = { fg = colors.green },

		-- Functions
		Function = { fg = colors.blue },

		-- Keywords
		Keyword = { fg = colors.cyan },
		Statement = { fg = colors.purple }, -- Inherited by: Conditional, Repeat, Exception

		-- Types
		Type = { fg = colors.cyan }, -- Inherited by: StorageClass, Typedef

		-- Identifiers
		Identifier = { fg = colors.magenta }, -- Variable/identifier names (Vim's default highlight for identifiers)

		-- Operators & Punctuation
		Operator = { fg = colors.blue5 }, -- (+, -, *, ->) etc.
		Delimiter = "Special", -- ( , ; ) etc.

		-- PreProc & Special
		PreProc = { fg = colors.cyan }, -- Inherited by: Define, Macro, Include
		Special = { fg = colors.orange }, -- Inherited by: SpecialChar

		-- Markup / Text Styling
		Title = { fg = colors.blue, bold = true }, -- Output titles (:set all, -> help headers)
		Underlined = { underline = true },

		-- Diagnostics & Misc
		Todo = { fg = colors.bg, bg = colors.yellow },
		Error = { fg = colors.red },
		Debug = { fg = colors.orange },
	}

	return highlights
end

return M
