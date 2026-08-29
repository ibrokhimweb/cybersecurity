#!/bin/bash
# PreToolUse[Write|Edit] — Core fayllarini loyiha sessiyasidan himoya qiladi.
#
# Loyiha sessiyasi Core standartini o'zgartira olmaydi.
# Registry kartasini Stop hook o'zi yangilaydi — bu yerda yozish shart emas.

input=$(cat)
path=$(printf '%s' "$input" | jq -r '.tool_input.file_path // .tool_input.path // ""')
[ -z "$path" ] && exit 0

case "$path" in
  "$HOME"/Desktop/claude/rules/*|"$HOME"/Desktop/claude/templates/*|"$HOME"/Desktop/claude/registry/*|"$HOME"/Desktop/claude/CLAUDE.md|"$HOME"/Desktop/claude/.claude/*)
    {
      echo "TAQIQ — Core fayllari loyiha sessiyasidan o'zgartirilmaydi."
      echo "Yo'l: $path"
      echo "Core standartini o'zgartirish kerak bo'lsa, ~/Desktop/claude papkasida alohida sessiya ochiladi."
      echo "Registry kartasi sessiya oxirida avtomatik yangilanadi — qo'lda yozish shart emas."
    } >&2
    exit 2
    ;;
esac

exit 0
