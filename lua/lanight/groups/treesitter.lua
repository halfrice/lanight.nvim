local M = {}

---@param colors lanight.Colors
function M.get(colors)
	---@type table<string, vim.api.keyset.highlight|string>
	local highlights = {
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

	return highlights
end

return M
