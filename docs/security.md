# Milestone 7 — Security
**Student:** Jose Joao  
**Project:** Campus Equipment Checkout Database

## Design
`sql/08_security.sql` defines two **MySQL roles** with different permissions (the assignment allows either users or roles). Roles do not authenticate by themselves; real accounts must be provisioned separately and assigned the roles.

| Role | Permissions | Intended use |
|---|---|---|
| `equipment_reporter` | `SELECT` on the database (tables and views), without write access | Reporting and overdue-loan review |
| `equipment_operator` | `SELECT` on database tables/views; `INSERT`, `UPDATE` on `checkout` | Checkout staff managing transactions |

Neither role is granted database-wide schema changes, `DELETE`, user administration, or the ability to grant rights onward. The existing checkout trigger prevents ineligible students and unavailable assets from being borrowed, and prevents reassignment of an existing checkout.

## Safeguards and limits
The views use `SQL SECURITY INVOKER`, so the reporting role receives read-only `SELECT` access to underlying tables as well as views. That means reporters can see student details in base tables, not only curated view columns. For stricter data minimization, replace this with securely managed `SQL SECURITY DEFINER` views owned by a least-privileged account, configured outside GitHub. The present approach meets the requested **read-only reporting** permission model but should not be used for confidential production data without reviewing table access.

Grant roles to separately created login accounts outside version control, set default roles, and verify with `SHOW GRANTS` and test sessions. Never store passwords or credential-bearing SQL in this repository. Keep MySQL credentials in a local password manager, keychain, or approved secret manager; use access controls on backup files.

## Demonstration checklist
1. Execute `08_security.sql` as a MySQL administrator.
2. Run `SHOW GRANTS FOR 'equipment_reporter';` and `SHOW GRANTS FOR 'equipment_operator';`.
3. Assign roles to securely provisioned accounts and test reading views, allowed updates, and disallowed changes.
4. Record outcomes in a private lab log; do not publish credentials.

**Status:** Documentation and grant scripts prepared; live role tests have not been performed here.
