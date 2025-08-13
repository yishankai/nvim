vim.opt.number = true
vim.opt.signcolumn = "yes"
vim.opt.smartindent = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.wrap = false
vim.opt.relativenumber = true
vim.opt.winborder = "rounded"
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.g.mapleader = " "
local map = vim.keymap.set

map('n', '<leader>so', ':update<CR> :source<CR>')
map('n', '<leader>w', ':write<CR>')
map('n', '<leader>q', ':quit<CR>')
map('n', '<leader><leader><CR>', ':quit<CR>')
map('n', '<leader><leader>', ':')
map('n', '<C-j>', '<C-w>j')
map('n', '<C-k>', '<C-w>k')
map('n', '<CR>', 'm`o<Esc>``')
map('n', '<leader><CR>', 'm`O<Esc>``')

--pack
vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/vague2k/vague.nvim" },
	{ src = "https://github.com/rose-pine/neovim" },
	{ src = "https://github.com/echasnovski/mini.pick" },
})

require "mini.pick".setup()
require "oil".setup()

map('n', '<leader>o', ':Pick files<CR>')
map('n', '<leader>rg', ':Pick grep<CR>')
map('n', '<leader>h', ':Pick help<CR>')

require "nvim-treesitter.configs".setup({
	ensure_instsalled = { "rust", "lua", "vim", "markdown" },
	highlight = {
		enable = true
	}
})

vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client:supports_method('textDocument/completion') then
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = false })
		end
	end,
})
vim.cmd("set completeopt +=noselect")


vim.lsp.enable({ "lua_ls", "rust_analyzer" })

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true), }
		}
	}
})

map('i', '<c-space>', vim.lsp.completion.get)
map('n', '<c-space>', vim.lsp.buf.hover)
map('n', 'gd', vim.lsp.buf.definition)
map('n', '<leader>F', vim.lsp.buf.format)

require "vague".setup({
	{ transparent = true }
})

vim.cmd("colorscheme vague")

--require("rose-pine").setup({})
-- vim.cmd("colorscheme rose-pine-moon")
