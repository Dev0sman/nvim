return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      require("mason").setup()
      local lspconfig = require("lspconfig")

      require("mason-lspconfig").setup({
        ensure_installed = { 
          "pyright", "ts_ls", "lua_ls", "clangd", 
          "html", "cssls", "tailwindcss", "jsonls", 
          "yamlls", "intelephense" 
        },
        handlers = {
          function(server_name)
            local opts = {}

	    if server_name == "lua_ls" then
		opts.root_dir = lspconfig.util.root_pattern("init.lua", ".git")
		opts.settings = {
		    Lua = {
			diagnostics = { globals = { "vim" } },
			workspace = { checkThirdParty = false },
			telemetry = { enable = false },
		    },
		}
	    end

            lspconfig[server_name].setup(opts)
          end,
        },
      })

      -- Borders and Keybinds
      vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(
        vim.lsp.handlers.hover, { border = "rounded" }
      )

      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
      vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, {})
      vim.keymap.set("n", "]d", vim.diagnostic.goto_next, {})
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
    end,
  },
}
