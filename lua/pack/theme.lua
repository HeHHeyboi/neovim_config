vim.pack.add({
	"https://github.com/tiagovla/tokyodark.nvim",
	"https://github.com/folke/tokyonight.nvim",
	-- "https://github.com/ayu-theme/ayu-vim",
	"https://github.com/shatur/neovim-ayu",
	"https://github.com/rebelot/kanagawa.nvim",
	'https://github.com/navarasu/onedark.nvim',
	-- { src = 'https://github.com/navarasu/onedark.nvim', version = "93f0080d9757afaa7ee9e1ce268dd19f7460b235" },
})
local CursorLineNr = "#ffc300"
-- local CursorLineNr = "#fff8e0"
-- local CursorLineNr = "#ffe799"
-- local LineNr = "#8aa7cf"
local LineNr = "#6d84a3"

local onedark_hl = function()
	-- vim.api.nvim_set_hl(0, "@lsp.typemod.function.readonly", { fg = 'Purple' })

	local M = {
		["CursorLine"] = { bg = "#2e3139" }, -- "#2e3139"
		["Comment"] = { fg = "#62697a" }, -- "#575e6e"
		["Conceal"] = { fg = "#ffffff" },
		["WinSeparator"] = { fg = "#ffffff" },
		["@comment"] = { fg = "#62697a" },
		["@spell.odin"] = { fg = "#62697a" },
		["@lsp.type.comment"] = { fg = "#575e6e" },
		["CursorLineNr"] = { fg = CursorLineNr },
		["LineNr"] = { fg = LineNr },
		["MatchParen"] = { fg = "#000000", bg = "#ffc300" },
		-- ["MatchParen"] = { fg = "#ffc300", bg = "NONE" },
		["PMenu"] = { bg = "#17191c" }, -- "#212d40"
		["NormalFloat"] = { bg = "#17191c" }, -- "#15181d","#131a25","#17191c"
		["FloatBorder"] = { bg = "#17191c" },
		["LspReferenceTarget"] = { bg = "#46494f" },

		["DiagnosticVirtualTextError"] = { fg = "#d84752" },
		["DiagnosticVirtualTextWarn"] = { fg = "#e0af68" }, -- Muted gold for warnings
		["DiagnosticVirtualTextInfo"] = { fg = "#4ec1d3" }, -- Muted teal for info
		["DiagnosticVirtualTextHint"] = { fg = "#c769e2" },
		["@lsp.mod.readonly"] = { fg = "#D19A66", fmt = 'bold' },
		-- ["@lsp.typemod.function.readonly"] = { link = "@function" }
	}
	if Transparent then
		M["Normal"] = { bg = "NONE", ctermbg = "NONE" }
		M["NormalNC"] = { bg = "NONE", ctermbg = "NONE" }
		M["EndOfBuffer"] = { bg = "NONE", ctermbg = "NONE" }
	end
	return M
end

require("onedark").setup({
	style = 'darker', -- Default theme style. Choose between 'dark', 'darker', 'cool', 'deep', 'warm', 'warmer' and 'light'
	highlights = onedark_hl()
})
-- require('onedark').load()
-- NOTE: Tokyodark
require("tokyodark").setup() -- calling setup is optional


-- NOTE: Tokyonight
require("tokyonight").setup({
	on_colors = function(colors)
		-- NOTE: block the kitty Transparent
		-- colors.bg = "#1a1b27"
	end,
	on_highlights = function(hl, c)
		hl.LineNr = { fg = CursorLineNr, }
		hl.LineNrAbove = { fg = LineNr, }
		hl.LineNrBelow = { fg = LineNr, }
		hl.Whitespace = { fg = "#35354f" }
		hl.WinSeparator = { fg = "#a9b1d6" }
		-- NOTE: Below this is for other terminal to make Transparent bg
		-- hl.Normal = { bg = "none" }
		-- hl.NormalNC = { bg = "none" }
		-- hl.SignColumn = { bg = "none" }
		-- hl.FoldColumn = { bg = "none" }
	end
})


-- NOTE: Kanagawa
require("kanagawa").setup({
	compile = true,
	overrides = function(colors)
		return {
			["@lsp.type.modifier.java"]           = { link = "@keyword" },
			["@lsp.typemod.class.readonly.java"]  = { link = "@type" },
			["@lsp.typemod.property.public.java"] = { link = "@variable.member" },
			["CursorLineNr"]                      = { fg = CursorLineNr, bold = true },
			-- ["TelescopeSelection"]                = { bg = "#313141", link = "" }, -- "#2e3139"
		}
	end,
	colors = { -- add/modify theme and palette colors
		theme = {
			wave = {
				ui = {
					nontext = LineNr,
					-- bg_gutter = "#ffffff",
					-- special = "#ff0000",
					bg_p2 = "#313141",
					--"#313141"
				}
			},
			dragon = {
				ui = {
					nontext = "#c5c9c5",
					-- special = "#ff0000",
					-- bg_p2 = "#313141",
					--"#313141"
				}
			}
		},
	},

})

require("ayu").setup({
	mirage = false,
	terminal = false,
	overrides = function()
		local c = require("ayu.colors")
		return {
			["CursorLineNr"]          = { fg = c.accent, bold = true },
			["LineNr"]                = { fg = LineNr },
			['@markup.heading']       = { fg = c.keyword, bold = true },
			['@markup.strong']        = { fg = c.keyword, bold = true },
			['@markup.italic']        = { fg = c.keyword, italic = true },
			['@markup.list']          = { fg = c.vcs_added },
			['@markup.raw']           = { fg = c.tag, bg = c.selection_inactive },
			['@markup.quote']         = { fg = c.constant, italic = true },
			['@module']               = { fg = c.fg },
			['@string.documentation'] = { fg = c.lsp_inlay_hint },
			['@variable.builtin']     = { fg = c.fg },

			-- MatchParen                = { fg = "#000000", bg = c.accent, sp = "#000000", underline = true },
			SpecialKey                = { fg = c.fg_idle },
			-- Blink highlight
			BlinkCmpGhostText         = { fg = c.fg_idle },
			BlinkCmpLabel             = { fg = c.fg },
		}
	end
})
