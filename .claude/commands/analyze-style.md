# analyze-style: 記事からスタイルパターンを分析

## 概要

未分析の公開記事を分析し、`.claude/style-guide/` 配下のスタイルガイドを更新するコマンドです。

## 実行手順

### 1. 未分析の公開記事を検出

以下のコマンドで未分析の記事を特定してください：

```bash
# published: true の記事一覧
for file in articles/*.md; do
  if grep -q "^published: true" "$file"; then
    if [ ! -f .claude/analyzed-articles ] || ! grep -qF "$file" .claude/analyzed-articles; then
      echo "未分析: $file"
    fi
  fi
done
```

未分析の記事がない場合は「すべての公開記事は分析済みです」と報告して終了。

### 2. 記事を分析

未分析の各記事について、以下の観点で分析してください：

| 観点 | 対応ファイル |
|------|-------------|
| 新しい挨拶パターン・アイスブレイク | `02-greetings.md` |
| 新しい見出しパターン | `03-headings.md` |
| 新しい語尾・口語表現 | `04-endings.md` |
| 新しいネタ・ミーム | `05-humor.md` |
| 新しい技術説明の書き方 | `06-tech-writing.md` |
| 新しい自虐・ユーモア表現 | `07-self-deprecation.md` |
| 新しい締め方パターン | `08-closing.md` |
| 新しい強調表現 | `09-emphasis.md` |
| 新しいタイトルパターン | `10-titles.md` |
| 新しいフレーズ | `11-phrases.md` |
| 新しい絵文字の使用 | `12-checklist.md` |

### 3. 更新案を提示

発見した新しいパターンをユーザーに提示してください：

```
📝 分析結果: articles/xxxxx.md

【新しいパターン】
- アイスブレイク: 「〇〇」 → 02-greetings.md
- ネタ: 「〇〇」（元ネタ: △△） → 05-humor.md
- 語尾: 「〜やんけ」 → 04-endings.md

【更新対象ファイル】
- .claude/style-guide/02-greetings.md
- .claude/style-guide/05-humor.md

この内容でスタイルガイドを更新しますか？
```

### 4. ユーザー確認後に更新

ユーザーが承認したら：

1. `.claude/style-guide/` 配下の該当ファイルに新しいパターンを追記
2. `.claude/analyzed-articles` に分析した記事を追加：
   ```bash
   echo "articles/xxxxx.md" >> .claude/analyzed-articles
   ```

### 5. 完了報告

```
✅ 分析完了
   - .claude/style-guide/02-greetings.md を更新しました
   - .claude/style-guide/05-humor.md を更新しました
   - articles/xxxxx.md を分析済みリストに追加しました
```

## 注意事項

- 新しいパターンが見つからない場合も、分析済みリストには追加する
- 各ファイルの既存の構造・フォーマットを維持する
- 追記は該当セクションの末尾に行う
