local keymap = vim.api.nvim_set_keymap
local default_opts = { noremap = true, silent = true }
local expr_opts = { noremap = true, expr = true, silent = true }

-- Visual line wraps
keymap("n", "k", "v:count == 0 ? 'gk' : 'k'", expr_opts)
keymap("n", "j", "v:count == 0 ? 'gj' : 'j'", expr_opts)
vim.api.nvim_set_keymap('i', 'jk', '<ESC>', {noremap = true})
vim.api.nvim_set_keymap('i', 'kj', '<ESC>', {noremap = true})

vim.api.nvim_set_keymap('i', '@sc', '<!--', {noremap = true})
vim.api.nvim_set_keymap('i', '@ec', '-->', {noremap = true})

vim.api.nvim_command ("digraph -- 8212")
vim.api.nvim_command ("digraph .. 8230")

vim.api.nvim_set_keymap('i', '<<', '«', {noremap = true})
vim.api.nvim_set_keymap('i', '>>', '»', {noremap = true})

local function copy_html()
  vim.cmd("write")

  local file = vim.fn.shellescape(vim.fn.expand("%:p"))
  local command = "pandoc -f markdown -t html " .. file .. " | pbcopy"

  vim.fn.system(command)

  if vim.v.shell_error == 0 then
    vim.notify("HTML copiado al portapapeles")
  else
    vim.notify("Error al copiar HTML", vim.log.levels.ERROR)
  end
end

vim.keymap.set("n", "<leader>h", copy_html, {
  desc = "Copiar Markdown como HTML"
})
