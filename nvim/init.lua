-- ~/.config/nvim/init.lua
-- Neovim config minimal black/white style (matching waybar/SDDM)

-- ===== BASIC SETTINGS =====
vim.opt.number = true                -- Line numbers
vim.opt.relativenumber = true        -- Relative line numbers
vim.opt.mouse = 'a'                  -- Enable mouse
vim.opt.ignorecase = true            -- Case insensitive search
vim.opt.smartcase = true             -- Case sensitive if uppercase
vim.opt.hlsearch = true              -- Highlight search
vim.opt.wrap = false                 -- No line wrap
vim.opt.breakindent = true           -- Preserve indent on wrap
vim.opt.tabstop = 4                  -- Tab = 4 spaces
vim.opt.shiftwidth = 4               -- Indent = 4 spaces
vim.opt.expandtab = true             -- Use spaces instead of tabs
vim.opt.termguicolors = true         -- True color support
vim.opt.signcolumn = "yes"           -- Always show sign column
vim.opt.cursorline = true            -- Highlight current line
vim.opt.scrolloff = 8                -- Keep 8 lines visible when scrolling
vim.opt.updatetime = 250             -- Faster completion
vim.opt.timeoutlen = 300             -- Faster key sequence completion
vim.opt.clipboard = "unnamedplus"    -- System clipboard
vim.opt.undofile = true              -- Persistent undo
vim.opt.splitbelow = true            -- Horizontal splits go below
vim.opt.splitright = true            -- Vertical splits go right

-- Set leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- ===== MINIMAL BLACK/WHITE COLOR SCHEME =====
vim.cmd([[
  highlight clear
  if exists("syntax_on")
    syntax reset
  endif
  set background=dark
  let g:colors_name = "minimal-black"

  " Base colors
  highlight Normal guifg=#ffffff guibg=#000000
  highlight NormalFloat guifg=#ffffff guibg=#000000
  highlight Comment guifg=#666666 gui=italic
  highlight Constant guifg=#ffffff gui=bold
  highlight String guifg=#cccccc
  highlight Identifier guifg=#ffffff
  highlight Function guifg=#ffffff gui=bold
  highlight Statement guifg=#ffffff gui=bold
  highlight PreProc guifg=#ffffff
  highlight Type guifg=#ffffff gui=bold
  highlight Special guifg=#ffffff
  highlight Underlined guifg=#ffffff gui=underline
  highlight Error guifg=#ffffff guibg=#ff0000
  highlight Todo guifg=#000000 guibg=#ffffff gui=bold

  " UI Elements
  highlight LineNr guifg=#333333 guibg=#000000
  highlight CursorLineNr guifg=#ffffff guibg=#000000 gui=bold
  highlight CursorLine guibg=#0a0a0a
  highlight CursorColumn guibg=#0a0a0a
  highlight ColorColumn guibg=#0a0a0a
  highlight SignColumn guifg=#ffffff guibg=#000000
  highlight VertSplit guifg=#333333 guibg=#000000
  highlight StatusLine guifg=#ffffff guibg=#000000 gui=bold
  highlight StatusLineNC guifg=#666666 guibg=#000000
  highlight Pmenu guifg=#ffffff guibg=#0a0a0a
  highlight PmenuSel guifg=#000000 guibg=#ffffff gui=bold
  highlight PmenuSbar guibg=#333333
  highlight PmenuThumb guibg=#666666
  highlight TabLine guifg=#666666 guibg=#000000
  highlight TabLineSel guifg=#ffffff guibg=#000000 gui=bold
  highlight TabLineFill guibg=#000000
  highlight Visual guibg=#1a1a1a
  highlight Search guifg=#000000 guibg=#ffffff
  highlight IncSearch guifg=#000000 guibg=#ffffff gui=bold
  highlight MatchParen guifg=#ffffff guibg=#333333 gui=bold
  highlight Folded guifg=#666666 guibg=#0a0a0a

  " Diagnostic colors
  highlight DiagnosticError guifg=#ff0000
  highlight DiagnosticWarn guifg=#ffff00
  highlight DiagnosticInfo guifg=#ffffff
  highlight DiagnosticHint guifg=#666666

  " Git colors (for gitsigns)
  highlight GitSignsAdd guifg=#ffffff
  highlight GitSignsChange guifg=#ffffff
  highlight GitSignsDelete guifg=#666666
]])

