-- ~/.config/nvim/lua/plugins/lualine.lua
return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" }, -- Optional: for icons, if you use them
	opts = {
		options = {
			icons_enabled = true,
			theme = "auto", -- Tries to match your colorscheme, or specify one e.g., 'oceanicnext'
			component_separators = { left = "", right = "" }, -- Example separators
			section_separators = { left = "", right = "" }, -- Example separators
			disabled_filetypes = {
				statusline = {},
				winbar = {},
			},
			ignore_focus = {},
			always_divide_middle = true,
			globalstatus = false, -- Set to true if you want a single global statusline
		},
		sections = {
			lualine_a = { "mode" },
			lualine_b = { "branch", "diff", "diagnostics" }, -- 'branch' component is here ONCE
			lualine_c = { { "filename", path = 1 } }, -- Shows filename relative to CWD
			lualine_x = { "encoding", "fileformat", "filetype" },
			lualine_y = { "progress" },
			lualine_z = { "location" },
		},
		inactive_sections = {
			lualine_a = {},
			lualine_b = {},
			lualine_c = { { "filename", path = 1 } },
			lualine_x = { "location" },
			lualine_y = {},
			lualine_z = {},
		},
		tabline = {},
		winbar = {},
		inactive_winbar = {},
		extensions = {}, -- Add extensions like 'nvim-tree', 'telescope' if needed
	},
}
