#!/bin/sh

if [ "$#" -lt 1 ]; then
  echo "Usage: ./Scripts/commit_day.sh YYYY-MM-DD"
  exit 1
fi

DAY="$1"
BASE="Daily/$DAY"

if [ ! -d "$BASE" ]; then
  echo "Error: daily folder not found: $BASE"
  exit 1
fi

git status --short

git add "$BASE" Mistakes/mistakes.md README.md AGENTS.md Skills Scripts

if git diff --cached --quiet; then
  echo "Nothing to commit for $DAY."
  exit 0
fi

git commit -m "Practice $DAY"
if [ "$?" -ne 0 ]; then
  echo "Error: commit failed."
  exit 1
fi

git push origin main
if [ "$?" -ne 0 ]; then
  echo "Error: push failed."
  exit 1
fi
