#!/bin/sh

if [ "$#" -lt 1 ]; then
  echo "Usage: ./Scripts/new_day.sh DayXX"
  exit 1
fi

DAY="$1"

mkdir -p "Problems/$DAY" "Solutions/$DAY" "Reviews"

create_problem() {
  FILE="$1"
  if [ -e "$FILE" ]; then
    echo "Skip existing file: $FILE"
    return
  fi

  cat > "$FILE" <<'EOF'
# Title

TODO

# Difficulty

TODO

# Theme

TODO

# Problem

TODO

# Input

TODO

# Output

TODO

# Constraints

TODO

# Sample Input

```text
TODO
```

# Sample Output

```text
TODO
```

# Notes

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

create_problem "Problems/$DAY/Problem01.md"
create_problem "Problems/$DAY/Problem02.md"
create_problem "Problems/$DAY/Problem03.md"

create_solution "Solutions/$DAY/Problem01.swift"
create_solution "Solutions/$DAY/Problem02.swift"
create_solution "Solutions/$DAY/Problem03.swift"

create_review "Reviews/$DAY.md"
