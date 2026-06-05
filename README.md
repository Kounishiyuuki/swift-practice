# Swift Algorithm Practice

このリポジトリは、企業コードテスト対策として、Swift でアルゴリズム基礎を毎日練習するための軽量な学習環境です。インターン選考、新卒選考、技術選考、Hireroo などのコードテストにも対応できる力をつけることを目的にしています。

Xcode プロジェクトは作らず、ターミナル上で Swift ファイルを実行します。問題、解答、レビュー、間違いログは Git で管理します。

## 重要ルール

AI には問題だけを生成してもらいます。自分で解く前に、AI に解答コードや詳しい解法を出させないでください。

解答を書いたあとに、`Skills/review_solution.md` を使ってレビューを依頼します。

## 日付ベースの管理

毎日の学習記録は `Daily/YYYY-MM-DD/` に保存します。

```text
Daily/
└── 2026-06-04/
    ├── Problems/
    │   ├── Problem01.md
    │   ├── Problem02.md
    │   └── Problem03.md
    ├── Solutions/
    │   ├── Problem01.swift
    │   ├── Problem02.swift
    │   └── Problem03.swift
    └── Review.md
```

- 問題文: `Daily/YYYY-MM-DD/Problems/`
- Swift の解答: `Daily/YYYY-MM-DD/Solutions/`
- その日のレビュー: `Daily/YYYY-MM-DD/Review.md`
- 間違いログ: `Mistakes/mistakes.md`

## 毎日の進め方

1. `Skills/generate_problem.md` のプロンプトを使って、その日のテーマに合う問題を AI に生成してもらう。
2. 問題文を `Daily/YYYY-MM-DD/Problems/ProblemXX.md` に保存する。
3. 自分で `Daily/YYYY-MM-DD/Solutions/ProblemXX.swift` に Swift の解答を書く。
4. `Scripts/run.sh` で解答を実行する。
5. `Skills/review_solution.md` のプロンプトを使って AI にレビューしてもらう。
6. レビュー結果を `Daily/YYYY-MM-DD/Review.md` に保存する。
7. `Mistakes/mistakes.md` に間違いを追記する。
8. その日の作業を Git にコミットしてプッシュする。

## 解答の実行方法

```sh
./Scripts/run.sh Daily/2026-06-04/Solutions/Problem01.swift
```

標準入力が必要な問題は、実行後にターミナルへ入力してください。

## 新しい日付フォルダの作成

日付を指定して作成します。

```sh
./Scripts/new_day.sh 2026-06-05
```

日付を省略した場合は、システム上の今日の日付で作成します。

```sh
./Scripts/new_day.sh
```

既存ファイルは上書きしません。

## コミットとプッシュ

その日の作業をまとめてコミットしてプッシュするには、次のコマンドを使います。

```sh
./Scripts/commit_day.sh 2026-06-04
```

手動で行う場合の例:

```sh
git add Daily/2026-06-04 Mistakes/mistakes.md README.md AGENTS.md Skills Scripts
git commit -m "Practice 2026-06-04"
git push origin main
```

## 学習ロードマップ

14 日間の学習テーマは `StudyPlan/roadmap.md` にあります。かなり初心者向けの入出力、if 文、for 文、配列から始め、文字列、ソート、Dictionary、Set、累積和、全探索、二分探索、BFS、DP 基礎へ段階的に進みます。
