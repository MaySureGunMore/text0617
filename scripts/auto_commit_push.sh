#!/usr/bin/env bash
set -euo pipefail

repo_root="$(git rev-parse --show-toplevel 2>/dev/null || true)"
if [[ -z "$repo_root" ]]; then
  echo "請先在 Git 專案根目錄執行此腳本。"
  exit 1
fi

cd "$repo_root"

while true; do
  if [[ -n "$(git status --porcelain)" ]]; then
    timestamp="$(date '+%Y-%m-%d %H:%M:%S')"
    commit_message="auto-update ${timestamp}"

    echo "[$timestamp] 發現變更，正在加入暫存區..."
    git add -A

    echo "[$timestamp] 建立 commit: ${commit_message}"
    if git commit -m "$commit_message"; then
      echo "[$timestamp] commit 成功，準備 push..."
      if git push origin HEAD; then
        echo "[$timestamp] push 成功"
      else
        echo "[$timestamp] push 失敗，請檢查遠端設定與權限"
      fi
    else
      echo "[$timestamp] commit 失敗（可能沒有有效變更或 commit hook 阻擋）"
    fi
  fi

  sleep 2
done
