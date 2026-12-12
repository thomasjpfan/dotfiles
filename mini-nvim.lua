vim.g.mapleader = ' '
local opt = vim.opt
opt.number = true
opt.foldenable = false
opt.ignorecase = true
opt.smartcase = true
opt.showmatch = true
opt.errorbells = false
opt.timeoutlen = 500
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true
opt.linebreak = true
opt.textwidth = 500
opt.swapfile = false
opt.wildignore:append({ '*.o', '*~', '*.pyc', '*/.git/*', '*/.hg/*', '*/.svn/*', '*/.DS_Store' })

vim.pack.add({
  { src = 'https://github.com/nvim-mini/mini.nvim', version = 'stable' },
}, { confirm = false })

opt.background = 'dark'
vim.cmd.colorscheme('unokai')
require('mini.icons').setup()
require('mini.statusline').setup()
require('mini.ai').setup()
require('mini.pairs').setup()
require('mini.move').setup()
require('mini.splitjoin').setup()
require('mini.diff').setup({ view = { style = 'sign' } })
require('mini.align').setup()
-- Leave [i and ]i to indentscope, gx to URL opening and gr to LSP.
require('mini.bracketed').setup({ indent = { suffix = '' } })
require('mini.indentscope').setup()
require('mini.operators').setup({
  exchange = { prefix = 'cx' },
  replace = { prefix = 'cr' },
})
require('mini.visits').setup()
require('mini.bufremove').setup()
require('mini.trailspace').setup()
require('mini.sessions').setup({ file = '', autowrite = false })

local map = vim.keymap.set
map({ 'n', 'x', 'o' }, '0', '^')

-- Keep vim-surround's keys, including S for a visual selection.
require('mini.surround').setup({
  mappings = {
    add = 'ys', delete = 'ds', replace = 'cs',
    find = '', find_left = '', highlight = '',
    suffix_last = '', suffix_next = '',
  },
  search_method = 'cover_or_next',
})
vim.keymap.del('x', 'ys')
map('x', 'S', [[:<C-u>lua MiniSurround.add('visual')<CR>]], { silent = true })
map('n', 'yss', 'ys_', { remap = true })

local pick = require('mini.pick')
pick.setup()
local extra = require('mini.extra')
extra.setup()
local hipatterns = require('mini.hipatterns')
hipatterns.setup({
  highlighters = {
    todo = extra.gen_highlighter.words({ 'TODO' }, 'MiniHipatternsTodo'),
    fixme = extra.gen_highlighter.words({ 'FIXME' }, 'MiniHipatternsFixme'),
    hex_color = hipatterns.gen_highlighter.hex_color(),
  },
})

map('n', '<leader>ff', pick.builtin.files, { desc = 'Find files' })
map('n', '<leader>fg', pick.builtin.grep_live, { desc = 'Live grep' })
map('n', '<leader>fb', pick.builtin.buffers, { desc = 'Find buffers' })
map('n', '<leader>fh', pick.builtin.help, { desc = 'Find help' })
map('n', '<leader>fr', extra.pickers.oldfiles, { desc = 'Recent files' })
map('n', '<leader>fv', extra.pickers.visit_paths, { desc = 'Visited paths' })
map('n', '<leader>fd', extra.pickers.diagnostic, { desc = 'Diagnostics' })
map('n', '<leader>fc', extra.pickers.colorschemes, { desc = 'Preview colorschemes' })
map('n', '<leader>gc', extra.pickers.git_commits, { desc = 'Git commits' })
map('n', '<leader>gh', extra.pickers.git_hunks, { desc = 'Git hunks' })
map('n', '<leader>bd', MiniBufremove.delete, { desc = 'Delete buffer' })
map('n', '<leader>tw', MiniTrailspace.trim, { desc = 'Trim trailing whitespace' })
map('n', '<leader>ss', function()
  vim.ui.input({ prompt = 'Session name: ' }, function(name)
    if name and name ~= '' then MiniSessions.write(name) end
  end)
end, { desc = 'Save session' })
map('n', '<leader>sr', MiniSessions.select, { desc = 'Restore session' })

local files = require('mini.files')
files.setup()
map('n', '<leader>e', function()
  if not files.close() then files.open() end
end, { desc = 'Toggle file explorer' })

local jump = require('mini.jump2d')
jump.setup({ mappings = { start_jumping = '' } })
map('n', '<leader>l', function() jump.start(jump.builtin_opts.line_start) end, { desc = 'Jump to line' })
map('n', '<leader>w', function() jump.start(jump.builtin_opts.word_start) end, { desc = 'Jump to word' })

local clue = require('mini.clue')
clue.setup({
  triggers = { { mode = 'n', keys = '<Leader>' } },
  clues = {
    { mode = 'n', keys = '<Leader>f', desc = '+Find' },
    { mode = 'n', keys = '<Leader>g', desc = '+Git' },
    { mode = 'n', keys = '<Leader>s', desc = '+Sessions' },
  },
})
