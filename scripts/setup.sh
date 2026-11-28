#!/usr/bin/env bash
# Recreate the capstone on a fresh MySQL 8.0.16+ server.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
command -v mysql >/dev/null || { echo 'Install MySQL Server and client first.' >&2; exit 1; }
# Arguments are MySQL client options, e.g. --login-path=capstone.
client=(mysql "$@")
exists=$("${client[@]}" --batch --skip-column-names -e "SELECT COUNT(*) FROM information_schema.SCHEMATA WHERE SCHEMA_NAME='equipment_checkout';")
if [[ "$exists" != 0 ]]; then
  echo 'equipment_checkout already exists. Back it up first; use scripts/reset.sh to rebuild.' >&2
  exit 1
fi
files=(01_create_database 02_create_tables 03_constraints 04_seed_data 05_queries 06_views 07_indexes 08_security)
# Run in a single client session so USE and DELIMITER directives work.
{
  for name in "${files[@]}"; do
    printf '\nSELECT '\''Running %s.sql'\'' AS setup_step;\n' "$name"
    cat "sql/$name.sql"
    printf '\n'
  done
  cat <<'SQL'
SELECT 'student' AS table_name, COUNT(*) AS row_count FROM student
UNION ALL SELECT 'student_phone', COUNT(*) FROM student_phone
UNION ALL SELECT 'category', COUNT(*) FROM category
UNION ALL SELECT 'equipment', COUNT(*) FROM equipment
UNION ALL SELECT 'checkout', COUNT(*) FROM checkout;
SELECT COUNT(*) AS inventory_view_rows FROM current_inventory;
SELECT COUNT(*) AS overdue_view_rows FROM overdue_checkouts;
SHOW GRANTS FOR 'equipment_reporter';
SHOW GRANTS FOR 'equipment_operator';
SQL
} | "${client[@]}" --show-warnings --batch
printf '\nSetup finished. Compare the displayed counts with README.md.\n'
