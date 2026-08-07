#!/usr/bin/env bash
# install.sh — 지식 저장소 체계를 대상 폴더에 설치한다.
#
#   ./install.sh ~/Documents/내창고
#
# 하는 일:
#   1. <대상>/memory/ 를 만들고 templates/INDEX.md 를 복사한다 (있으면 건드리지 않음)
#   2. skills/ 아래 스킬이 있으면 ~/.claude/skills/ 에 설치한다 (없으면 건너뜀)
#
# 설치 후 <대상>/memory/INDEX.md 의 대괄호 부분을 손으로 채운다.
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
TARGET="${1:-}"

[ -n "$TARGET" ] || { echo "사용법: $0 <대상폴더>"; exit 1; }
[ -d "$TARGET" ] || { echo "🚨 없는 폴더다: $TARGET"; exit 1; }

# 1. 색인 스캐폴딩 — 이미 있으면 절대 덮어쓰지 않는다 (내용은 손으로 채운 것이라 복구 불가)
mkdir -p "$TARGET/memory"
if [ -e "$TARGET/memory/INDEX.md" ]; then
  echo "⏭  memory/INDEX.md 이미 있음 — 건드리지 않음"
else
  cp "$SRC/templates/INDEX.md" "$TARGET/memory/INDEX.md"
  echo "✅ $TARGET/memory/INDEX.md"
fi

# 2. 스킬 설치 — skills/ 가 비어 있으면 조용히 건너뛴다
DEST=~/.claude/skills
for d in "$SRC"/skills/*/; do
  [ -f "$d/SKILL.md" ] || continue
  name="$(basename "$d")"
  mkdir -p "$DEST"
  rsync -a --delete --exclude '.DS_Store' "$d" "$DEST/$name/"
  find "$DEST/$name" -name '*.sh' -exec chmod +x {} +
  echo "✅ $name → $DEST/$name"
done

echo
echo "다음: $TARGET/memory/INDEX.md 의 [대괄호] 부분을 채운다."
