#!/usr/bin/env bash
# Cek kebocoran isi privat ke repo publik. Dipakai lokal (pre-push) dan oleh CI.
# Pola: ../<code>-vault/LEAK_PATTERNS.txt (lokal) atau env LEAK_PATTERNS (CI). Output hanya nama file, bukan isi.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
code="$(basename "$PWD")"
pat="$(mktemp)"; trap 'rm -f "$pat"' EXIT
if [ -n "${LEAK_PATTERNS:-}" ]; then printf '%s\n' "$LEAK_PATTERNS" > "$pat"
elif [ -f "../${code}-vault/LEAK_PATTERNS.txt" ]; then grep -v '^#' "../${code}-vault/LEAK_PATTERNS.txt" | sed '/^$/d' > "$pat"
else echo "leak-check: pola tidak ditemukan, hanya cek nama file"; : > "$pat"; fi
fail=0
if git ls-files | grep -iE '(^|/)(NORTH_STAR|STORE_LISTING|BRAND|LEAK_PATTERNS)[^/]*$|_PRIVATE|(^|/)vault/' ; then
  echo "leak-check: file privat ada di repo publik"; fail=1; fi
if [ -s "$pat" ]; then
  if git ls-files -z | xargs -0 grep -IliE -f "$pat" -- 2>/dev/null; then echo "leak-check: isi privat ditemukan di file di atas"; fail=1; fi
  if git log --format='%s%n%b' -n 300 | grep -qiE -f "$pat"; then echo "leak-check: pola privat ada di pesan commit"; fail=1; fi
  if git branch -a --format='%(refname:short)' | grep -qiE -f "$pat"; then echo "leak-check: pola privat ada di nama branch"; fail=1; fi
fi
[ "$fail" = 0 ] && echo "leak-check: bersih"
exit "$fail"
