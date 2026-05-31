" Kali 风格的 vim-airline 主题
" 复刻 oh-my-zsh kali 主题的配色：普通=绿/蓝，root/replace=红
" 调色板格式: [ guifg, guibg, ctermfg, ctermbg ]

let g:airline#themes#kali#palette = {}

" 颜色常量
let s:green  = ['#00d75f', 41]
let s:blue   = ['#5f87ff', 69]
let s:red    = ['#ff5f5f', 203]
let s:yellow = ['#d7af00', 178]
let s:fgdim  = ['#9e9e9e', 247]
let s:bgmid  = ['#303030', 236]
let s:bgdark = ['#1c1c1c', 234]
let s:black  = ['#080808', 232]

" ── Normal 模式：绿色（对应 Kali 普通用户的绿框）────────────
let g:airline#themes#kali#palette.normal = {
  \ 'airline_a': [ s:black[0],  s:green[0],  s:black[1],  s:green[1]  ],
  \ 'airline_b': [ s:green[0],  s:bgmid[0],  s:green[1],  s:bgmid[1]  ],
  \ 'airline_c': [ s:fgdim[0],  s:bgdark[0], s:fgdim[1],  s:bgdark[1] ] }
let g:airline#themes#kali#palette.normal_modified = {
  \ 'airline_c': [ s:yellow[0], s:bgdark[0], s:yellow[1], s:bgdark[1] ] }

" ── Insert 模式：蓝色（对应 Kali 用户名的蓝）─────────────────
let g:airline#themes#kali#palette.insert = {
  \ 'airline_a': [ s:black[0],  s:blue[0],   s:black[1],  s:blue[1]   ],
  \ 'airline_b': [ s:blue[0],   s:bgmid[0],  s:blue[1],   s:bgmid[1]  ],
  \ 'airline_c': [ s:fgdim[0],  s:bgdark[0], s:fgdim[1],  s:bgdark[1] ] }
let g:airline#themes#kali#palette.insert_modified =
  \ g:airline#themes#kali#palette.normal_modified

" ── Replace 模式：红色（对应 Kali root 的红）─────────────────
let g:airline#themes#kali#palette.replace = {
  \ 'airline_a': [ s:black[0],  s:red[0],    s:black[1],  s:red[1]    ],
  \ 'airline_b': [ s:red[0],    s:bgmid[0],  s:red[1],    s:bgmid[1]  ],
  \ 'airline_c': [ s:fgdim[0],  s:bgdark[0], s:fgdim[1],  s:bgdark[1] ] }

" ── Visual 模式：黄色 ───────────────────────────────────────
let g:airline#themes#kali#palette.visual = {
  \ 'airline_a': [ s:black[0],  s:yellow[0], s:black[1],  s:yellow[1] ],
  \ 'airline_b': [ s:yellow[0], s:bgmid[0],  s:yellow[1], s:bgmid[1]  ],
  \ 'airline_c': [ s:fgdim[0],  s:bgdark[0], s:fgdim[1],  s:bgdark[1] ] }

" ── Inactive（非当前窗口）────────────────────────────────────
let g:airline#themes#kali#palette.inactive = {
  \ 'airline_a': [ s:fgdim[0],  s:bgmid[0],  s:fgdim[1],  s:bgmid[1]  ],
  \ 'airline_b': [ s:fgdim[0],  s:bgmid[0],  s:fgdim[1],  s:bgmid[1]  ],
  \ 'airline_c': [ s:fgdim[0],  s:bgdark[0], s:fgdim[1],  s:bgdark[1] ] }

" ── tabline（顶部标签页，你开了 tabline#enabled）──────────────
let g:airline#themes#kali#palette.tabline = {
  \ 'airline_tab':     [ s:green[0], s:bgmid[0],  s:green[1], s:bgmid[1]  ],
  \ 'airline_tabsel':  [ s:black[0], s:green[0],  s:black[1], s:green[1]  ],
  \ 'airline_tabtype': [ s:black[0], s:blue[0],   s:black[1], s:blue[1]   ],
  \ 'airline_tabfill': [ s:fgdim[0], s:bgdark[0], s:fgdim[1], s:bgdark[1] ],
  \ 'airline_tabmod':  [ s:black[0], s:yellow[0], s:black[1], s:yellow[1] ] }
