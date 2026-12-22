#!/usr/bin/env bash
set -euo pipefail

# Chạy trong thư mục gốc của repository và đã đăng nhập GitHub CLI (gh auth login).
labels=(
  "severity:critical"
  "severity:high"
  "severity:medium"
  "severity:low"
  "priority:P1"
  "priority:P2"
  "priority:P3"
  "priority:P4"
  "status:fixed"
  "status:retest"
  "duplicate"
  "wontfix"
)

for label in "${labels[@]}"; do
  if gh label list --search "$label" --json name --jq '.[].name' | grep -Fxq "$label"; then
    echo "Đã có nhãn: $label"
  else
    gh label create "$label" --description "Nhãn phục vụ quản lý lỗi kiểm thử" || true
    echo "Đã tạo nhãn: $label"
  fi
done

echo "Hoàn tất tạo nhãn."
