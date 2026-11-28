-- System clipboard
vim.opt.clipboard = "unnamedplus"

-- True Color support
vim.opt.termguicolors = true

-- Leader key
vim.g.mapleader = " "

-- Basic settings
vim.opt.number = true
vim.opt.relativenumber = true

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
    })

    if vim.v.shell_error ~= 0 then
        error("Failed to install lazy.nvim")
    end
end

vim.opt.rtp:prepend(lazypath)

-- Plugins
require("lazy").setup({
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = {
            style = "night",
            transparent = true,
        },
        config = function(_, opts)
            require("tokyonight").setup(opts)
            vim.cmd.colorscheme("tokyonight")
        end,
    },

    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            delay = 300,
        },
    },

    {
        "nvim-treesitter/nvim-treesitter",
        branch = "master",
        build = ":TSUpdate",
        lazy = false,
        main = "nvim-treesitter.configs",
        opts = {
            ensure_installed = {
                "lua",
                "python",
                "bash",
                "json",
                "yaml",
                "toml",
                "markdown",
                "java",
                "kotlin",
            },
            highlight = {
                enable = true,
            },
        },
    },
})

-- Keybindings
vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", {
    desc = "Save file",
})

vim.keymap.set("n", "<leader>q", "<cmd>q<cr>", {
    desc = "Quit",
})
