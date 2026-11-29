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
        branch = "main",
        build = ":TSUpdate",
        lazy = false,
        config = function()
            require("nvim-treesitter").install({
                "lua",
                "python",
                "bash",
                "json",
                "yaml",
                "toml",
                "markdown",
                "markdown_inline",
                "java",
                "kotlin",
                "html",
            })

            vim.api.nvim_create_autocmd("FileType", {
                callback = function(args)
                    pcall(vim.treesitter.start, args.buf)
                end,
            })
        end,
    },
    {
        "MeanderingProgrammer/render-markdown.nvim",
            ft = { "markdown" },
            dependencies = {
                "nvim-treesitter/nvim-treesitter",
                {
                    "nvim-mini/mini.icons",
                    opts = {},
                },
            },
            opts = {
                latex = {
                    enabled = false,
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

vim.keymap.set("n", "<leader>m", "<cmd>RenderMarkdown toggle<cr>", {
    desc = "Toggle Markdown rendering",
})
