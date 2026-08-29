#!/bin/bash
# Statusline — terminal pastidagi holat satri.
# stdin'da JSON keladi, stdout'dagi bitta qator ko'rsatiladi.

input=$(cat)
dir=$(printf '%s' "$input" | jq -r '.workspace.current_dir // .cwd // ""')
model=$(printf '%s' "$input" | jq -r '.model.display_name // ""')

CORE="$HOME/Desktop/claude"

# Qayerdamiz.
# projects/ ikki qatlamli bo'lishi mumkin: <loyiha>/ yoki <domen>/<loyiha>/.
# Loyihaning belgisi — docs/STATUS.md. Uni yuqoriga qarab qidiramiz, shunda
# loyihaning ichki papkasida turganda ham nomi to'g'ri chiqadi.
proj_root() {
  p="$1"
  while [ "$p" != "$2" ] && [ "$p" != "/" ]; do
    [ -f "$p/docs/STATUS.md" ] && { printf '%s' "$p"; return 0; }
    p=$(dirname "$p")
  done
  return 1
}

case "$dir" in
  "$CORE")            loc="CORE" ;;
  "$CORE"/projects/*)
    if root=$(proj_root "$dir" "$CORE/projects"); then
      loc=$(basename "$root")
    else
      loc=$(printf '%s' "$dir" | sed -E "s|^$CORE/projects/||;s|/.*||")
    fi
    ;;
  "$CORE"/archive/*)
    if root=$(proj_root "$dir" "$CORE/archive"); then
      loc="arxiv:$(basename "$root")"
    else
      loc="arxiv:$(printf '%s' "$dir" | sed -E "s|^$CORE/archive/||;s|/.*||")"
    fi
    ;;
  *)                  loc=$(basename "$dir") ;;
esac

out="$loc"

# Git
if git -C "$dir" rev-parse --git-dir >/dev/null 2>&1; then
  branch=$(git -C "$dir" branch --show-current 2>/dev/null)
  dirty=$(git -C "$dir" status --porcelain 2>/dev/null | wc -l | tr -d ' ')
  if [ "$dirty" -gt 0 ]; then
    out="$out  ${branch}*${dirty}"
  else
    out="$out  ${branch}"
  fi
fi

# Loyiha holati
status_dir="${root:-$dir}"
if [ -f "$status_dir/docs/STATUS.md" ]; then
  # Jadval prettier bilan tekislangan bo'lishi mumkin — bo'shliqlarga bog'lanmaymiz
  st=$(grep -m1 -E '^\|[[:space:]]*Holat[[:space:]]*\|' "$status_dir/docs/STATUS.md" 2>/dev/null \
    | awk -F'|' '{gsub(/^[[:space:]]+|[[:space:]]+$/,"",$3); print $3}')
  [ -n "$st" ] && out="$out  [$st]"
  [ -f "$status_dir/docs/BOOTSTRAP.md" ] && out="$out  bootstrap kerak"
fi

# Core'da loyihalar soni
if [ "$loc" = "CORE" ]; then
  n=$(find "$CORE/projects" -maxdepth 1 -mindepth 1 -type d 2>/dev/null | wc -l | tr -d ' ')
  out="$out  ${n} loyiha"
fi

[ -n "$model" ] && out="$out  · $model"

printf '%s' "$out"
