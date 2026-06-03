#!/bin/sh

if [ "$#" -lt 1 ]; then
  echo "Usage: ./Scripts/run.sh <swift-file>"
  exit 1
fi

FILE="$1"

if [ ! -f "$FILE" ]; then
  echo "Error: file not found: $FILE"
  exit 1
fi

mkdir -p .build/module-cache
CLANG_MODULE_CACHE_PATH=.build/module-cache swift "$FILE"
