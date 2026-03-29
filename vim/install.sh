#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== Vim 설정 설치 ==="

# 1. vim 디렉토리 생성
echo "vim 디렉토리 생성..."
mkdir -p ~/.vim/swap
mkdir -p ~/.vim/undo

# 2. vim-plug 설치
if [ ! -f ~/.vim/autoload/plug.vim ]; then
    echo "vim-plug 설치..."
    curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
        https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
else
    echo "vim-plug 이미 설치됨"
fi

# 3. .vimrc 심볼릭 링크
if [ -f ~/.vimrc ] && [ ! -L ~/.vimrc ]; then
    echo "기존 .vimrc 백업 → ~/.vimrc.bak"
    mv ~/.vimrc ~/.vimrc.bak
fi
ln -sf "$SCRIPT_DIR/vimrc" ~/.vimrc
echo ".vimrc 심볼릭 링크 생성 완료"

# 4. 플러그인 설치
echo "vim 플러그인 설치..."
vim -es -u ~/.vimrc +PlugInstall +qall 2>/dev/null || true

echo ""
echo "=== 설치 완료 ==="
echo "심볼릭 링크: ~/.vimrc → $SCRIPT_DIR/vimrc"
