# Capstone Verification
**Student:** Jose Joao

## Tests performed during package preparation
- Both Bash scripts passed `bash -n` syntax checks.
- A mock MySQL client confirmed the setup script sends all eight SQL files in order, rejects an existing schema, and that reset cancels without exact confirmation and invokes setup after confirmed drop. This is a shell-flow test only.
- A local in-memory SQLite compatibility test used the original schema with equivalent constraints and triggers, translated MySQL-specific types/view syntax, and emulated CURDATE and DATEDIFF with a fixed date of 2026-11-28.

| Local compatibility test | Result |
|---|---|
| Table row counts | 20, 25, 8, 24, 34 (111 total) |
| Query portfolio | 14/14 executed |
| Inventory view | 24 rows |
| Overdue view | 10 rows at the fixed test date |
| Index creation | 3/3 |
| Foreign key check | 0 violations |
| Invalid inserts | Ineligible borrower, unavailable asset and duplicate active loan rejected |

## Outstanding Ubuntu acceptance test
No live MySQL Server was available during package preparation. The SQL adaptation above does not validate MySQL-only DDL, role grants, actual EXPLAIN plans, or recovery. On a fresh Ubuntu MySQL server, follow README.md, record the MySQL version, setup exit status, table counts and grants, then follow backup_restore.md for an actual backup and recovery demonstration. Save a native Workbench model using workbench/README.md if needed. Do not treat local compatibility tests as evidence of those outstanding checks.
