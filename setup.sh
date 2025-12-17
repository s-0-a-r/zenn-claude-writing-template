#!/bin/bash
# Zenn + Claude Code セットアップスクリプト
# 既存のZennリポジトリにClaude Code設定を追加します

set -e

REPO_URL="https://raw.githubusercontent.com/s-0-a-r/zenn-claude-writing-template/main"

echo "================================================"
echo "  Zenn + Claude Code セットアップ"
echo "================================================"
echo ""

# Zennリポジトリかどうか確認
if [ ! -f "package.json" ] || ! grep -q "zenn-cli" package.json 2>/dev/null; then
  echo "警告: これはZenn CLIプロジェクトではない可能性があります。"
  read -p "続行しますか？ (y/N): " confirm
  if [ "$confirm" != "y" ] && [ "$confirm" != "Y" ]; then
    echo "セットアップを中止しました。"
    exit 1
  fi
fi

# .claudeディレクトリの作成
echo "1. .claude/ ディレクトリを作成中..."
mkdir -p .claude/commands
mkdir -p .claude/style-guide

# スタイルガイドのダウンロード
echo "2. スタイルガイドテンプレートをダウンロード中..."
for i in 01-structure 02-greetings 03-headings 04-endings 05-humor 06-tech-writing 07-self-deprecation 08-closing 09-emphasis 10-titles 11-phrases 12-checklist; do
  curl -fsSL "$REPO_URL/.claude/style-guide/$i.md" -o ".claude/style-guide/$i.md"
done

# コマンドのダウンロード
echo "3. スラッシュコマンドをダウンロード中..."
for cmd in analyze-style new-article outline-article write-article; do
  curl -fsSL "$REPO_URL/.claude/commands/$cmd.md" -o ".claude/commands/$cmd.md"
done

# analyzed-articlesファイルの作成
touch .claude/analyzed-articles

# CLAUDE.mdのダウンロード
echo "4. CLAUDE.md をダウンロード中..."
if [ -f "CLAUDE.md" ]; then
  echo "   既存のCLAUDE.mdをバックアップ: CLAUDE.md.backup"
  mv CLAUDE.md CLAUDE.md.backup
fi
curl -fsSL "$REPO_URL/CLAUDE.md" -o "CLAUDE.md"

# lefthook.ymlのダウンロード
echo "5. lefthook.yml をダウンロード中..."
if [ -f "lefthook.yml" ]; then
  echo "   既存のlefthook.ymlをバックアップ: lefthook.yml.backup"
  mv lefthook.yml lefthook.yml.backup
fi
curl -fsSL "$REPO_URL/lefthook.yml" -o "lefthook.yml"

# Lefthookのインストール確認
echo ""
echo "6. Lefthook のセットアップ..."
if ! grep -q '"lefthook"' package.json 2>/dev/null; then
  echo "   lefthook をインストール中..."
  npm install lefthook --save-dev
fi

# Lefthookのインストール
npx lefthook install

echo ""
echo "================================================"
echo "  セットアップ完了!"
echo "================================================"
echo ""
echo "次のステップ:"
echo "  1. Claude Code を起動"
echo "  2. /new-article で新しい記事を作成"
echo "  3. 記事を公開したら /analyze-style でスタイルを学習"
echo ""
echo "詳細は README.md を参照してください。"
