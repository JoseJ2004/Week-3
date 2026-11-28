#!/usr/bin/env bash
# Destructive: only use on a disposable course database after backup.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
command -v mysql >/dev/null || { echo 'MySQL client not installed.' >&2; exit 1; }
printf 'WARNING: This deletes all data in equipment_checkout on the selected server.\n'
read -r -p 'Type equipment_checkout to confirm: ' answer
[[ "$answer" == equipment_checkout ]] || { echo 'Reset cancelled.'; exit 1; }
mysql "$@" -e 'DROP DATABASE IF EXISTS equipment_checkout;'
# Existing global roles are retained; CREATE ROLE IF NOT EXISTS is safe to repeat.
exec bash scripts/setup.sh "$@"
