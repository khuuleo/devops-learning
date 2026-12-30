#!/bin/bash
# ============================================================
#  cap-nhat.sh · Đẩy bài giảng mới lên GitHub
#  GitHub Pages tự cập nhật trang học sau khoảng 1–2 phút.
#  Cách dùng:   ./cap-nhat.sh "Thêm Bài 06 SSH"
#  Không ghi lời nhắn thì tự ghi "Cập nhật bài giảng <ngày giờ>".
# ============================================================
cd "$(dirname "$0")" || exit 1
MSG="${1:-Cập nhật bài giảng $(date '+%Y-%m-%d %H:%M')}"

git pull --rebase --autostash || { echo "❌ Kéo bản mới về bị lỗi, đọc thông báo phía trên."; exit 1; }
git add -A
if git diff --cached --quiet; then
  echo "✅ Không có gì mới để đẩy lên."
  exit 0
fi
echo "📦 Sẽ đẩy lên các file:"
git status --short
git commit -m "$MSG" && git push && echo "🚀 Xong. Trang học: https://khuuleo.github.io/devops-learning/ (chờ 1–2 phút)"
