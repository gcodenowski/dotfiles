--[[ ascii font - Terrace
░██    ░██
░██   ░██    ░███████  ░██    ░██ ░█████████████   ░██████   ░████████   ░███████
░███████    ░██    ░██ ░██    ░██ ░██   ░██   ░██       ░██  ░██    ░██ ░██
░██   ░██   ░█████████ ░██    ░██ ░██   ░██   ░██  ░███████  ░██    ░██  ░███████
░██    ░██  ░██        ░██   ░███ ░██   ░██   ░██ ░██   ░██  ░███   ░██        ░██
░██     ░██  ░███████   ░█████░██ ░██   ░██   ░██  ░█████░██ ░██░█████   ░███████
                              ░██                            ░██
                        ░███████                             ░██
See `:help map()`
]]

-- Wrapper for ease of use
local function map(m, k, v)
	vim.keymap.set(m, k, v, { noremap = true, silent = true })
end

-- Clear highlights on search when pressing <Esc> in normal mode
-- See `:help hlsearch`
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Diagnostic quickfix list
--'Open diagnostic [Q]uickfix list' })
map("n", "<leader>q", vim.diagnostic.setloclist)

-- Exit terminal mode, might not work in tmux etc.
map("t", "<Esc><Esc>", "<C-\\><C-n>")

-- Use hjkl to move between splits
-- See `:help wincmd` for a list of all window commands
map("n", "<C-h>", "<C-w><C-h>")
map("n", "<C-l>", "<C-w><C-l>")
map("n", "<C-j>", "<C-w><C-j>")
map("n", "<C-k>", "<C-w><C-k>")

-- Keymaps to open things:
-- Open Mason and Lazy
map("n", "<leader>m", "<cmd>Mason<CR>")
map("n", "<leader>la", "<cmd>Lazy<CR>")
map("n", "<leader>d", "<cmd>Alpha<CR>")
map("n", "<leader>r", "<cmd>reg<CR>")
map("n", "<leader>ch", "<cmd>checkhealth<CR>")

-- Choose colorscheme
map("n", "<leader>cc", "<cmd>Telescope colorscheme<CR>")

-- Center the screen on scrolling
map("n", "<C-u>", "<C-u>zz" )
map("n", "<C-d>", "<C-d>zz" )

-- Toggling diagnostics
local diagnostics_active = true

vim.keymap.set('n', '<leader>td', function()
  diagnostics_active = not diagnostics_active
  vim.diagnostic.enable(diagnostics_active) -- persists across buffer/mode changes
  vim.notify(diagnostics_active and 'Diagnostics Enabled' or 'Diagnostics Disabled',
    diagnostics_active and vim.log.levels.INFO or vim.log.levels.WARN)
end, { desc = 'Toggle diagnostics' })