-- ===== STATUSLINE (minimal like waybar) =====
function StatusLine()
  local mode_map = {
    n = 'NORMAL',
    i = 'INSERT',
    v = 'VISUAL',
    V = 'V-LINE',
    ['\22'] = 'V-BLOCK',
    c = 'COMMAND',
    s = 'SELECT',
    S = 'S-LINE',
    ['\19'] = 'S-BLOCK',
    R = 'REPLACE',
    r = 'PROMPT',
    ['!'] = 'SHELL',
    t = 'TERMINAL',
  }
  
  local mode = vim.api.nvim_get_mode().mode
  local mode_name = mode_map[mode] or 'UNKNOWN'
  
  local file = vim.fn.expand('%:t')
  if file == '' then file = '[No Name]' end
  
  local modified = vim.bo.modified and ' [+]' or ''
  local readonly = vim.bo.readonly and ' [RO]' or ''
  
  local line = vim.fn.line('.')
  local col = vim.fn.col('.')
  local total = vim.fn.line('$')
  
  return string.format(
    ' %s │ %s%s%s %%= %d:%d/%d ',
    mode_name,
    file,
    modified,
    readonly,
    line,
    col,
    total
  )
end

vim.opt.statusline = '%!v:lua.StatusLine()'

-- ===== KEY MAPPINGS =====

-- Better window navigation
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Move to left window' })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Move to bottom window' })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Move to top window' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Move to right window' })

-- Resize windows
vim.keymap.set('n', '<C-Up>', ':resize +2<CR>', { desc = 'Increase window height' })
vim.keymap.set('n', '<C-Down>', ':resize -2<CR>', { desc = 'Decrease window height' })
vim.keymap.set('n', '<C-Left>', ':vertical resize -2<CR>', { desc = 'Decrease window width' })
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', { desc = 'Increase window width' })

-- Buffer navigation
vim.keymap.set('n', '<S-l>', ':bnext<CR>', { desc = 'Next buffer' })
vim.keymap.set('n', '<S-h>', ':bprevious<CR>', { desc = 'Previous buffer' })
vim.keymap.set('n', '<leader>bd', ':bdelete<CR>', { desc = 'Delete buffer' })

-- Clear search highlight
vim.keymap.set('n', '<Esc>', ':nohlsearch<CR>', { desc = 'Clear search highlight' })

-- Better indenting
vim.keymap.set('v', '<', '<gv', { desc = 'Indent left' })
vim.keymap.set('v', '>', '>gv', { desc = 'Indent right' })

-- Move text up and down
vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv", { desc = 'Move text down' })
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv", { desc = 'Move text up' })

-- Keep cursor centered
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Scroll down centered' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Scroll up centered' })
vim.keymap.set('n', 'n', 'nzzzv', { desc = 'Next search centered' })
vim.keymap.set('n', 'N', 'Nzzzv', { desc = 'Previous search centered' })

-- Save and quit
vim.keymap.set('n', '<leader>w', ':w<CR>', { desc = 'Save file' })
vim.keymap.set('n', '<leader>q', ':q<CR>', { desc = 'Quit' })
vim.keymap.set('n', '<leader>Q', ':qa!<CR>', { desc = 'Quit all force' })

-- Split windows
vim.keymap.set('n', '<leader>sv', ':vsplit<CR>', { desc = 'Split vertical' })
vim.keymap.set('n', '<leader>sh', ':split<CR>', { desc = 'Split horizontal' })

-- File explorer (netrw)
vim.keymap.set('n', '<leader>e', ':Explore<CR>', { desc = 'Open file explorer' })

-- File operations
vim.keymap.set('n', '<leader>fn', ':enew<CR>', { desc = 'New file' })
vim.keymap.set('n', '<leader>fs', ':w ', { desc = 'Save file as' })
vim.keymap.set('n', '<leader>fr', ':Rename ', { desc = 'Rename file' })
vim.keymap.set('n', '<leader>fd', ':Delete<CR>', { desc = 'Delete file' })
vim.keymap.set('n', '<leader>fm', ':Mkdir ', { desc = 'Create directory' })

