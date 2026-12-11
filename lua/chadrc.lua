-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "ayu_dark",

	hl_override = {
    Comment = { italic = true },
		["@comment"] = { italic = true },

		-- Blend window separators into the background so the NvimTree/buffer
		-- border and the rule above the statusline disappear. base46 resolves
		-- these names against the active theme, so it follows theme switches.
		-- All three must share one bg, otherwise the separator column is
		-- tree-coloured beside NvimTree and buffer-coloured below it, which
		-- shows up as a one-cell step at the bottom of the split.
		WinSeparator = { fg = "black", bg = "black" },
		VertSplit = { fg = "black", bg = "black" },
		NvimTreeWinSeparator = { fg = "black", bg = "black" },
	},

	-- hl_override only touches groups base46 already defines; these two are new.
	hl_add = {
		-- Unfocused editor splits dim their plain text -- the cue for which
		-- pane is active now that the separators are blank.
		NormalNC = { fg = "light_grey" },

		-- Terminal panes (see autocmds.lua) share the sidebar's darker bg.
		TermNormal = { bg = "darker_black" },

		-- Header drawn in the tabline's NvimTree offset (see M.ui below).
		NvimTreeHeader = { fg = "white", bg = "darker_black", bold = true },
		NvimTreeHeaderIcon = { fg = "green", bg = "darker_black", bold = true },
	},
}

M.nvdash = { load_on_startup = true }

M.ui = {
	tabufline = {
		modules = {
			-- NvChad pads the tabline to the tree's width with blanks above
			-- NvimTree; draw "<logo> nvim" in that cell instead.
			treeOffset = function()
				for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
					if vim.bo[vim.api.nvim_win_get_buf(win)].ft == "NvimTree" then
						local w = vim.api.nvim_win_get_width(win)
						local icon, label = " \u{e6ae} ", "nvim" -- nf-custom-neovim
						local pad = string.rep(" ", math.max(w - vim.fn.strdisplaywidth(icon .. label), 0))
						return "%#NvimTreeHeaderIcon#" .. icon .. "%#NvimTreeHeader#" .. label .. pad
							.. "%#NvimTreeWinSeparator#│"
					end
				end
				return ""
			end,
		},
	},
}

require "custom.init"

return M
