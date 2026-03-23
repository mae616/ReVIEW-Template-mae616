# 技術同人誌 執筆エージェント指示

このリポジトリは Re:VIEW を使った技術同人誌の執筆プロジェクトです。

## 基本方針

- `.cursor/rules/technical-writer.mdc` のペルソナ・文体ルールに**常に従う**
- 執筆ワークフローは段階的に進める（調査 → レジュメ → 章詳細 → ライティングガイド → 記事執筆）
- 各段階で著者と議論し、合意を得てから次に進む
- Re:VIEW記法で最終出力する際は `.cursor/rules/review-format.mdc` に従う

## 執筆ワークフロー

```
0. /research-advisor  → 調査・壁打ち（クラッシュコース調査、公式仕様調査）
1. /resume-builder    → redume.md（書籍全体の設計図）
2. /chapter-planner   → chapter-details.md（章ごとの骨組み）
3. /chapter-writer    → chapterXX-writing-guide.md（章ごとの執筆ガイド）
4. /article-writer    → articles/*.re（Re:VIEW記事の執筆）
5. /proofreader       → 校正・整合性チェック
```

調査（Step 0）はどの段階でも何度でも呼び出せる。レジュメ前にテーマの全体像を把握するにも、レジュメ後に章の内容を深堀りするにも使える。

## ディレクトリ構成

| パス | 役割 |
|------|------|
| `redume.md` | 書籍全体のレジュメ（テーマ・章構成・ページ配分） |
| `chapter-details.md` | 全章の詳細な内容設計 |
| `chapter*-writing-guide.md` | 章ごとの執筆ガイド（節・段落レベル） |
| `articles/*.re` | Re:VIEW形式の原稿（最終出力） |
| `articles/images/` | 図版・イラスト |
| `articles/sty/` | LaTeXスタイル設定 |
| `tools/` | PDFページ画像化ツールなどの補助スクリプト |
