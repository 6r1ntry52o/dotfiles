#!/bin/bash
set -e

DOTFILES_DIR="$HOME/dotfiles"

echo "=== dotfiles セットアップ開始 ==="

# 依存ツール確認
if ! command -v brew &>/dev/null; then
  echo "Homebrew をインストール中..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if ! command -v stow &>/dev/null; then
  echo "stow をインストール中..."
  brew install stow
fi

# 各ツール設定をリンク
cd "$DOTFILES_DIR"
echo "WezTerm 設定をリンク中..."
stow wezterm

echo "Neovim 設定をリンク中..."
stow nvim

echo ""
echo "=== セットアップ完了 ==="
echo ""
echo "リンク確認:"
echo "  ~/.config/wezterm:"
ls -la ~/.config/wezterm 2>/dev/null | head -3 || echo "    (未作成)"
echo "  ~/.config/nvim:"
ls -la ~/.config/nvim 2>/dev/null | head -3 || echo "    (スケルトンのみ)"
