#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
AME="${AME_BIN:-ame}"
DATA="${AME_DATA:-$PWD/.ame-data}"
mkdir -p "$DATA"
for f in docs/*.md; do
  "$AME" --data "$DATA" add --no-model < "$f" >/dev/null
done
echo "loaded $(ls docs/*.md | wc -l | tr -d ' ') docs into $DATA"
"$AME" --data "$DATA" ask "연차는 입사 첫 해에 몇 일이나 생기나요?"
