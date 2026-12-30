return {
	"neovim/nvim-lspconfig",
	event = "VeryLazy",
	config = function()
		local lsp_conf = require("lspconfig")
		local lsp_util = lsp_conf.util

		lsp_util.default_config.capabilities = require("blink.cmp").get_lsp_capabilities()

		vim.lsp.config("powershell_es", {
			bundle_path = "~/apps/powershell_es",
		})

		vim.lsp.config("emmylua_ls", {
			on_init = function(client)
				-- If the workspace has its own emmylua_ls/lua_ls config file, defer to it.
				if client.workspace_folders then
					local path = client.workspace_folders[1].name
					if
						path ~= vim.fn.stdpath("config")
						and (vim.uv.fs_stat(path .. "/.emmyrc.json") or vim.uv.fs_stat(path .. "/.luarc.json"))
					then
						client.config.settings = {}
					end
				end
			end,
			settings = {
				emmylua = {
					runtime = { version = "LuaJIT" },
					diagnostics = { globals = { "vim" } },
					-- workspace = {
					-- 	library = vim.api.nvim_get_runtime_file("", true),
					-- },
				},
			},
		})

		vim.lsp.config("clangd", {
			cmd = {
				"clangd",
				"--background-index",
				"--header-insertion=never",
				"--clang-tidy",
				-- "--experimental-modules-support",
			},
		})

		vim.lsp.config("rust_analyzer", {
			settings = {
				["rust-analyzer"] = {
					diagnostics = {
						enable = false,
					},
				},
			},
		})

		vim.lsp.config("gopls", {
			settings = {
				gopls = {
					analyses = {
						unusedparams = true,
					},
					gofumpt = true,
					staticcheck = true,
					semanticTokens = true,
				},
			},
		})

		vim.lsp.config("ols", {
			settings = {
				odin_command = "odin.cmd",
			},
		})

		vim.lsp.config("avalonia_ls", {
			cmd = { "AvaloniaLanguageServer.cmd" },
			filetypes = { "axaml" },
			root_dir = function(bufnr, on_dir)
				local fname = vim.api.nvim_buf_get_name(bufnr)
				on_dir(lsp_util.root_pattern("*.sln", "*.slnx", "*.csproj")(fname))
			end,
			workspace_required = true,
		})

		vim.lsp.config("cssls", {
			settings = {
				css = {
					lint = {
						unknownAtRules = "ignore",
					},
				},
				scss = {
					lint = {
						unknownAtRules = "ignore",
					},
				},
				less = {
					lint = {
						unknownAtRules = "ignore",
					},
				},
			},
		})

		vim.lsp.config("tailwindcss", {
			root_dir = function(bufnr, on_dir)
				local root_markers = { "package-lock.json", "yarn.lock", "pnpm-lock.yaml", "bun.lockb", "bun.lock" }
				local project_root = vim.fs.root(bufnr, root_markers)
				on_dir(project_root)
			end,
			workspace_required = true,
		})

		vim.lsp.enable({
			"powershell_es",
			"nushell",
			"emmylua_ls",
			"pyrefly",
			"gdscript",

			"clangd",
			"rust_analyzer",
			"gopls",
			"zls",
			"ols",

			"avalonia_ls",
			"lemminx",

			"jsonls",
			"html",
			"cssls",
			"eslint",
			"emmet_language_server",
			"tsc",
			"svelte",
			"tailwindcss",
		})
	end,
}
