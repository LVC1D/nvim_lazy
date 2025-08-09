-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- Configure lazy.nvim
require("lazy").setup({
	root = vim.fn.stdpath("data") .. "/lazy",
	defaults = {
		lazy = false,
		version = nil,
	},
	spec = {
		{
			"LazyVim/LazyVim",
			import = "lazyvim.plugins",
			opts = {
				colorscheme = "Catppuccin",
			},
		},
		{ import = "plugins" },
	},
	local_spec = true,
	lockfile = vim.fn.stdpath("config") .. "/lazy-lock.json",
	concurrency = jit.os:find("Windows") and (vim.uv.available_parallelism() * 2) or nil,
	git = {
		log = { "-8" },
		timeout = 120,
		url_format = "https://github.com/%s.git",
		filter = true,
		throttle = { enabled = false, rate = 2, duration = 5 * 1000 },
		cooldown = 0,
	},
	pkg = {
		enabled = true,
		cache = vim.fn.stdpath("state") .. "/lazy/pkg-cache.lua",
		sources = { "lazy", "rockspec", "packspec" },
	},
	rocks = {
		enabled = false,
		root = vim.fn.stdpath("data") .. "/lazy-rocks",
		server = "https://nvim-neorocks.github.io/rocks-binaries/",
		hererocks = nil,
	},
	dev = {
		path = "~/projects",
		patterns = {},
		fallback = false,
	},
	install = {
		missing = true,
		colorscheme = { "Catppuccin" },
	},
	ui = {
		size = { width = 0.8, height = 0.8 },
		wrap = true,
		border = "none",
		backdrop = 70,
		title = nil,
		title_pos = "center",
		pills = true,
		icons = {
			cmd = " ",
			config = "",
			debug = "● ",
			event = " ",
			favorite = " ",
			ft = " ",
			init = " ",
			import = " ",
			keys = " ",
			lazy = "󰒲 ",
			loaded = "●",
			not_loaded = "○",
			plugin = " ",
			runtime = " ",
			require = "󰢱 ",
			source = " ",
			start = " ",
			task = "✔ ",
			list = { "●", "➜", "★", "‒" },
		},
		browser = nil,
		throttle = 1000 / 30,
		custom_keys = {
			["<localleader>l"] = {
				function(plugin)
					require("lazy.util").float_term({ "lazygit", "log" }, { cwd = plugin.dir })
				end,
				desc = "Open lazygit log",
			},
			["<localleader>t"] = {
				function(plugin)
					require("lazy.util").float_term(nil, { cwd = plugin.dir })
				end,
				desc = "Open terminal in plugin dir",
			},
			["<localleader>i"] = {
				function(plugin)
					vim.notify(vim.inspect(plugin), {
						title = "Inspect " .. plugin.name,
						on_open = function(win)
							vim.api.nvim_win_set_option(win, "filetype", "lua")
						end,
					})
				end,
				desc = "Inspect Plugin",
			},
		},
	},
	headless = { process = true, log = true, task = true, colors = true },
	diff = { cmd = "git" },
	checker = { enabled = false, concurrency = nil, notify = true, frequency = 3600, check_pinned = false },
	change_detection = { enabled = true, notify = true },
	performance = {
		cache = { enabled = true },
		reset_packpath = false, -- Temporarily set to false
		rtp = {
			reset = false, -- Temporarily set to false
			paths = {},
			disabled_plugins = {
				-- "gzip", "matchit", "matchparen", "netrwPlugin", "tarPlugin", "tohtml", "tutor", "zipPlugin",
			},
		},
	},
	readme = {
		enabled = true,
		root = vim.fn.stdpath("state") .. "/lazy/readme",
		files = { "README.md", "lua/**/README.md" },
		skip_if_doc_exists = true,
	},
	state = vim.fn.stdpath("state") .. "/lazy/state.json",
	profiling = { loader = false, require = false },
})
