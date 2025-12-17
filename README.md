# Zenn + Claude Code テンプレート

Claude Codeを活用してZenn記事を執筆するためのテンプレートリポジトリです。

あなたの記事を分析し、文体や表現パターンを学習することで、一貫性のある記事執筆をサポートします。

## 特徴

- **スタイルガイドの自動学習**: 公開記事を分析し、あなたの文体パターンを自動で蓄積
- **スラッシュコマンド**: `/new-article`, `/write-article`, `/analyze-style` などで効率的に執筆
- **Git hookによる通知**: 記事公開時にスタイルガイド更新を促す通知

## 導入方法

### 新規でZennを始める方

1. このリポジトリを[Use this template](https://github.com/s-0-a-r/zenn-claude-writing-template/generate)でコピー
2. クローンして依存関係をインストール：
   ```bash
   git clone https://github.com/your-name/your-zenn-repo.git
   cd your-zenn-repo
   npm install
   ```
3. Lefthook（Git hook管理）をセットアップ：
   ```bash
   npx lefthook install
   ```
4. Claude Codeを起動して記事を書き始める

### 既存のZennリポジトリに導入する方

既にZenn CLIで記事を管理している場合は、セットアップスクリプトで必要なファイルだけを追加できます：

```bash
# リポジトリのルートで実行
curl -fsSL https://raw.githubusercontent.com/s-0-a-r/zenn-claude-writing-template/main/setup.sh | bash
```

または手動で以下をコピー：
- `.claude/` ディレクトリ全体
- `CLAUDE.md`
- `lefthook.yml`

その後、以下を実行：
```bash
npm install lefthook --save-dev
npx lefthook install
```

## 使い方

### スラッシュコマンド

| コマンド | 説明 |
|----------|------|
| `/new-article` | 新しい記事ファイルを作成 |
| `/write-article` | 記事を執筆（スタイルガイドを参照） |
| `/outline-article` | 記事のアウトラインを作成 |
| `/analyze-style` | 公開記事からスタイルパターンを分析 |

### ワークフロー

1. **記事を書く**: Claude Codeを起動し、`/new-article` で新規作成、`/outline-article` で構成を練り、`/write-article` で執筆
2. **公開する**: `published: true` に変更してコミット
3. **スタイル学習**: Lefthookの通知に従って `/analyze-style` を実行
4. **繰り返し**: スタイルガイドが充実し、より一貫性のある記事が書けるように

## ディレクトリ構成

```
.
├── .claude/
│   ├── commands/          # スラッシュコマンド定義
│   │   ├── analyze-style.md
│   │   ├── new-article.md
│   │   ├── outline-article.md
│   │   └── write-article.md
│   ├── style-guide/       # スタイルガイド（自動更新）
│   │   ├── 01-structure.md
│   │   ├── 02-greetings.md
│   │   └── ...
│   └── analyzed-articles  # 分析済み記事リスト
├── articles/              # Zenn記事
├── books/                 # Zenn本
├── CLAUDE.md              # Claude Code設定
├── lefthook.yml           # Git hook設定
└── package.json
```

## カスタマイズ

### スタイルガイドの初期設定

`.claude/style-guide/` 内のファイルはテンプレートになっています。
最初の数記事を書いた後に `/analyze-style` を実行すると、あなたの文体が自動で記録されます。

手動で追記することも可能です。各ファイルの `<!-- -->` コメント部分を参考に記入してください。

### publication_name の設定

所属Publicationがある場合は、`.claude/style-guide/01-structure.md` のフロントマターテンプレートを編集してください。

## 必要なツール

- [Node.js](https://nodejs.org/) (v18以上推奨)
- [Zenn CLI](https://zenn.dev/zenn/articles/install-zenn-cli)
- [Claude Code](https://claude.ai/code)
- [Lefthook](https://github.com/evilmartians/lefthook) (Git hook管理)

## ライセンス

MIT
