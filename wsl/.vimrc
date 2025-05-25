" 参考 https://github.com/JunichiIto/dotfiles/blob/master/.vimrc

""""""""""""""""""""""""""""""
" 各種オプションの設定
""""""""""""""""""""""""""""""
set fenc=utf-8 " ファイルエンコード
set hidden " 保存されていないファイルがあるときでも別のファイルを開けるようにする
set showcmd " 入力中のコマンドを表示する
set noswapfile " スワップファイルは使わない
set noundofile " undoファイルは作成しない
set formatoptions=q " 勝手に改行するのを防ぐ

""""""""""""""""""""""""""""""
" インデントの設定
""""""""""""""""""""""""""""""
set autoindent " 改行時に前の行のインデントを継続する
set tabstop=2 " タブ文字の表示幅
set shiftwidth=2 " Vimが挿入するインデントの幅
set smarttab " 行頭の余白内で Tab を打ち込むと、'shiftwidth' の数だけインデントする
set expandtab " タブ入力を複数の空白入力に置き換える
set list " 不可視文字を表示する
set listchars=tab:>\ ,extends:< " タブと行の続きを可視化する

""""""""""""""""""""""""""""""
" 表示設定
""""""""""""""""""""""""""""""
set title " ウインドウのタイトルバーにファイルのパス情報等を表示する
set number " 行番号を表示する
set statusline=%<%f\ %m%r%h%w%{'['.(&fenc!=''?&fenc:&enc).']['.&ff.']'}%=%l,%c%V%8P " ステータス行に表示させる情報の指定
set showmatch " 対応する括弧やブレースを表示する
set ruler " カーソルが何行目の何列目に置かれているかを表示する
set statusline+=%{fugitive#statusline()}" ステータス行に現在のgitブランチを表示する
set background=dark " 暗い背景色に合わせた配色にする
syntax on " 構文毎に文字色を変化させる
colorscheme desert " カラースキーマの指定
highlight LineNr ctermfg=darkyellow " 行番号の色

""""""""""""""""""""""""""""""
" 検索設定
""""""""""""""""""""""""""""""
set hlsearch " 検索結果をハイライト表示する
set incsearch " 検索ワードの最初の文字を入力した時点で検索を開始する
set smartcase " 小文字のみで検索したときに大文字小文字を無視する
set ignorecase " 大文字小文字を区別しないで検索する

""""""""""""""""""""""""""""""
" メニュー設定
""""""""""""""""""""""""""""""
set wildmenu " コマンドラインモードで<Tab>キーによるファイル名補完を有効にする









" コマンドラインに使われる画面上の行数
" set cmdheight=2
" エディタウィンドウの末尾から2行目にステータスラインを常時表示させる
" set laststatus=2
" バックアップディレクトリの指定(でもバックアップは使ってない)
" set backupdir=$HOME/.vimbackup
" バッファで開いているファイルのディレクトリでエクスクローラを開始する(でもエクスプローラって使ってない)
" set browsedir=buffer
" 改行時に入力された行の末尾に合わせて次の行のインデントを増減する
" set smartindent
" カーソルを行頭、行末で止まらないようにする
" set whichwrap=b,s,h,l,<,>,[,]
" textwidthでフォーマットさせたくない
" set formatoptions=q
" クラッシュ防止（http://superuser.com/questions/810622/vim-crashes-freezes-on-specific-files-mac-osx-mavericks）
" set synmaxcol=200
" G押下時にカラム位置を保持
" set nostartofline
