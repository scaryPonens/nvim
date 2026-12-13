require("nvchad.configs.lspconfig").defaults()

-- NvChad enables lua_ls, but lua-language-server is not installed.
vim.lsp.enable("lua_ls", false)

local mason_bin = vim.fn.stdpath("data") .. "/mason/bin/"
local cargo_bin = vim.fn.expand("~/.cargo/bin")

-- rust-analyzer and its root detection need cargo/rustc, even if Neovim
-- was not started from a shell that sourced ~/.cargo/env.
if not vim.env.PATH:find(cargo_bin, 1, true) then
	vim.env.PATH = cargo_bin .. ":" .. vim.env.PATH
end

-- Mason's PATH is "skip", so point at the installed binaries directly.
vim.lsp.config("tsgo", {
	cmd = { mason_bin .. "tsc", "--lsp", "--stdio" },
})
vim.lsp.config("ruff", {
	cmd = { mason_bin .. "ruff", "server" },
})
vim.lsp.config("ty", {
	cmd = { mason_bin .. "ty", "server" },
})
vim.lsp.config("rust_analyzer", {
	cmd = { cargo_bin .. "/rust-analyzer" },
})

local servers = { "tsgo", "ruff", "ty", "rust_analyzer" }
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
