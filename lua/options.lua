require('nvchad.options')

local o = vim.o

o.clipboard = '' -- Disable sync with system clipboard since it only creates chaos
o.cursorlineopt = 'both' -- Enable cursorline and cursorcolumn
o.guifont = 'Maple Mono NF CN:h17'
