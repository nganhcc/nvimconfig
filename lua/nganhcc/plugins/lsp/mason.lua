return {
	"williamboman/mason.nvim",
	dependencies = {
		"williamboman/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},
	config = function()
		-- import mason
		local mason = require("mason")

		-- import mason-lspconfig
		local mason_lspconfig = require("mason-lspconfig")

		local mason_tool_installer = require("mason-tool-installer")

		-- enable mason and configure icons
		mason.setup({
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		})

		mason_lspconfig.setup({
			ensure_installed = {
				-- "tsserver",
				"html",
				"cssls",
				"emmet_ls",
				"lua_ls",
				"pyright",
				"jdtls",
				"clangd",
				"omnisharp",
				"gopls",
				"rust_analyzer",
				"bashls",
				"jsonls",
				"yamlls",
				"dockerls",
				"sqlls",
			},
		})

		mason_tool_installer.setup({
			ensure_installed = {
				"prettier", -- prettier formatter
				"stylua", -- lua formatter
				"clang-format",
				"isort", -- python formatter
				"black", -- python formatter
				"gofumpt",
				"rustfmt",
				"shfmt",
				"google-java-format",
			},
		})
	end,
}
