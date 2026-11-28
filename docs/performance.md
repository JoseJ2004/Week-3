# Milestone 7 — Performance and Indexes
**Student:** Jose Joao  
**Project:** Campus Equipment Checkout Database

## Index choices
`sql/07_indexes.sql` creates three indexes to support common queries.

| Index | Table and columns | Reason |
|---|---|---|
| `idx_checkout_open_due` | `checkout(return_date, due_date)` | Find active loans (`return_date IS NULL`) that are overdue (`due_date < CURDATE()`). The equality condition on the first field and range on the second match this index order. |
| `idx_checkout_student_date` | `checkout(student_id, checkout_date)` | Look up a student's borrowing history and order it chronologically. |
| `idx_equipment_status` | `equipment(status)` | Filter assets by administrative status, such as maintenance. |

The database already has primary-key indexes, unique indexes for student email and equipment serial numbers, foreign-key supporting indexes, and a unique index enforcing one active checkout per asset. Adding equivalent indexes would waste space and slow writes.

## Using EXPLAIN
Run `EXPLAIN` on the three example queries at the bottom of `07_indexes.sql`, before and after creating indexes if possible. Review `type`, `possible_keys`, `key`, `rows`, and `Extra` to see whether the optimizer chooses an index and whether it examines fewer rows. Index names displayed in `key` identify the selected index.

Example:
```sql
EXPLAIN SELECT checkout_id, equipment_id, due_date
FROM checkout
WHERE return_date IS NULL AND due_date < CURDATE();
```

With only about 111 synthetic records across all tables, MySQL may prefer a full scan because the tables are small. A full scan is **not** necessarily an error. These indexes are intended to help as data volume grows; the best choice depends on data distribution and actual query plans.

Indexes consume disk space and add some cost to `INSERT` and `UPDATE` operations. Keep indexes focused on actual query patterns, review plans after importing real data, and remove unused indexes if evidence warrants it.

**Status:** Index and EXPLAIN statements prepared. Measured before/after MySQL plans are not available, so no performance improvement is claimed.
