vim.pack.add({
	'https://github.com/saghen/blink.lib',
	-- { src = "https://github.com/saghen/blink.cmp", version = "0f54bd78892f587db4dcf100a23eaddfc2a9df7d" },
	"https://github.com/saghen/blink.cmp",
	'https://github.com/rafamadriz/friendly-snippets',
})

local max_index = 5

---@module 'blink.cmp'
---@type blink.cmp.Config
require("blink.cmp").setup({
	-- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
	-- 'super-tab' for mappings similar to vscode (tab to accept)
	-- 'enter' for enter to accept
	-- 'none' for no mappings
	--
	-- All presets have the following mappings:
	-- C-space: Open menu or open docs if already open
	-- C-n/C-p or Up/Down: Select next/previous item
	-- C-e: Hide menu
	-- C-k: Toggle signature help (if signature.enabled = true)
	--
	-- See :h blink-cmp-config-keymap for defining your own keymap
	keymap = {
		preset = 'default',
		-- ['<C-y>'] = { 'select_and_accept', 'fallback' },
		['<CR>'] = { 'select_and_accept', 'fallback' },
		-- ['<C-n>'] = { 'show_and_insert', 'insert_next', 'fallback_to_mappings', },
		-- ['<C-p>'] = { 'show_and_insert', 'insert_prev', 'fallback_to_mappings' },
		['<C-n>'] = { 'show', 'select_next', 'fallback_to_mappings', },
		['<C-p>'] = { 'show', 'select_prev', 'fallback_to_mappings' },
		['<C-d>'] = { 'show', 'show_documentation', 'hide_documentation' },
		['<C-1>'] = { function(cmp) cmp.accept({ index = 2 }) end },
		['<C-2>'] = { function(cmp) cmp.accept({ index = 3 }) end },
		['<C-3>'] = { function(cmp) cmp.accept({ index = 4 }) end },
		['<C-4>'] = { function(cmp) cmp.accept({ index = 5 }) end },
		['<C-5>'] = { function(cmp) cmp.accept({ index = 6 }) end },
	},

	appearance = {
		-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
		-- Adjusts spacing to ensure icons are aligned
		nerd_font_variant = 'mono'
	},
	-- (Default) Only show the documentation popup when manually triggered
	completion = {
		documentation = { auto_show = false },
		-- keyword = { range = "full" },
		menu = {
			auto_show = false,
			scrollbar = false,
			draw = {
				padding = 1,
				columns = {
					-- Preset 1
					-- { "label",    "label_description", gap = 1 },
					-- { "kind_icon" },
					-- Preset 2
					{ "label", "label_description", "kind_icon", gap = 1 },
					{ "index" }
				},
				components = {
					index = {
						highlight = 'BlinkCmpGhostText',
						text = function(ctx)
							if ctx.idx ~= 1 and ctx.idx - 1 <= max_index then
								return "" .. ctx.idx - 1
							end
							return ""
						end,
					}
				}
			}
		},
		list = {
			selection = {
				preselect = true,
				auto_insert = false,
			}
		},
		accept = {
			auto_brackets = { enabled = false }
		}
	},

	cmdline = {
		enabled = true,
		completion = {
			menu = {
				auto_show = true,
				scrollbar = false,
			},
			list = {
				selection = {
					preselect = true,
					auto_insert = false,
				}
			},
		},
		keymap = {
			preset = 'cmdline',
			['<C-p>'] = { 'show_and_insert_or_accept_single', 'select_prev', 'fallback' },
			['<C-n>'] = { 'show_and_insert_or_accept_single', 'select_next', 'fallback' },
			['<C-1>'] = { function(cmp) cmp.accept({ index = 2 }) end },
			['<C-2>'] = { function(cmp) cmp.accept({ index = 3 }) end },
			['<C-3>'] = { function(cmp) cmp.accept({ index = 4 }) end },
			['<C-4>'] = { function(cmp) cmp.accept({ index = 5 }) end },
			['<C-5>'] = { function(cmp) cmp.accept({ index = 6 }) end },
		},
	},

	-- Default list of enabled providers defined so that you can extend it
	-- elsewhere in your config, without redefining it, due to `opts_extend`
	sources = {
		default = { 'lsp', 'snippets', 'path', 'buffer' },
		providers = {
			lsp = {
				name      = "LSP",
				module    = "blink.cmp.sources.lsp",
				fallbacks = {}, -- always show buffer
			},
			path = {
				module = 'blink.cmp.sources.path',
				score_offset = 3,
				fallbacks = { 'buffer' },
				opts = {
					trailing_slash = true,
					label_trailing_slash = true,
					get_cwd = function(context) return vim.fn.expand(('#%d:p:h'):format(context.bufnr)) end,
					show_hidden_files_by_default = false,
					-- Treat `/path` as starting from the current working directory (cwd) instead of the root of your filesystem
					ignore_root_slash = false,
					-- Maximum number of files/directories to return. This limits memory use and responsiveness for very large folders.
					max_entries = 100,
				}
			},

			snippets = {
				module = 'blink.cmp.sources.snippets',
				score_offset = -1, -- receives a -3 from top level snippets.score_offset
			},
			buffer = {
				name         = "Buffer",
				module       = "blink.cmp.sources.buffer",
				score_offset = -5
			}
		}
	},
	signature = { enabled = true, window = { border = 'rounded' } },


	-- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
	-- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
	-- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
	--
	-- See the fuzzy documentation for more information
	fuzzy = { implementation = "prefer_rust" }
})
