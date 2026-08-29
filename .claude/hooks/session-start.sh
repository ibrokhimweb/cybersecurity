#!/bin/bash
# SessionStart — loyiha sessiyasi boshlanganda kontekst yuklaydi.
# stdout kontekstga qo'shiladi.

ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
cd "$ROOT" 2>/dev/null || exit 0

# Sessiya boshlanish belgisi — Stop hook shundan foydalanadi
date +%s > "$ROOT/.claude/.session-start" 2>/dev/null

echo "=== $(basename "$ROOT") · $(date '+%Y-%m-%d %H:%M') ==="
echo

if [ -f "docs/STATUS.md" ]; then
  echo "--- Keyingi qadam ---"
  awk '/^## Keyingi qadam/{f=1;next} /^## /{f=0} f' docs/STATUS.md | grep -v '^[[:space:]]*$' | head -5
  echo

  blocked=$(awk '/^## Bloklangan/{f=1;next} /^## /{f=0} f' docs/STATUS.md | sed '/^```/,$d' | grep -v '^[[:space:]]*$' | grep -viE "^(—|yo'q|yoq|-)$" | head -3)
  if [ -n "$blocked" ]; then
    echo "--- Bloklangan ---"
    echo "$blocked"
    echo
  fi

  open_q=$(awk '/^## Ochiq savollar/{f=1;next} /^## /{f=0} f' docs/STATUS.md | sed '/^```/,$d' | grep -v '^[[:space:]]*$' | grep -viE "^(—|yo'q|yoq|-)$" | head -3)
  if [ -n "$open_q" ]; then
    echo "--- Ochiq savollar ---"
    echo "$open_q"
    echo
  fi
else
  echo "DIQQAT: docs/STATUS.md topilmadi — standart buzilgan."
  echo
fi

if [ -d ".git" ]; then
  branch=$(git branch --show-current 2>/dev/null)
  dirty=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  last=$(git log -1 --format='%s (%cr)' 2>/dev/null)
  echo "--- Git ---"
  echo "branch: ${branch:-?} · commit qilinmagan: $dirty"
  [ -n "$last" ] && echo "oxirgi: $last"
  echo
fi

if [ -f ".env.example" ] && [ ! -f ".env" ]; then
  # Monorepo'da ildizda .env bo'lmasligi normal — ilova/paket ichida bor-yo'qligi tekshiriladi.
  env_found=$(find . -maxdepth 3 \( -name node_modules -o -name .git -o -name .next \) -prune -o \
    -type f \( -name '.env' -o -name '.env.local' -o -name '.env.production' \) -print -quit 2>/dev/null)
  if [ -z "$env_found" ]; then
    echo "DIQQAT: .env fayli yo'q. .env.example dan nusxa olib to'ldirish kerak."
    echo
  fi
fi

if [ -f "docs/BOOTSTRAP.md" ]; then
  echo "DIQQAT: loyiha hali bootstrap qilinmagan — docs/BOOTSTRAP.md ga qarang."
fi
