# Swift Algorithm Practice

このリポジトリは、Hireroo 形式のコーディングテスト対策として、Swift でアルゴリズム問題を毎日練習するための軽量な学習環境です。

Xcode プロジェクトは作らず、ターミナル上で Swift ファイルを実行します。進捗、解答、レビュー、間違いログは Git で管理します。

## 重要ルール

問題を生成するとき、AI に解答コードを出させないでください。まず自分で `Solutions/DayXX/ProblemXX.swift` に解答を書き、その後でレビューを依頼します。

## ディレクトリ構成

```text
.
├── Templates/
├── Problems/
├── Solutions/
├── Reviews/
├── Mistakes/
├── StudyPlan/
├── Skills/
└── Scripts/
```

## 毎日の進め方

1. `Skills/generate_problem.md` のプロンプトを使って、その日のテーマに合う問題を AI に生成してもらう。
2. `Problems/DayXX/ProblemXX.md` に問題文を保存する。
3. `Solutions/DayXX/ProblemXX.swift` に Swift で解答を書く。
4. `Scripts/run.sh` で解答を実行する。
5. `Skills/review_solution.md` のプロンプトを使って AI にレビューしてもらう。
6. レビュー結果を `Reviews/DayXX.md` に保存する。
7. `Mistakes/mistakes.md` に間違いを追記する。
8. その日の作業を Git にコミットする。

## 解答の実行方法

```sh
./Scripts/run.sh Solutions/Day01/Problem01.swift
```

標準入力が必要な問題は、実行後にターミナルへ入力してください。

## 次の日のフォルダ作成

```sh
./Scripts/new_day.sh Day02
```

このコマンドは `Problems/Day02`、`Solutions/Day02`、`Reviews/Day02.md` を作成します。既存ファイルは上書きしません。

## Git コミット例

```sh
git add .
git commit -m "Add Day01 algorithm practice setup"
```

日々の学習後は、次のようにコミットすると履歴を追いやすくなります。

```sh
git add Problems/Day01 Solutions/Day01 Reviews/Day01.md Mistakes/mistakes.md
git commit -m "Complete Day01 Swift algorithm practice"
```

## 学習ロードマップ

14 日間の学習テーマは `StudyPlan/roadmap.md` にあります。まずは入出力、配列、文字列、Dictionary、Set などの基礎から始め、累積和、全探索、二分探索、BFS、DP へ進みます。
