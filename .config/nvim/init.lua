vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.undofile = true
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 0
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  {
    "https://github.com/junegunn/fzf.vim",
    dependencies = {
        "https://github.com/junegunn/fzf",
    },
    keys = {
        { "<Leader><Leader>", "<Cmd>Files<CR>", desc = "Find files" },
        { "<Leader>,", "<Cmd>Buffers<CR>", desc = "Find buffers" },
        { "<Leader>/", "<Cmd>Rg<CR>", desc = "Search project" },
    },
  },
  {
    "https://github.com/stevearc/oil.nvim",
    config = function()
        require("oil").setup()
    end,
    keys = {
        { "-", "<Cmd>Oil<CR>", desc = "Browse files from here" },
    },
  },
  {
    "https://github.com/windwp/nvim-autopairs",
    event = "InsertEnter", -- Only load when you enter Insert mode
    config = function()
        require("nvim-autopairs").setup()
    end,
  },
  {
    "https://github.com/tpope/vim-sleuth",
    event = { "BufReadPost", "BufNewFile" }, -- Load after your file content
  },
  {
    "https://github.com/farmergreg/vim-lastplace",
    event = "BufReadPost",
  },
  {
    "https://github.com/folke/flash.nvim",
    event = "VeryLazy",
    config = function()
        require("flash").setup({
            modes = {
                search = {
                    enabled = true,
                },
                char = {
                    enabled = false,
                },
            },
        })
    end,
  },
  {
    "https://github.com/lukas-reineke/indent-blankline.nvim",
    event = { "VeryLazy" },
    config = function()
        require("ibl").setup()
    end,
  },
  {
    "https://github.com/nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    config = function()
        require("lualine").setup()
    end,
  },
  {
    "https://github.com/goolord/alpha-nvim",
    event = "VimEnter",
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")
      dashboard.section.header.val = {
        "                                              ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
        "        ⣌                                 ⣀⣀⣄⣀  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
        "        ⣿⡷⣶⣦⣤                          ⢀⣴⢾⣯⣟⡾⣽⣳⣄⡀  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
        "        ⠻⣿⣻⢧⣟⣿⡄                    ⣀⣤⣤⢿⣟⡿⣿⣼⣻⢿⣧⢿⣼⣻⣤⡀   ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
        "          ⠉⠉⣻⣾⠃                 ⣠⣴⣻⡽⣾⣽⣻⢾⣽⣳⢯⡿⡋⠚⣿⣞⡷⣯⣟⡶⣄   ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
        "          ⣠⣾⠟⠁             ⢀⣴⡶⣿⣟⡿⣞⣷⢿⣳⣯⣟⡿⣾⣽⣻⣽⡷⣦⠀⢻⣟⣷⢯⣟⣿⣳⣤⠀  ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
        "        ⢠⣾⡟⠁           ⣠⣤⣴⡾⣿⢯⣟⣷⣻⣽⢿⣽⣻⣽⡾⣽⣻⢷⣯⣟⣾⣽⣟⣷⣸⣟⣾⣟⡿⣾⡽⣯⣿⣄⠀ ⠀⠀⠀⠀⠀⠀⠀⠀⠀",
        "       ⠀⣿⡻⠀       ⣠⣴⢾⣟⡿⣯⣟⣾⣽⢯⣟⡿⣞⣯⣟⡿⣞⣯⣷⢿⣻⣽⣟⣾⣽⣳⡿⣾⣽⣳⣯⣷⣻⣽⡷⣿⣳⣯⢿⣦⠀ ⠀⠀⠀⠀⠀⠀⠀⠀",
        "        ⣿⢿⣄    ⣠⣶⢿⡿⣽⣻⡾⣿⣽⢾⣻⡾⣟⣯⣿⣻⣽⢾⣟⡿⣽⣾⣻⣽⡾⣽⣾⣳⡿⣽⡷⣯⣟⣾⢷⣻⢷⣻⣷⣻⡽⣟⣾⣇⠀ ⠀⠀⠀⠀⠀⠀⠀",
        "        ⠈⠻⢾⣻⡿⣿⣻⡿⣽⣯⣟⣯⣷⢿⣳⣯⡿⣷⣟⣯⣷⢯⣷⣟⡿⣾⣻⣽⡾⣯⡷⣟⡿⣾⣽⣻⢷⡋⢽⣟⣾⣟⣯⣿⣻⢾⠽⣟⣯⡷⣿⡄  ⠀⠀⠀⠀⠀⠀",
        "           ⠙⠓⠛⠉⣷⣯⢿⣽⢿⣽⡾⣟⣯⣷⢯⣿⣻⣽⢾⣯⣟⣷⣯⢿⣯⢷⣯⡷⣿⣳⣯⣟⡿⣾⡃⢸⣿⣽⣻⣽⢯⣿⠎⠀⠻⣟⣷⣻⣇⠀ ⠀⠀⠀⠀⠀⠀",
        "              ⢸⣿⣞⡿⣽⣻⣾⡽⣟⣷⡏⢸⣷⣻⡽⣟⣾⣽⡾⣽⣟⣾⣟⡷⣟⣯⣷⣟⣾⣟⡷⠃⣼⣟⣾⡽⣯⣟⣿⣴⡷⣦⠘⣯⣷⢿⡀ ⠀⠀⠀⠀⠀⠀",
        "              ⠈⣷⣟⡿⣽⡷⣯⣟⡿⣾⠁⢿⣷⣻⣟⣯⢿⡾⣽⣟⡾⣷⡯⣿⣻⣽⡾⣽⡾⠋⠁⠸⠿⠽⠚⠉⣥⣿⣳⣯⢿⣽⣧⣟⣾⢿⣧⠀     ⠀",
        "            ⣀⣀⣤⡿⣞⣿⢯⣟⣷⣟⣿⠋⢰⠀⠙⠓⠛⠛⠛⠛⠛⠚⠿⠷⠷⠘⢯⣷⢿⣻⣧⠘⣿⡄⠀ ⢀⣾⢿⣳⡿⣽⣻⣾⣳⣯⣟⡿⣾⣆⠀ ⠀⠀⠀⠀",
        "           ⢰⣿⣻⣽⣻⣯⣟⣯⣿⣾⠝⠁⣰⡿⠀            ⠀⠉⠻⣷⣻⢷⡈⣿⡄⢠⣾⣟⣯⡿⣽⡏⠉⣷⣟⣷⣻⢷⡜⢯⣦⠀  ⠀⠀",
        "        ⠀ ⣠⣿⢯⠗⣋⣡⣤⣤⣤⣤⣤⣴⡿⠟⠁        ⠀⢶⣶⢶⡆⢹⣿⡧⠈⣿⣯⣇⣾⠗⠀⢸⣯⡷⣿⢯⡿⠿⣻⡽⠊⠻⣯⢿⣌⠻⢷⡤   ",
        "        ⣠⣾⣿⢻⣷⣾⣿⡏⠛⠈⠉⠉⠈⠉⠀           ⠈⠋⢻⣿⣦⣥⣴⣾⡟⣾⢻⡟⠀ ⠀⠘⠋⠉⠀              ⠀",
        "       ⣾⢿⣽⠞⠙⠛⠓                      ⠘⠿⣞⠿⠛⠋⠙⠁                       ⠀",
        "                                                                    ",
        "                                                                    ",
      }
      alpha.setup(dashboard.config)
    end,
  },
})

vim.cmd("colorscheme habamax")
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
