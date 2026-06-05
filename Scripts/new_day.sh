#!/bin/sh

if [ "$#" -lt 1 ]; then
  DAY="$(date +%F)"
else
  DAY="$1"
fi

BASE="Daily/$DAY"

mkdir -p "$BASE/Problems" "$BASE/Solutions"

create_problem() {
  FILE="$1"
  if [ -e "$FILE" ]; then
    echo "Skip existing file: $FILE"
    return
  fi

  cat > "$FILE" <<'EOF'
# DayXX - ProblemXX

## Title

TODO

### 問題

TODO

---

### 入力

```text
TODO
```

### 出力

```text
TODO
```

---

### 条件

* TODO

---

### 入力例 1

```text
TODO
```

### 出力例 1

```text
TODO
```

### 説明

TODO
EOF
}

create_solution() {
  FILE="$1"
  if [ -e "$FILE" ]; then
    echo "Skip existing file: $FILE"
    return
  fi

  cat > "$FILE" <<'EOF'
import Foundation

// Write your solution here.
EOF
}

create_review() {
  FILE="$1"
  if [ -e "$FILE" ]; then
    echo "Skip existing file: $FILE"
    return
  fi

  cat > "$FILE" <<'EOF'
# 解いた問題

- 

# 正解できた点

- 

# 間違えた点

- 

# Swiftで詰まった点

- 

# 計算量の反省

- 

# 今日覚えるべきパターン

- 

# 次回の復習

- 
EOF
}

create_problem "$BASE/Problems/Problem01.md"
create_problem "$BASE/Problems/Problem02.md"
create_problem "$BASE/Problems/Problem03.md"

create_solution "$BASE/Solutions/Problem01.swift"
create_solution "$BASE/Solutions/Problem02.swift"
create_solution "$BASE/Solutions/Problem03.swift"

create_review "$BASE/Review.md"
