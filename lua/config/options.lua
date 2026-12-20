-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

-- Add any additional options here
vim.opt.textwidth = 90
vim.g.mapleader = " "
vim.g.maplocalleader = ","

-- Ask to save unsaved changes when quitting
vim.opt.confirm = true

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- Completion har options
vim.g.completeopt = "menuone,noinsert"

-- [[ Setting options ]]

-- Make line numbers default
vim.opt.number = true
-- You can also add relative line numbers, to help with jumping.
--  Experiment for yourself to see if you like it!
vim.opt.relativenumber = true

-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = "a"

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2

-- Background
vim.opt.background = "light"

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false
-- Sync clipboard between OS and Neovim.
vim.opt.clipboard = "unnamedplus"

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
vim.opt.timeoutlen = 600

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Preview substitutions live, as you type!
vim.opt.inccommand = "split"

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 10

-- Folding
vim.opt.foldcolumn = "1"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true

-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Set highlight on search, but clear on pressing <Esc> in normal mode
vim.opt.hlsearch = true
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- next greatest remap ever : asbjornHaland
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])

vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]])

vim.keymap.set("n", "Q", "<nop>")

vim.keymap.set("n", "<leader>wl", "<C-w><C-l>")
vim.keymap.set("n", "<leader>wh", "<C-w><C-h>")
vim.keymap.set("n", "<leader>wj", "<C-w><C-j>")
vim.keymap.set("n", "<leader>wk", "<C-w><C-k>")
vim.keymap.set("n", "<leader>wo", "<C-w><C-w>")
vim.keymap.set("n", "<leader>w0", "<C-w><C-q>")
vim.keymap.set("n", "<leader>w1", "<C-w><C-o>")

-- Undo tree
vim.cmd("packadd nvim.undotree")
vim.keymap.set("n", "<leader>U", require("undotree").open)

-- Cursor shape + color per mode.
-- NOTE: in the TUI only the group's background colors the cursor; guifg/ctermfg
-- are ignored (see |'guicursor'|). :colorscheme runs `hi clear`, which would wipe
-- these groups, so they are (re)applied on every ColorScheme event.
local mode_cursor_hl = {
  CursorNormal = { bg = "#1e66f5" }, -- n-v-c-sm: block
  CursorInsert = { bg = "#40a02b" }, -- i-ci: vertical bar
  CursorOverride = { bg = "#d20f39" }, -- r-cr: underline
}

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("mode-cursor-colors", { clear = true }),
  callback = function()
    for name, hl in pairs(mode_cursor_hl) do
      vim.api.nvim_set_hl(0, name, hl)
    end
  end,
})

-- 've' is omitted: it inherits the Visual ('v') entry. 'sm' = showmatch, 'ci' =
-- command-line insert, 'cr' = command-line replace.
vim.opt.guicursor = "n-v-c-sm:block-CursorNormal,"
  .. "i-ci:ver25-CursorInsert-blinkon1,"
  .. "r-cr:hor20-CursorOverride,"
  .. "o:hor20"

vim.opt.isfname:append({ "32" })

-- Experimental UI2: floating cmdline and messages
vim.opt.cmdheight = 0
-- Since Neovim 0.13 the message timeout (ms) and cmdline height (%) live in 'messagesopt'
vim.opt.messagesopt:append({ "maxheight:50", "timeout:5000" })
require("vim._core.ui2").enable({
  enable = true,
  msg = {
    targets = {
      -- Keys are Lua patterns matched against message IDs, so "" would match everything
      default = "msg",
      empty = "cmd",
      bufwrite = "msg",
      confirm = "cmd",
      emsg = "pager",
      echo = "msg",
      echomsg = "msg",
      echoerr = "pager",
      completion = "cmd",
      ["nvim%.completion"] = "cmd",
      list_cmd = "pager",
      lua_error = "pager",
      lua_print = "msg",
      progress = "pager",
      rpc_error = "pager",
      quickfix = "msg",
      search_cmd = "cmd",
      search_count = "cmd",
      shell_cmd = "pager",
      shell_err = "pager",
      shell_out = "pager",
      shell_ret = "msg",
      undo = "msg",
      verbose = "pager",
      wildlist = "cmd",
      wmsg = "msg",
      typed_cmd = "cmd",
    },
    dialog = {
      height = 0.5,
    },
    msg = {
      height = 0.3,
    },
    pager = {
      height = 0.5,
    },
  },
})
