# Zenn記事 プロジェクト設定

このリポジトリはZenn記事をClaude Codeと共に管理するためのテンプレートです。

## スタイルガイド

記事執筆時は `.claude/style-guide/` 配下のガイドを**必ず参照**してください。

| ファイル | 内容 |
|----------|------|
| `01-structure.md` | 記事の基本構成・フロントマター |
| `02-greetings.md` | 挨拶パターン・アイスブレイク |
| `03-headings.md` | 見出し・セクションタイトルの特徴 |
| `04-endings.md` | 文末・語尾の特徴 |
| `05-humor.md` | ネタ・ユーモア表現 |
| `06-tech-writing.md` | 技術説明の書き方 |
| `07-self-deprecation.md` | 自虐・謙遜表現 |
| `08-closing.md` | 記事の締め方 |
| `09-emphasis.md` | 強調・装飾の使い方 |
| `10-titles.md` | 記事タイトルの特徴 |
| `11-phrases.md` | よく使うフレーズ集 |
| `12-checklist.md` | 執筆チェックリスト・絵文字 |

---

## スタイルガイドの自動更新

このスタイルガイドは、新しい記事が公開されるたびに更新される仕組みになっています。

### 起動時チェック（重要）

**Claude Code起動時に必ず以下を確認してください：**

```bash
# 未分析の公開記事を検出
for file in articles/*.md; do
  if grep -q "^published: true" "$file"; then
    if [ ! -f .claude/analyzed-articles ] || ! grep -qF "$file" .claude/analyzed-articles; then
      echo "未分析: $file"
    fi
  fi
done
```

未分析の記事がある場合：
1. ユーザーに「未分析の公開記事があります。分析しますか？」と確認
2. 承認されたら `/analyze-style` を実行

### 管理ファイル

- `.claude/analyzed-articles`: 分析済み記事のリスト（バージョン管理する）
- `lefthook.yml`: post-commit hookの設定（Lefthookで管理）
- `.claude/commands/analyze-style.md`: 分析コマンドの詳細手順
