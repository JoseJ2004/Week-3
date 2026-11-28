# Business Rules
**Student:** Jose Joao

| Rule | Enforcement or interpretation |
|---|---|
| Every asset has exactly one category | Required category foreign key |
| Each checkout has one student and one asset | Required checkout foreign keys |
| Students and assets can have many transactions | Separate checkout table; no requirement for a parent to have a child |
| One open loan per asset | Generated `active_equipment_id` plus unique constraint |
| Only eligible students can initiate loans | BEFORE INSERT trigger |
| Checkout date cannot follow due date; return cannot precede checkout | CHECK constraints |
| Open loans have no return date or condition; returned loans have both | CHECK constraint |
| Maintenance and retired assets cannot be newly borrowed | BEFORE INSERT trigger and equipment status ENUM |
| Category may exist without assets; student may exist without loans | Parent tables independent of child rows |
| Late and overdue loans | Derived by comparing return or current date with due date |
| Existing checkout cannot change student or asset | BEFORE UPDATE trigger |
| Multiple phone numbers per student | Separate student_phone table with composite primary key |

## Limits
The unique generated column prevents simultaneous open records, not every possible overlap between backdated completed loans. Insert triggers check current eligibility and status, not their historical values. The existing update trigger prevents reassignment but does not enforce every possible lifecycle transition (such as reopening a completed loan). Those are application/workflow responsibilities in this course design. See `integrity_rules.md`.
