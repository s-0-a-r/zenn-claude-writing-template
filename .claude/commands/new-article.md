# new-article: 新しい記事を初期化する

引数: `$ARGUMENTS` （slug名、省略可）

## 概要

`npx zenn new:article` で記事ファイルを生成し、対応する `src/` 配下のリサーチ用ディレクトリも同時に作成するコマンドです。

## 実行手順

### 1. 記事を生成

**引数がある場合:**

```bash
npx zenn new:article --slug $ARGUMENTS
```

**引数がない場合:**

```bash
npx zenn new:article
```

実行結果から生成されたファイル名（slug）を取得してください。

### 2. 元ネタディレクトリを作成

生成された記事のslugに対応するディレクトリを作成：

```bash
mkdir -p src/{slug}
```

### 3. リサーチファイルを作成

`src/{slug}/report.md` を以下のテンプレートで作成：

```markdown
# {slug} リサーチ

<!-- このファイルにリサーチ結果を記載してください -->
<!-- Claudeでの調査結果、参考リンク、メモなどを自由に書いてOKです -->

## 調査内容

## 参考リンク

## メモ

```

### 4. 完了報告

```
✅ 記事を初期化しました

【生成されたファイル】
- articles/{slug}.md （記事本体）
- src/{slug}/report.md （リサーチファイル）

【次のステップ】
1. src/{slug}/report.md にリサーチ結果を書く
2. /outline-article {slug} で構成案を作成
3. /write-article {slug} で記事を執筆
```

## 注意事項

- slugは半角英数字とハイフンのみ使用可能
- 既存のslugを指定した場合はzenn CLIがエラーを出すので、その旨をユーザーに伝える
