#!/bin/bash
# PreToolUse[Bash] — xavfli buyruqlar nazorati
#
# Qattiq taqiq  -> exit 2. Buyruq bajarilmaydi, sabab Claude'ga qaytadi.
# Yumshoq taqiq -> permissionDecision "ask". Foydalanuvchidan tasdiq so'raladi.
#
# Qoidalar manbasi: ~/Desktop/claude/rules/security.md

input=$(cat)
cmd=$(printf '%s' "$input" | jq -r '.tool_input.command // ""')
[ -z "$cmd" ] && exit 0

deny() {
  {
    echo "TAQIQLANGAN BUYRUQ — $1"
    echo "Buyruq: $cmd"
    echo "Bu qoida ~/Desktop/claude/rules/security.md da belgilangan va chetlab o'tilmaydi."
    echo "Boshqa yo'l bilan bajarishga urinma — foydalanuvchiga ayt."
  } >&2
  exit 2
}

ask() {
  jq -n --arg r "$1" '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      permissionDecision: "ask",
      permissionDecisionReason: $r
    }
  }'
  exit 0
}

# ---------- QATTIQ TAQIQLAR ----------

# 1. Rekursiv o'chirish.
#    Ruxsat: /tmp ostidagi yo'llar va odatiy build/bog'liqlik papkalari.
if printf '%s' "$cmd" | grep -Eq '(^|[;&|[:space:]])rm[[:space:]]+-[a-zA-Z]*[rR]'; then
  targets=$(printf '%s' "$cmd" | sed -E 's/.*rm[[:space:]]+//' | tr ' ' '\n' | grep -v '^-' | grep -v '^$')
  safe=1
  while IFS= read -r t; do
    case "$t" in
      /tmp/*|/private/tmp/*) ;;
      node_modules|node_modules/|./node_modules|./node_modules/) ;;
      dist|dist/|build|build/|.next|.next/|out|out/) ;;
      .venv|.venv/|venv|venv/|__pycache__|__pycache__/|coverage|coverage/) ;;
      *) safe=0 ;;
    esac
  done <<< "$targets"
  [ "$safe" -eq 1 ] || deny "rekursiv o'chirish"
fi

# 2. find ... -delete
if printf '%s' "$cmd" | grep -Eq 'find[[:space:]].*-delete'; then
  deny "find -delete orqali ommaviy o'chirish"
fi

# 3. Maxfiy fayllarni o'qish yoki chop etish.
#    .env, .env.local, .env.production va h.k. — taqiq.
#    .env.example, .env.sample, .env.template — ruxsat (ular qiymatsiz).
#    Yo'l qo'shtirnoq ichida bo'lishi ham hisobga olinadi.
SECRET_SUFFIX='(\.(local|production|prod|dev|development|staging|test))?([[:space:]"'"'"']|$)'
if printf '%s' "$cmd" | grep -Eq "(cat|less|more|head|tail|bat|nl|xxd|strings|grep|awk|sed)[[:space:]][^|;&]*\.env${SECRET_SUFFIX}"; then
  deny "maxfiy fayl (.env) o'qish"
fi
if printf '%s' "$cmd" | grep -Eq '(cat|less|more|head|tail|bat|nl|xxd|strings)[[:space:]][^|;&]*\.(pem|key|p12)([[:space:]"'"'"']|$)'; then
  deny "maxfiy kalit faylini o'qish"
fi

# 4. chmod 777
if printf '%s' "$cmd" | grep -Eq 'chmod[[:space:]]+(-[a-zA-Z]+[[:space:]]+)?777'; then
  deny "chmod 777 — hamma uchun ochiq huquq"
fi

# ---------- YUMSHOQ TAQIQLAR (tasdiq so'raladi) ----------

if printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+push[[:space:]].*(--force|--force-with-lease|[[:space:]]-f([[:space:]]|$))'; then
  ask "git push --force tarixni qayta yozadi. Boshqa nusxalar buziladi. Davom etamizmi?"
fi

if printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+reset[[:space:]].*--hard'; then
  ask "git reset --hard commit qilinmagan barcha o'zgarishlarni yo'q qiladi. Davom etamizmi?"
fi

if printf '%s' "$cmd" | grep -Eq 'git[[:space:]]+clean[[:space:]]+-[a-zA-Z]*[fd]'; then
  ask "git clean kuzatilmagan fayllarni o'chiradi. Davom etamizmi?"
fi

if printf '%s' "$cmd" | grep -Eq 'npm[[:space:]]+publish|docker[[:space:]]+system[[:space:]]+prune'; then
  ask "Bu tashqariga ta'sir qiluvchi amal. Davom etamizmi?"
fi

# 5. Katta fayl commit'ga tushyaptimi (1 MB dan katta)
if printf '%s' "$cmd" | grep -Eq '^[[:space:]]*git[[:space:]]+commit'; then
  big=$(git diff --cached --name-only 2>/dev/null | while IFS= read -r f; do
    [ -f "$f" ] && [ "$(stat -f%z "$f" 2>/dev/null || echo 0)" -gt 1048576 ] && echo "$f"
  done)
  [ -n "$big" ] && ask "1 MB dan katta fayl(lar) commit'ga tushyapti: $(echo "$big" | tr '\n' ' ')"
fi

exit 0
