vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.neovide_cursor_trail_size = 0
vim.g.neovide_cursor_animation_length = 0.075
vim.g.neovide_cursor_short_animation_length = 0.02

vim.opt.number = true
vim.opt.signcolumn = "yes"
vim.opt.mouse = "a"
vim.opt.undofile = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.updatetime = 250
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.clipboard = "unnamedplus"
vim.opt.termguicolors = true
vim.opt.cursorline = true

vim.cmd.colorscheme("codedark")
require("lualine").setup({ options = { theme = "codedark" } })
require("which-key").setup()

vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})

local telescope = require("telescope.builtin")
require("telescope").setup({
  defaults = {
    mappings = { i = { ["<Esc>"] = require("telescope.actions").close } },
  },
  pickers = {
    find_files = { find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/**" } },
    live_grep = { additional_args = { "--hidden", "--glob", "!**/.git/**" } },
  },
})

local map = vim.keymap.set
map({ "n", "i" }, "<C-f>", telescope.find_files, { desc = "Find files" })
map({ "n", "i" }, "<C-/>", telescope.live_grep, { desc = "Search project" })
map({ "n", "i" }, "<C-_>", telescope.live_grep, { desc = "Search project" })
map("n", "<leader>f", telescope.find_files, { desc = "Find files" })
map("n", "<leader>/", telescope.live_grep, { desc = "Search project" })
map("n", "<leader>b", telescope.buffers, { desc = "Find buffers" })
map("n", "<leader>?", telescope.help_tags, { desc = "Find help" })
map("n", "<leader>d", telescope.diagnostics, { desc = "Find diagnostics" })
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Save" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlighting" })

local cmp = require("cmp")
cmp.setup({
  snippet = {
    expand = function(args)
      vim.snippet.expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<C-e>"] = cmp.mapping.abort(),
    ["<CR>"] = cmp.mapping.confirm({ select = false }),
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "path" },
  }, {
    { name = "buffer" },
  }),
})

vim.lsp.config("*", {
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})
vim.lsp.enable({
  "nil_ls",
  "lua_ls",
  "pyright",
  "rust_analyzer",
  "clangd",
  "ts_ls",
  "html",
  "cssls",
  "jsonls",
  "yamlls",
  "bashls",
  "gopls",
  "marksman",
  "taplo",
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local opts = { buffer = args.buf }
    map("n", "gd", telescope.lsp_definitions, vim.tbl_extend("force", opts, { desc = "Go to definition" }))
    map("n", "gr", telescope.lsp_references, vim.tbl_extend("force", opts, { desc = "Find references" }))
    map("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Show documentation" }))
    map("n", "<leader>r", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Rename symbol" }))
    map({ "n", "x" }, "<leader>a", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, { desc = "Code action" }))
  end,
})
map("n", "[d", function()
  vim.diagnostic.jump({ count = -1, float = true })
end, { desc = "Previous diagnostic" })
map("n", "]d", function()
  vim.diagnostic.jump({ count = 1, float = true })
end, { desc = "Next diagnostic" })
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })

require("conform").setup({
  formatters_by_ft = {
    nix = { "alejandra" },
    lua = { "stylua" },
    python = { "ruff_format" },
    rust = { "rustfmt" },
    c = { "clang_format" },
    cpp = { "clang_format" },
    go = { "gofmt" },
    sh = { "shfmt" },
    toml = { "taplo" },
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
    css = { "prettier" },
    html = { "prettier" },
    json = { "prettier" },
    yaml = { "prettier" },
    markdown = { "prettier" },
  },
  format_on_save = { timeout_ms = 3000, lsp_format = "fallback" },
})
map({ "n", "x" }, "<leader>F", function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer" })
