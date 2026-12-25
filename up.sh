#!/bin/bash
# Đăng file HTML: bash /d/web-tools/up.sh <file.html> [tên-trên-web.html]
set -e
SRC=$(realpath "$1"); NAME=${2:-$(basename "$1")}
[[ $NAME =~ ^[a-z0-9-]+\.html$ ]] || { echo "Tên phải dạng chu-thuong-khong-dau.html"; exit 1; }
cd "$(dirname "$(realpath "$0")")"
git pull -q --rebase 2>/dev/null || true
cp "$SRC" "$NAME"; git add -- "$NAME"
git diff --cached --quiet || git commit -q -m "Update $NAME" -m "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>"
git push -q -u origin main
URL="https://beandesign00.github.io/tools/$NAME"
for i in $(seq 40); do curl -sf "$URL?t=$(date +%s)" | cmp -s - <(git show "HEAD:$NAME") && { echo "OK $URL"; exit 0; }; sleep 5; done
echo "Đã push nhưng web chưa cập nhật: $URL"; exit 1
