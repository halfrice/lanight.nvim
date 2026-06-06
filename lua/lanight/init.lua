local M = {}

local colors = {
	bg = "#000000",
	fg = "#c8e9ff",
	fg_dark = "#7692a5",
	black = "#16161d",
	gray = "#3b4261",
	red = "#fe021f",
	orange = "#ffc43d",
	yellow = "#f8ff1f",
	green = "#00ff00",
	green1 = "#84e12e",
	teal = "#00bc96",
	blue = "#1f51ff",
	blue1 = "#0690ff",
	blue5 = "#39bffe",
	blue6 = "#2563eb",
	cyan = "#00e0ff",
	purple = "#ab46c6",
	magenta = "#ff007c",
	pink = "#ce277b",
}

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

---@type table<string, vim.api.keyset.highlight|string>
local treesitter = {
	-- Special / Misc
	["@none"] = {},
	["@annotation"] = "PreProc",
	["@attribute"] = "PreProc",

	-- Comments
	["@comment"] = "Comment",
	["@comment.error"] = { fg = colors.red },
	["@comment.warning"] = { fg = colors.orange },
	["@comment.info"] = { fg = colors.cyan },
	["@comment.hint"] = { fg = colors.green },
	["@comment.note"] = { fg = colors.green },
	["@comment.todo"] = { fg = colors.yellow },

	-- Constants & Literals
	["@constant"] = "Constant",
	["@constant.builtin"] = "Special",
	["@constant.macro"] = "Define",
	["@boolean"] = "Boolean",
	["@number"] = "Number",
	["@number.float"] = "Float",
	["@character"] = "Character",
	["@character.special"] = "SpecialChar",
	["@character.printf"] = "SpecialChar",

	-- Strings
	["@string"] = "String",
	["@string.documentation"] = { fg = colors.yellow }, -- Docstrings (Python triple-quotes)
	["@string.escape"] = { fg = colors.magenta }, -- Escape sequences in a string (`\n`, `\t`)
	["@string.regexp"] = { fg = colors.blue6 }, -- Regex

	-- Functions
	["@function"] = "Function",
	["@function.builtin"] = "Special", -- Built-in functions (print, len, console.log)
	["@function.call"] = "@function",
	["@function.macro"] = "Macro",
	["@function.method"] = "Function",
	["@function.method.call"] = "@function.method",
	["@constructor"] = { fg = colors.magenta }, -- Constructor calls/definitions (`{ }` in Lua, Java constructors)
	["@constructor.tsx"] = { fg = colors.blue1 }, -- JSX/TSX component names

	-- Keywords
	["@keyword"] = { fg = colors.purple }, -- Keywords that don't fall into other categories
	["@keyword.function"] = { fg = colors.magenta }, -- Keywords that define a function (function, def, etc.)
	["@keyword.return"] = "@keyword",
	["@keyword.operator"] = "@operator", -- Word-operators (and, or, not, in)
	["@keyword.conditional"] = "Conditional", -- if, else, switch, etc.
	["@keyword.repeat"] = "Repeat", -- for, while, loop
	["@keyword.exception"] = "Exception", -- try, catch, throw, raise
	["@keyword.coroutine"] = "@keyword", -- async, await
	["@keyword.debug"] = "Debug",
	["@keyword.directive"] = "PreProc", -- Preprocessor directives (C #pragma)
	["@keyword.directive.define"] = "Define", -- #define in C
	["@keyword.import"] = "Include", -- import, from, require, use
	["@keyword.storage"] = "StorageClass", -- static, const, extern, etc.

	-- Types
	["@type"] = "Type",
	["@type.builtin"] = { fg = colors.blue }, -- Built-in types (int, string, bool)
	["@type.definition"] = "Typedef", -- Type definitions/aliases (typedef, type X = ...)
	["@type.qualifier"] = "@keyword", -- Type qualifiers (const, volatile)

	-- Variables
	["@variable"] = { fg = colors.fg }, -- Any variable name without another highlight
	["@variable.builtin"] = { fg = colors.red }, -- Language-defined variables (this, self)
	["@variable.member"] = { fg = colors.green1 }, -- Object fields/properties
	["@variable.parameter"] = { fg = colors.yellow }, -- Function parameters
	["@variable.parameter.builtin"] = { fg = colors.yellow }, -- Built-in parameters (Lua ... )
	["@property"] = { fg = colors.green1 }, -- Object properties (obj.foo)
	["@label"] = { fg = colors.blue }, -- Labels (label: in C, ::label:: in Lua, goto)

	-- Modules / Namespaces
	["@module"] = "Include", -- Module/namespace names
	["@module.builtin"] = { fg = colors.red }, -- Built-in modules (Python sys, Lua string)
	["@namespace.builtin"] = "@variable.builtin",

	-- Operators & Punctuation
	["@operator"] = { fg = colors.blue5 }, -- Symbolic operators (+, *, ->)
	["@punctuation.bracket"] = { fg = colors.fg_dark }, -- Brackets and parens: (), [], {}
	["@punctuation.delimiter"] = { fg = colors.blue5 }, -- Delimiters: ( . , ; : )
	["@punctuation.special"] = { fg = colors.blue5 }, -- Special punctuation ('${}' in string interpolation)
	["@punctuation.special.markdown"] = { fg = colors.orange }, -- Markdown-specific punctuation

	-- Tags (HTML/JS/TS)
	["@tag"] = "Label",
	["@tag.attribute"] = "@property",
	["@tag.delimiter"] = "Delimiter",
	["@tag.delimiter.tsx"] = { fg = colors.blue },
	["@tag.tsx"] = { fg = colors.red },
	["@tag.javascript"] = { fg = colors.red },

	-- Diff
	["@diff.plus"] = "DiffAdd",
	["@diff.minus"] = "DiffDelete",
	["@diff.delta"] = "DiffChange",

	-- Markup (Markdown, etc.)
	["@markup"] = "@none",
	["@markup.strong"] = { bold = true }, -- Bold text (**bold**)
	["@markup.emphasis"] = { italic = true }, -- Emphasis (*italic*)
	["@markup.italic"] = { italic = true },
	["@markup.underline"] = { underline = true },
	["@markup.strikethrough"] = { strikethrough = true }, -- Strikethrough (~~text~~)
	["@markup.heading"] = "Title", -- Headings (# H1, ## H2)
	["@markup.math"] = "Special", -- Math expressions (LaTeX $...$)
	["@markup.environment"] = "Macro", -- LaTeX environments
	["@markup.environment.name"] = "Type",
	["@markup.link"] = { fg = colors.teal }, -- Links
	["@markup.link.url"] = "Underlined", -- URL portion of a link
	["@markup.link.label"] = "SpecialChar", -- Label portion of a link
	["@markup.link.label.symbol"] = "Identifier",
	["@markup.raw"] = "String", -- Inline code
	["@markup.raw.markdown_inline"] = { bg = colors.black, fg = colors.blue },
	["@markup.list"] = { fg = colors.blue5 }, -- List markers (-, *, 1.)
	["@markup.list.checked"] = { fg = colors.green1 }, -- Checked task item: [x]
	["@markup.list.unchecked"] = { fg = colors.blue }, -- Unchecked task item: [ ]
	["@markup.list.markdown"] = { fg = colors.orange, bold = true },
}

function M.setup()
	vim.cmd("hi clear")

	for group, opts in pairs(highlights) do
		opts = type(opts) == "string" and { link = opts } or opts
		---@cast opts vim.api.keyset.highlight
		vim.api.nvim_set_hl(0, group, opts)
	end

	for group, opts in pairs(treesitter) do
		opts = type(opts) == "string" and { link = opts } or opts
		---@cast opts vim.api.keyset.highlight
		vim.api.nvim_set_hl(0, group, opts)
	end
end

return M
