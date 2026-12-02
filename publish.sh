#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

if [[ "$(git branch --show-current)" != main ]]; then
    printf '%s\n' '請先切換到 main 分支，再發布網站。' >&2
    exit 1
fi

git add -A
if git diff --cached --quiet; then
    printf '%s\n' '沒有新變更，將推送尚未上傳的 commit（如有）。'
else
    git diff --cached --stat
    git commit -m "${1:-Update website}"
fi

git push origin main
