-- Neovim do chenz: Gruvbox, mouse, autocompletar, sem firula

vim.g.mapleader = " "

local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.mouse = "a"                 -- clicar na linha posiciona o cursor
opt.clipboard = "unnamedplus"   -- copiar/colar com o sistema
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true          -- paragrafação automática
opt.cursorline = true           -- destaca a linha do cursor
opt.termguicolors = true
opt.signcolumn = "yes"
opt.updatetime = 250
opt.timeoutlen = 400

-- Tema Gruvbox (troca pra "catppuccin" se enjoar)
require("gruvbox").setup({ transparent_mode = true })
vim.cmd.colorscheme("gruvbox")

-- Barra de baixo
require("lualine").setup({ options = { theme = "gruvbox" } })

-- Ícones Nerd Font
require("nvim-web-devicons").setup()

-- Linhas guias de indentação
require("ibl").setup()

-- Fecha parênteses, chaves e aspas sozinho
require("nvim-autopairs").setup()

-- Mostra os atalhos disponíveis
require("which-key").setup()

-- Árvore lateral de arquivos (atalho: espaço + e)
require("nvim-tree").setup()
vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "Árvore de arquivos" })

-- Busca fuzzy (espaço + f arquivo, espaço + g texto no projeto)
local telescope = require("telescope.builtin")
vim.keymap.set("n", "<leader>f", telescope.find_files, { desc = "Buscar arquivo" })
vim.keymap.set("n", "<leader>g", telescope.live_grep, { desc = "Buscar texto" })
vim.keymap.set("n", "<leader>b", telescope.buffers, { desc = "Arquivos abertos" })

-- Dashboard inicial simples
local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")
dashboard.section.header.val = {
  "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
  "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
  "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
  "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
  "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
  "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
}
dashboard.section.buttons.val = {
  dashboard.button("f", "  Buscar arquivo", "<cmd>Telescope find_files<cr>"),
  dashboard.button("g", "  Buscar texto", "<cmd>Telescope live_grep<cr>"),
  dashboard.button("e", "  Árvore de arquivos", "<cmd>NvimTreeToggle<cr>"),
  dashboard.button("q", "  Sair", "<cmd>qa<cr>"),
}
alpha.setup(dashboard.config)

-- Highlight de sintaxe de verdade (Treesitter, API nova do Neovim 0.12)
-- O módulo antigo nvim-treesitter.configs não existe mais.
vim.api.nvim_create_autocmd("FileType", {
  callback = function(ev)
    if pcall(vim.treesitter.start, ev.buf) then
      vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

-- Autocompletar
require("blink.cmp").setup({
  keymap = { preset = "default" }, -- Ctrl+espaço abre, Enter confirma
  appearance = { nerd_font_variant = "mono" },
  sources = { default = { "lsp", "path", "buffer" } },
})

-- Servidores de linguagem
local capabilities = require("blink.cmp").get_lsp_capabilities()
local servers = { "nil_ls", "pyright", "rust_analyzer", "clangd", "lua_ls", "html", "cssls" }
for _, server in ipairs(servers) do
  vim.lsp.config(server, { capabilities = capabilities })
end
vim.lsp.enable(servers)

-- Atalhos úteis quando o LSP tá ativo
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Ir pra definição" })
vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Documentação" })
vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename, { desc = "Renomear" })