-- ===== NETRW SETTINGS (file explorer) =====
vim.g.netrw_banner = 0           -- Hide banner
vim.g.netrw_liststyle = 3        -- Tree view
vim.g.netrw_browse_split = 0     -- Open in same window
vim.g.netrw_winsize = 25         -- Window size

-- Netrw keymaps (active in file explorer)
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'netrw',
  callback = function()
    local opts = { buffer = true, silent = true }
    -- Create file: press 'n' in netrw
    vim.keymap.set('n', 'n', ':New ', opts)
    -- Create directory: press 'm' in netrw
    vim.keymap.set('n', 'm', ':Mkdir ', opts)
    -- Delete file: press 'd' in netrw (default)
    -- Rename file: press 'R' in netrw (default)
  end,
})

-- ===== AUTO COMMANDS =====

-- Highlight on yank
vim.api.nvim_create_autocmd('TextYankPost', {
  callback = function()
    vim.highlight.on_yank({ higroup = 'Visual', timeout = 200 })
  end,
})

-- Remove trailing whitespace on save
vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = '*',
  callback = function()
    local save_cursor = vim.fn.getpos('.')
    vim.cmd([[%s/\s\+$//e]])
    vim.fn.setpos('.', save_cursor)
  end,
})

-- ===== CUSTOM COMMANDS FOR FILE OPERATIONS =====

-- Command to rename current file
vim.api.nvim_create_user_command('Rename', function(opts)
  local old_name = vim.fn.expand('%')
  local new_name = opts.args
  
  if new_name == '' then
    print('Error: Please provide a new filename')
    return
  end
  
  -- Check if file exists
  if vim.fn.filereadable(new_name) == 1 then
    print('Error: File already exists: ' .. new_name)
    return
  end
  
  -- Rename file
  vim.fn.rename(old_name, new_name)
  
  -- Delete old buffer and open new one
  vim.cmd('bdelete')
  vim.cmd('edit ' .. new_name)
  
  print('Renamed: ' .. old_name .. ' -> ' .. new_name)
end, { nargs = 1, complete = 'file' })

-- Command to delete current file
vim.api.nvim_create_user_command('Delete', function()
  local file = vim.fn.expand('%')
  
  if file == '' then
    print('Error: No file to delete')
    return
  end
  
  -- Ask for confirmation
  local choice = vim.fn.confirm('Delete file: ' .. file .. '?', '&Yes\n&No', 2)
  
  if choice == 1 then
    vim.cmd('bdelete!')
    vim.fn.delete(file)
    print('Deleted: ' .. file)
  else
    print('Deletion cancelled')
  end
end, {})

-- Command to create new file in current directory
vim.api.nvim_create_user_command('New', function(opts)
  local filename = opts.args
  
  if filename == '' then
    print('Error: Please provide a filename')
    return
  end
  
  -- Get current file directory
  local dir = vim.fn.expand('%:p:h')
  local new_file = dir .. '/' .. filename
  
  -- Check if file exists
  if vim.fn.filereadable(new_file) == 1 then
    print('Error: File already exists: ' .. new_file)
    return
  end
  
  -- Create and open new file
  vim.cmd('edit ' .. new_file)
  print('Created: ' .. new_file)
end, { nargs = 1 })

-- Command to create new directory
vim.api.nvim_create_user_command('Mkdir', function(opts)
  local dirname = opts.args
  
  if dirname == '' then
    print('Error: Please provide a directory name')
    return
  end
  
  -- Get current file directory
  local dir = vim.fn.expand('%:p:h')
  local new_dir = dir .. '/' .. dirname
  
  -- Check if directory exists
  if vim.fn.isdirectory(new_dir) == 1 then
    print('Error: Directory already exists: ' .. new_dir)
    return
  end
  
  -- Create directory
  vim.fn.mkdir(new_dir, 'p')
  print('Created directory: ' .. new_dir)
  
  -- Refresh netrw if open
  vim.cmd('redraw')
end, { nargs = 1 })

-- ===== PLUGIN MANAGER (LAZY.NVIM) - OPTIONAL =====
-- Uncomment if you want to add plugins later

--[[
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
  -- Add plugins here
  -- Example: { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" }
})
--]]

-- ===== END OF CONFIG =====
print("Minimal Black/White theme loaded ✓")