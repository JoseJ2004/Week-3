# Campus Equipment Checkout — Database Capstone

**Student:** Jose Joao  
**Platform:** Ubuntu / MySQL 8.0.16 or later

A relational database for a university equipment lending department. It tracks students, phone contacts, equipment categories, physical assets and checkout history. It includes normalized tables, integrity constraints, synthetic seed data, business queries, views, indexes and two security roles.

## Quick start on Ubuntu

Install MySQL Server (not SQLite or MariaDB) and Git on a fresh Ubuntu machine:

```bash
sudo apt update
sudo apt install mysql-server mysql-client git
sudo systemctl enable --now mysql
sudo mysql -e 'SELECT VERSION();'
```

Check that the server is MySQL 8.0.16 or newer. The Ubuntu root MySQL account commonly uses local socket authentication; if your installation uses a different administrator account, use the alternative below.

Clone the project and run the setup from its root:

```bash
git clone https://github.com/JoseJ2004/Week-3.git
cd Week-3
sudo bash scripts/setup.sh
```

For a password-authenticated administrator instead, configure a local login path (the password is prompted and not committed):

```bash
mysql_config_editor set --login-path=capstone --host=localhost --user=root --password
bash scripts/setup.sh --login-path=capstone
```

The account must be able to create the database, tables, triggers, views, indexes and roles, and grant privileges. The setup refuses to overwrite an existing database. It stops on SQL errors; DDL may already have been committed, so investigate failures before rerunning on a clean database.

## Script order

| Script | Purpose |
|---|---|
| `01_create_database.sql` | Create `equipment_checkout` |
| `02_create_tables.sql` | Create five InnoDB tables |
| `03_constraints.sql` | Add foreign keys, uniqueness, checks and triggers |
| `04_seed_data.sql` | Load 111 synthetic rows in dependency order |
| `05_queries.sql` | Execute 14 commented reporting queries |
| `06_views.sql` | Create inventory and overdue checkout views |
| `07_indexes.sql` | Add three indexes and run EXPLAIN |
| `08_security.sql` | Create and grant two roles without passwords |

The scripts can also be executed individually with the MySQL client or Workbench in numerical order, once on a fresh schema. Do not run the old root-level `schema.sql` before these scripts; it is a legacy alternative, not an additional setup step.

## Verify the installation

```bash
sudo mysql equipment_checkout -e 'SHOW FULL TABLES; SELECT COUNT(*) AS inventory_rows FROM current_inventory; SELECT COUNT(*) AS active_loans FROM checkout WHERE return_date IS NULL; SELECT COUNT(*) AS overdue_loans FROM overdue_checkouts;'
sudo mysql equipment_checkout -e 'SELECT * FROM overdue_checkouts ORDER BY days_overdue DESC;'
sudo mysql -e "SHOW GRANTS FOR 'equipment_reporter'; SHOW GRANTS FOR 'equipment_operator';"
```

Expected seed counts:

| Table | Rows |
|---|---:|
| student | 20 |
| student_phone | 25 |
| category | 8 |
| equipment | 24 |
| checkout | 34 |
| **Total** | **111** |

There are 24 inventory view rows, 22 completed loans and 12 active loans. Overdue results change with the server date. The setup script also prints the counts and role grants.

## Reset the demo database

**Warning:** This permanently deletes all records in `equipment_checkout`. Back up the database first and use only on your disposable course instance.

```bash
sudo bash scripts/reset.sh
```

Type the database name when prompted. The script drops only that database and reruns setup. Existing global role objects are retained; review role grants and account assignments separately. For a password-authenticated administrator, use `bash scripts/reset.sh --login-path=capstone`.

## Backup and recovery

Follow [backup and restore](docs/backup_restore.md) for actual `mysqldump` and recovery commands. Keep backups and credentials outside GitHub. Roles and login accounts must be managed separately from a database dump.

## Repository map

- `docs/`: proposal, requirements, business rules, data dictionary, normalization, integrity, security, performance, backup/recovery and two ERD diagrams.
- `sql/`: eight ordered SQL scripts.
- `scripts/`: Ubuntu setup and guarded reset.
- `workbench/`: instructions to reverse engineer the schema and save a native Workbench model. A native `.mwb` is not included in this package; create it using the instructions if required.
- `.gitignore`: excludes local credentials, backups and temporary files.
- `LICENSE`: academic-use copyright notice; no general open-source license is granted.

## Verification status

The package was assembled from the existing milestone files and original schema. Shell syntax and local SQL compatibility tests are documented in `docs/verification.md`. A live MySQL install on another Ubuntu machine, role login tests, and a real `mysqldump` recovery demonstration still need to be performed; no claim of live MySQL execution is made.
