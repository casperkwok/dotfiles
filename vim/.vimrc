" =========================================
" Vim 配置模板 (~/.vimrc) - 终端版 MacVim 体验
" =========================================

" ----------------------------
" 基本设置
" ----------------------------
syntax on               " 开启语法高亮
set number              " 显示行号
set relativenumber      " 相对行号
set cursorline          " 高亮当前行
set ignorecase          " 搜索忽略大小写
set smartcase           " 如果包含大写则区分大小写
set incsearch           " 边输入边搜索
set hlsearch            " 高亮搜索结果

" ----------------------------
" 编辑优化
" ----------------------------
set tabstop=4           " Tab 占 4 个空格
set shiftwidth=4        " 缩进为 4 空格
set expandtab           " Tab 转为空格
set smartindent         " 智能缩进
set autoindent          " 自动对齐
set clipboard=unnamedplus " 使用系统剪贴板（需要 +clipboard 支持）

" ----------------------------
" 分屏和标签页
" ----------------------------
set splitright          " 垂直分屏在右
set splitbelow          " 水平分屏在下
set showtabline=2       " 总是显示标签页

" ----------------------------
" vim-plug 插件管理
" ----------------------------
call plug#begin('~/.vim/plugged')

" 目录树
Plug 'preservim/nerdtree'

" 状态栏美化
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

" 文件搜索
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" 主题
Plug 'morhetz/gruvbox'
Plug 'joshdick/onedark.vim'
Plug 'dracula/vim', { 'as': 'dracula' }
Plug 'altercation/vim-colors-solarized'

call plug#end()

" ----------------------------
" NERDTree 设置
" ----------------------------
" 启动 Vim 自动打开 NERDTree（可选）
"autocmd VimEnter * NERDTree
" NERDTree 快捷键
nnoremap <C-n> :NERDTreeToggle<CR>

" ----------------------------
" vim-airline 设置（Kali 风格）
" ----------------------------
let g:airline#extensions#tabline#enabled = 1
let g:airline_theme='kali'

" 关掉圆角箭头：Kali 提示符用的是方框线条而非 powerline 箭头，
" 用细分隔符更贴近 Kali 观感（想要箭头就把下面设为 1 并改 sep 字符）
let g:airline_powerline_fonts = 0
let g:airline_left_sep = ''
let g:airline_right_sep = ''
let g:airline_left_alt_sep = '│'
let g:airline_right_alt_sep = '│'

" 模式名缩写，跟 Kali 一样简洁
let g:airline_mode_map = {
  \ 'n' : 'N', 'i' : 'I', 'R' : 'R',
  \ 'v' : 'V', 'V' : 'V-L', "\<C-v>": 'V-B',
  \ 'c' : 'C', 't' : 'T' }

" ----------------------------
" 主题设置
" ----------------------------
" 开启真彩色，让 Kali 配色精确还原（终端需支持 truecolor）
if has('termguicolors')
  set termguicolors
endif
set background=dark

" Kali 风格：冷色近黑底（onedark）
let g:onedark_terminal_italics = 1
silent! colorscheme onedark

" 把当前行高亮压淡一点，贴近 Kali 终端的克制感
highlight CursorLine   cterm=NONE ctermbg=234 guibg=#1c1c1c
highlight CursorLineNr cterm=bold ctermfg=41  guifg=#00d75f
highlight LineNr       ctermfg=240 guifg=#585858

" ----------------------------
" 快捷键
" ----------------------------
" 分屏和标签页切换
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

nnoremap <C-t> :tabnew<CR>
nnoremap <C-Left> :tabprev<CR>
nnoremap <C-Right> :tabnext<CR>

" ----------------------------
" 启动提示
" echo Welcome to Terminal Vim! "
"----------------------------------

