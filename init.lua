vim.g.mapleader = " "
vim.opt.autoindent = true
vim.opt.smartindent = true
-- BOOTSTRAP LAZY.NVIM
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git  ",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- PLUGINS
require("lazy").setup({

  -- THEME: Black Metal (Dark Funeral)
  {
    "metalelf0/black-metal-theme-neovim",
    lazy = false,
    priority = 1000,
    config = function()
      require("black-metal").setup({
        theme = "dark-funeral", -- Set the theme to Dark Funeral
        variant = "dark", -- Use the dark variant
      })
      require("black-metal").load()
    end,
  },

  -- ZEN MODE (A4 feel + restore on focus)
  {
    "folke/zen-mode.nvim",
    cmd = "ZenMode",
    keys = {
      { "<leader>z", "<cmd>ZenMode<cr>", desc = "Toggle Zen Mode" },
    },
    opts = {
      plugins = {
        gitsigns = false,
        tmux = true,
      },
      window = {
        backdrop = 0.9,
        width = 0.72,   -- narrower margins, feels like A4
        height = 0.95,  -- almost full height
        options = {
          number = true,
          relativenumber = false,
          cursorline = false,
        },
      },
      on_open = function()
        -- prose-like wrapping
        vim.opt.wrap = true
        vim.opt.linebreak = true
        vim.opt.breakindent = false
        vim.opt.showbreak = ""
        vim.opt.textwidth = 0
        vim.opt.colorcolumn = ""

        -- Paragraph numbering
        vim.wo.number = true
        vim.wo.relativenumber = false
        vim.wo.numberwidth = 4
        vim.wo.statuscolumn = "%=%{v:virtnum == 0 ? v:lnum . '.' : ''} "

        -- Auto re-enter ZenMode on focus regain
        vim.api.nvim_create_autocmd("FocusGained", {
          group = vim.api.nvim_create_augroup("ZenRestore", { clear = true }),
          callback = function()
            if vim.bo.filetype ~= "" then
              vim.cmd("ZenMode")
            end
          end,
        })
      end,
      on_close = function()
        -- restore normal editing
        vim.opt.wrap = false
        vim.opt.linebreak = false
        vim.opt.breakindent = false
        vim.opt.showbreak = ""
        vim.opt.colorcolumn = ""
        vim.opt.textwidth = 0
        vim.wo.statuscolumn = ""

        -- clear autocmd so it doesn’t keep triggering
        pcall(vim.api.nvim_del_augroup_by_name, "ZenRestore")
      end,
    },
  },

  -- C / C++ LSP
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require("lspconfig")
      lspconfig.clangd.setup({})
    end,
  },

  -- MARKDOWN PREVIEW
  {
    "iamcco/markdown-preview.nvim",
    build = "cd app && npm install",
    ft = { "markdown" },
    cmd = { "MarkdownPreview", "MarkdownPreviewStop", "MarkdownPreviewToggle" },
    keys = {
      { "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", desc = "Toggle Markdown Preview" },
    },
  },

})

-- Ensure line numbers are on by default
vim.opt.number = true
vim.opt.relativenumber = true
