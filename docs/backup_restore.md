# Milestone 7 — Backup and Restore
**Student:** Jose Joao  
**Project:** Campus Equipment Checkout Database

## Goal
Back up `equipment_checkout` using MySQL's `mysqldump`, then restore it into a clean database. The following commands run in **macOS Terminal**, not the MySQL Workbench query editor. Use the local MySQL username with appropriate permissions. `-p` prompts for a password interactively; do not include a password on the command line or store it in GitHub.

## 1. Make a consistent backup
```bash
mysqldump -u root -p --single-transaction --routines --triggers --events --default-character-set=utf8mb4 equipment_checkout > equipment_checkout_backup.sql
```
Use `--single-transaction` for consistent InnoDB snapshots without long table locks. The dump includes table definitions, data, views, and triggers. `--routines` and `--events` include routines/events if any exist. **MySQL roles, users, grants, and passwords are not backed up by this per-database dump.** Reapply `08_security.sql` and securely provision logins after restoring.

## 2. Check backup file exists
```bash
ls -lh equipment_checkout_backup.sql
```
Inspect the file for expected `CREATE TABLE`, `INSERT`, and view/trigger definitions. Backups contain student email addresses and other data; keep the dump out of public GitHub. `mysqldump` may need extra privileges depending on server settings (for example `PROCESS` unless `--no-tablespaces` is used); if appropriate, add `--no-tablespaces`.

## 3. Restore into a test database
Create a clean test target. This **does not overwrite the original**:
```bash
mysql -u root -p -e "CREATE DATABASE equipment_checkout_restore CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
```
A regular `mysqldump equipment_checkout` file usually has no `CREATE DATABASE` or `USE` statement, so the following redirects it into the selected target:
```bash
mysql -u root -p equipment_checkout_restore < equipment_checkout_backup.sql
```

## 4. Verify recovery
```bash
mysql -u root -p -D equipment_checkout_restore -e "SHOW TABLES; SELECT COUNT(*) AS student_count FROM student; SELECT COUNT(*) AS equipment_count FROM equipment; SELECT COUNT(*) AS checkout_count FROM checkout;"
```
Compare counts and spot-check view output against the original database. After a verified restore, recreate/assign appropriate roles and permissions using secure admin procedures. **Do not place the backup dump, student data, or credentials in a public repository.**

## Evidence to capture
Record the terminal output for a successful dump (exit status), backup file size, successful restore, table counts, view checks, and role reconfiguration. Redact local system details or secrets before any public sharing.

**Status:** This document provides a reproducible backup-and-restore procedure; actual `mysqldump` and restore commands must be run on a live MySQL Server and are not claimed to have been executed here.
