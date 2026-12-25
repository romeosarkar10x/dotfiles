vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.o.exrc = true

vim.cmd("set nocompatible")
vim.cmd("set wrap")
vim.cmd("set encoding=utf-8")
vim.cmd("set tabstop=4")
vim.cmd("set shiftwidth=4")
vim.cmd("set expandtab")
vim.cmd("set laststatus=2")
vim.cmd("set number")
vim.cmd("set relativenumber")
vim.cmd("set ruler")
vim.cmd("set autoindent")
-- vim.cmd("syntax enable") -- This causes a bug where FileType callbacks dont' run properly
vim.cmd("set guicursor=i:block")

vim.cmd("nnoremap <C-h> <C-w>h")
vim.cmd("nnoremap <C-j> <C-w>j")
vim.cmd("nnoremap <C-k> <C-w>k")
vim.cmd("nnoremap <C-l> <C-w>l")

vim.keymap.set("n", "<A-h>", "<cmd>vertical resize -1<cr>");
vim.keymap.set("n", "<A-l>", "<cmd>vertical resize +1<cr>");
vim.keymap.set("n", "<A-j>", "<cmd>resize -1<cr>");
vim.keymap.set("n", "<A-k>", "<cmd>resize +1<cr>");

vim.cmd("set shellcmdflag=-c")
vim.cmd("set shellquote=")
vim.cmd("set shellxquote=")

-- vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]])
-- vim.keymap.set("t", "<C-[>", [[<C-\><C-n>]])

vim.keymap.set("n", "<C-n>", "gt")
vim.keymap.set("n", "<C-p>", "gT")

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>tt", "<cmd>tab terminal<CR>", { desc = "Open terminal in a new tab" });
vim.keymap.set("n", "<leader>r", ":source $MYVIMRC<CR>", { desc = "Reload config" })

vim.api.nvim_create_autocmd("TermOpen", {
    callback = function()
        vim.opt_local.number = true
        vim.opt_local.relativenumber = true
        -- vim.cmd("startinsert")
    end
})

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("user_lsp_config", {}),
    callback = function(ev)
        vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

        local opts = { buffer = ev.buf }

        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)

        vim.keymap.set("n", "K", function() vim.lsp.buf.hover({ border = "rounded" }) end, opts)

        vim.keymap.set("n", "gy", vim.lsp.buf.type_definition, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts);
    end
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function ()
        vim.bo.syntax = 'off'
        pcall(vim.treesitter.start)
    end
})

local function yank_path(relative)
    local path = vim.api.nvim_buf_get_name(0)

    if path == "" or vim.bo.buftype ~= "" then
        vim.notify("No associated file", vim.log.levels.WARN)
    end

    if relative then
        path = vim.fn.fnamemodify(path, ":.")
    end

    vim.fn.setreg("+", path)
    vim.fn.setreg('"', path)
    vim.notify("Yanked: " .. path)
end

vim.keymap.set("n", "<leader>yp", function ()
    yank_path(true)
end, { desc = "Yank relative file path" })

vim.keymap.set("n", "<leader>yP", function ()
    yank_path(false)
end, { desc = "Yank absolute file path" })

vim.keymap.set("n", "<leader>tn", "<cmd>tabnew<CR>", { desc = "New tab" })

require("config.lazy")
require("config.diagnostic")

vim.cmd.colorscheme "catppuccin"
