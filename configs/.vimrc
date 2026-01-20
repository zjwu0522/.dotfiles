" ==============================
" 1. 基础与显示 (让界面像个现代编辑器)
" ==============================
set nocompatible              " 关闭 Vi 兼容模式（防止古老行为）
filetype plugin indent on     " 开启文件类型检查（根据 Python/Shell 自动调整）
syntax on                     " 开启语法高亮
set number                    " 显示行号
set showcmd                   " 在右下角显示你正在输入的命令
set wildmenu                  " 命令行补全增强（按 Tab 会有菜单）
set mouse=a                   " 允许使用鼠标（不仅可以点击光标，还可以滚动滚轮）
set backspace=indent,eol,start " 允许在 Insert 模式下用退格键删除所有内容

" ==============================
" 2. 缩进与格式 (ML Researcher 核心：Python 友好)
" ==============================
set tabstop=4                 " 也就是一个 Tab 显示出来的宽度是 4 个空格
set shiftwidth=4              " 自动缩进时推 4 个空格
set expandtab                 " 极其重要：按 Tab 插入的是空格而不是 \t (Python 铁律)
set autoindent                " 换行时自动对齐上一行
set smartindent               " 智能缩进

" ==============================
" 3. 搜索体验 (解决大小写和高亮烦恼)
" ==============================
set hlsearch                  " 高亮显示搜索结果
set incsearch                 " 边输入边搜索 (实时预览)
set ignorecase                " 搜索时忽略大小写
set smartcase                 " 智能大小写：如果你输入了大写字母，则严格匹配

" ==============================
" 4. 快捷键映射 (极大提升效率)
" ==============================
" 将 Leader 键（前缀键）设置为空格，比默认的 \ 键好按一万倍
let mapleader=" "

" --- 常用操作 ---
" 这是一个神技：在插入模式连按 jj 立刻退出 (代替遥远的 Esc)
inoremap jj <Esc>

" 空格 + w 保存文件
nnoremap <Leader>w :w<CR>
" 空格 + q 退出
nnoremap <Leader>q :q<CR>
" 空格 + Q 强制退出 (不保存)
nnoremap <Leader>Q :q!<CR>

" --- 搜索清理 ---
" 搜索完后，按回车键清除那烦人的黄色高亮
nnoremap <CR> :nohlsearch<CR><CR>

" --- 窗口切换 (如果你开了分屏) ---
" 也就是 Ctrl + j/k/h/l 在窗口间移动，不用按 Ctrl+w 了
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" --- 剪贴板 ---
" 尝试使用系统剪贴板 (方便从服务器复制到本地)，如果服务器不支持也不会报错
set clipboard+=unnamedplus
