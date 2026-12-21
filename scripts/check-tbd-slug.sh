#!/usr/bin/env bash
set -euo pipefail

# 检查暂存的文章 frontmatter 中 slug 不能是 TBD 占位符。
# 有意的跳过可用 SKIP_TBD_SLUG_CHECK=1。
if [[ "${SKIP_TBD_SLUG_CHECK:-}" == "1" ]]; then
  echo "slug TBD 检查已跳过 (SKIP_TBD_SLUG_CHECK=1)"
  exit 0
fi

if [[ $# -eq 0 ]]; then
  echo "未提供待检查文件，跳过。"
  exit 0
fi

failed=0
for file in "$@"; do
  [[ -f "$file" ]] || continue

  slug="$(awk '
    NR == 1 {
      sub(/\r$/, "")
      if ($0 != "---") exit
      in_fm = 1
      next
    }
    { sub(/\r$/, "") }
    in_fm && $0 == "---" { exit }
    in_fm && /^slug:[[:space:]]*/ {
      sub(/^slug:[[:space:]]*/, "")
      print
      exit
    }
  ' "$file")"

  # 去掉首尾空白和引号
  slug="${slug#"${slug%%[![:space:]]*}"}"
  slug="${slug%"${slug##*[![:space:]]}"}"
  slug="${slug#\"}"; slug="${slug%\"}"
  slug="${slug#\'}"; slug="${slug%\'}"

  if [[ -n "$slug" ]] && printf '%s' "$slug" | grep -qiE '(^|[^[:alnum:]])TBD([^[:alnum:]]|$)'; then
    echo "✖ 提交被拒绝：$file 的 slug 仍为 TBD 占位符（$slug）" >&2
    failed=1
  fi
done

if [[ "$failed" -ne 0 ]]; then
  cat >&2 <<'MSG'

请将 frontmatter 中的 slug 改为正式 slug 后再提交。
如确有需要跳过检查，可执行：
    SKIP_TBD_SLUG_CHECK=1 git commit ...
MSG
  exit 1
fi

exit 0
