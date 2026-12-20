# Aaron's Neovim Config

## Presets
Number Line\
Relative Number Line\
Sync OS and Neovim clipboard\
Case-insensitive search\
Show preview of search and substitute\
Min 10 lines above and below cursor\
Ask to save unsaved changes\
Yank Highlighting\
Color: catppuccin-frappe\
Cursor color: Purple\
background: transparent

## Keymaps
Leader ' '\
\<Esc\> clear search highlights\
\<leader\>ga [g]it [a]dd\
\<leader\>gc [g]it [c]ommit\
\<leader\>gm [g]it commit --a[m]end
\<leader\>gp [g]it [p]ull\
\<leader\>gP [g]it [P]ush\
\<leader\>gPl [g]it [P]ush force-with-[l]ease\
]c Jump to next git [c]hange\
\<leader\>gs [g]it[s]tage hunk\
\<leader\>gr [g]it [r]evert hunk\
\<leader\>gS [g]it [S]tage buffer\
\<leader\>gR [g]it [R]eset buffer\
\<leader\>gh [g]it preview [h]unk\
\<leader\>gi [g]it preview hunk [i]nline\
\<leader\>gb [g]it [b]lame line\
\<leader\>gd [g]it [d]iff against index\
\<leader\>gD [g]it [D]iff against last commit\
\<leader\>gQ [g]it [Q]uickfix list (all files in repo)\
\<leader\>gq [g]it hunk [q]uickfix list (all changes in this file)\
\<leader\>tb [t]oggle git show [b]lame line\
\<leader\>tw [t]oggle git intra-line [w]ord diff\
ih text object [i]inside [h]unk
ms [m]arkview [s]plitToggle

## Packages
Package manager: vim.pack\
guess-indent\
gitsigns\
which-key\
smear-cursor\
todo-comments\
mini: icons, ai, surround, pairs, statusline\
dashboard\
markview\
plenary\
telescope: ui-select, fzf-native\
fidget\
nvim: lsp-config, lint ts-autotag tree-sitter, tree\
mason: mason-lspconfig manson-tool-installer\
conform\
LuaSnip\
friendly-snippets
blink\
nui

## LSPs
asm-lsp - assembly \
basedpyright - Python\
bash-language-server - bash \
clangd - c and c++\
css-lsp - css\
csskit - css\
gopls - golang\
html-lsp -- HTML\
jdtls - java\
lua-language-server - lua\
postgres-language-server - postgreSQL\
ruff - python\
rust_analyzer - rust\
stylua - lua\
typescript-language-server - typescript and javascript

## Formatters
csskit\
prettier\
prettierd\
ruff\
stylua

## Linters
csskit\
htmlhint\
postgres-language-server - postgreSQL\
ruff\
typos\
write-good\
yamllint
