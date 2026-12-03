local M = {}

function M.get(p, _)
	return {
		LspReferenceText = { bg = p.bg_cursor },
		LspReferenceRead = { bg = p.bg_cursor },
		LspReferenceWrite = { bg = p.bg_cursor, underline = true },
		LspReferenceTarget = { bg = p.bg_cursor },
		LspInlayHint = { fg = p.subtle, italic = true },
		LspCodeLens = { fg = p.subtle },
		LspCodeLensSeparator = { fg = p.line },
		LspSignatureActiveParameter = { fg = p.blue, bold = true, underline = true },

		["@lsp.type.class"] = "Type",
		["@lsp.type.comment"] = {},
		["@lsp.type.decorator"] = "@attribute",
		["@lsp.type.enum"] = "Type",
		["@lsp.type.enumMember"] = "Constant",
		["@lsp.type.function"] = "Function",
		["@lsp.type.interface"] = "Type",
		["@lsp.type.keyword"] = "Keyword",
		["@lsp.type.macro"] = "Macro",
		["@lsp.type.method"] = "Function",
		["@lsp.type.namespace"] = "@module",
		["@lsp.type.parameter"] = "@variable.parameter",
		["@lsp.type.property"] = "@property",
		["@lsp.type.struct"] = "Type",
		["@lsp.type.type"] = "Type",
		["@lsp.type.typeParameter"] = "Type",
		["@lsp.type.variable"] = {},
		["@lsp.mod.deprecated"] = { strikethrough = true },
		["@lsp.typemod.function.declaration"] = "@function",
		["@lsp.typemod.method.declaration"] = "@function.method",
		["@lsp.typemod.function.defaultLibrary"] = "@function.builtin",
		["@lsp.typemod.variable.defaultLibrary"] = "@variable.builtin",
		["@lsp.typemod.variable.readonly"] = {},
	}
end

return M
