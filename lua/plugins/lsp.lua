-- lua/plugins/mason_setup.lua
return {
	{
		"williamboman/mason.nvim",
		opts = {
			ensure_installed = {
				"rust-analyzer", -- Provides LSP diagnostics (lints)
				-- "rustfmt", -- Formatter
				"codelldb",
				"hadolint",
			},
			ui = {
				border = "rounded",
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			-- A list of servers to automatically install if they're not already installed.
			-- This setting affects what happens during Neovim startup.
			ensure_installed = {
				-- "rust_analyzer",
				"gopls",
				"tsserver",
				"html",
				"cssls",
				"jsonls",
				-- "svelte", -- Add back if you use Svelte
			},
			-- This function is called after a server is installed or on setup.
			-- We will let nvim-lspconfig handle the actual setup calls based on its own config.
			-- So, mason-lspconfig mainly ensures servers are installed and callable by nvim-lspconfig.
			handlers = {
				-- Default handler will read your nvim-lspconfig server settings
			},
		},
	},
}
