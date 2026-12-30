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
'n' \<Esc\> clear search highlights\
'n' \<leader\>q Open diagnostic [q]uickfix list
't' \<Esc\>\<Esc\> Exit terminal mode
'n' \<leader\>ga [g]it [a]dd\
'n' \<leader\>gc [g]it [c]ommit\
'n' \<leader\>gm [g]it commit --a[m]end
'n' \<leader\>gp [g]it [p]ull\
'n' \<leader\>gP [g]it [P]ush\
'n' \<leader\>gPl [g]it [P]ush force-with-[l]ease\
'n' ms [m]arkview [s]plitToggle\
'n' ]c Jump to next git [c]hange\
'n' [c Jump to previous git [c]hange
'n & v' \<leader\>gs [g]it[s]tage hunk\
'n & v' \<leader\>gr [g]it [r]evert hunk\
'n' \<leader\>gS [g]it [S]tage buffer\
'n' \<leader\>gR [g]it [R]eset buffer\
'n' \<leader\>gh [g]it preview [h]unk\
'n' \<leader\>gi [g]it preview hunk [i]nline\
'n' \<leader\>gb [g]it [b]lame line\
'n' \<leader\>gd [g]it [d]iff against index\
'n' \<leader\>gD [g]it [D]iff against last commit\
'n' \<leader\>gQ [g]it [Q]uickfix list (all files in repo)\
'n' \<leader\>gq [g]it hunk [q]uickfix list (all changes in this file)\
'n' \<leader\>tb [t]oggle git show [b]lame line\
'n' \<leader\>tw [t]oggle git intra-line [w]ord diff\
'o & x' ih text object [i]nside [h]unk\
'n' \<leader\>sh [s]earch [h]elp\
'n' \<leader\>sk [s]earch [k]eymapsaps\
'n' \<leader\>sf [s]earch [f]iles\
'n' \<leader\>ss [s]earch [s]elect Telescope\
'n' \<leader\>sw [s]earch current [w]ord\
'n' \<leader\>sg [s]earch by [g]rep\
'n' \<leader\>sd [s]earch [d]iagnostics\
'n' \<leader\>sr [s]earch [r]esume\
'n' \<leader\>s. [s]earch recent files ('.' for repeat)\
'n' \<leader\>sc [s]earch [c]ommands\
'n' \<leader\>\<leader\> [\<leader\>] find existing buffers
'n' \<leader\>\<leader\> \[\<leader\>\] find existing buffers\
'n' grr [g]oto [r]eferences\
'n' gri [g]oto [i]mplementation\
'n' grd [g]oto [d]efinition\
'n' gO Open Document Symbols\
'n' gW Open Worjspace Symbols\
'n' grt [g]oto [t]ype Definition\
'n' \<leader\>/ [/] Fuzzily search in current buffer\
'n' \<leader\>s/ [S]earch [/] in Open Files\
'n' \<leader\>sn [S]earch [N]eovim files\
'n & v' \<leader\>f [F]ormat buffer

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
