# Mistake Log

| Date | Problem | Mistake | Cause | Fix | Review Date |
| --- | --- | --- | --- | --- | --- |
| 2026-06-04 | Day01 Swift基礎 | `map { Int($0)! }` の意味を最初は理解しにくかった | `split` の結果と `$0` の役割がまだ曖昧だった | 空白区切り入力を `split` し、各要素を `Int` に変換する流れを復習する | 2026-06-05 |
| 2026-06-04 | Day01 Swift基礎 | 配列入力の流れを復習する必要がある | 1行入力と複数値入力の処理が混ざりやすい | `readLine()`、`split(separator: " ")`、`map { Int($0)! }` の順で書く練習をする | 2026-06-05 |
