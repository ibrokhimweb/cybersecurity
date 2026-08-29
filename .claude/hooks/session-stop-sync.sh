#!/bin/bash
# Stop — sessiya tugaganda docs/STATUS.md yangilanganini ta'minlaydi.
#
# Mantiq:
#   1. Sessiyada fayl o'zgarmagan bo'lsa — hech narsa qilinmaydi.
#   2. Fayl o'zgargan, lekin STATUS.md yangilanmagan bo'lsa — to'xtash bloklanadi.
#   3. STATUS.md yangilangan bo'lsa — Core registry kartasidagi sana yangilanadi.
#
# Faqat bir marta bloklaydi (stop_hook_active).

input=$(cat)
stop_active=$(printf '%s' "$input" | jq -r '.stop_hook_active // false')
[ "$stop_active" = "true" ] && exit 0

ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
MARKER="$ROOT/.claude/.session-start"
[ -f "$MARKER" ] || exit 0

NAME=$(basename "$ROOT")
CORE="$HOME/Desktop/claude"

# 1. Sessiyada o'zgarish bo'ldimi
changed=$(find "$ROOT" -mindepth 1 -newer "$MARKER" \
  -not -path '*/node_modules/*' -not -path '*/.git/*' -not -path '*/.claude/.session-start' \
  -not -path '*/.next/*' -not -path '*/dist/*' -not -path '*/.venv/*' \
  -type f 2>/dev/null | head -1)
[ -z "$changed" ] && exit 0

# 2. STATUS.md yangilandimi
if [ ! "$ROOT/docs/STATUS.md" -nt "$MARKER" ]; then
  {
    echo "TO'XTASH BLOKLANDI — docs/STATUS.md yangilanmagan."
    echo "Bu sessiyada fayllar o'zgardi. Ishni yakunlashdan oldin:"
    echo "  1. docs/STATUS.md — 'Keyingi qadam', 'Ustida ishlanyapti', 'Tugagan' bo'limlarini yangila"
    echo "  2. 'Oxirgi yangilanish' sanasini bugungi kunga qo'y"
    echo "  3. Muhim qaror qabul qilingan bo'lsa — docs/DECISIONS.md ga yangi yozuv qo'sh"
    echo "Formatni buzma — STATUS.md sarlavhalari o'zgarmaydi."
  } >&2
  exit 2
fi

# 3. Core registry kartasini sinxronla
CARD="$CORE/registry/$NAME.md"
if [ -f "$CARD" ]; then
  today=$(date '+%Y-%m-%d')
  next=$(awk '/^## Keyingi qadam/{f=1;next} /^## /{f=0} f && NF {print; exit}' "$ROOT/docs/STATUS.md")
  [ -z "$next" ] && next="—"

  tmp=$(mktemp)
  awk -v d="$today" -v n="$next" '
    /^\| Oxirgi yangilanish \|/ { print "| Oxirgi yangilanish | " d " |"; next }
    /^## Keyingi qadam/ { print; getline; print ""; print n; skip=1; next }
    skip && /^## / { skip=0 }
    skip { next }
    { print }
  ' "$CARD" > "$tmp" && mv "$tmp" "$CARD"
fi

exit 0
