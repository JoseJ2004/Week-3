-- Milestone 7: Targeted indexes | Jose Joao
-- Run after scripts 01-05; run this file only once on a given schema.
USE equipment_checkout;

-- Accelerates overdue loan searches: open rows first, then due-date range.
CREATE INDEX idx_checkout_open_due ON checkout (return_date, due_date);

-- Supports per-student borrowing history and date ordering.
-- The existing foreign key may have created an index on student_id; this
-- composite index additionally supports ordering/filtering by checkout_date.
CREATE INDEX idx_checkout_student_date ON checkout (student_id, checkout_date);

-- Supports inventory filtering by administrative status.
CREATE INDEX idx_equipment_status ON equipment (status);

-- Existing primary/unique/foreign-key indexes are NOT duplicated here.
-- The schema already indexes IDs, unique emails, unique serial numbers,
-- and active_equipment_id for one-open-loan-per-asset integrity.

-- Compare access plans before/after indexes in the same MySQL server:
EXPLAIN SELECT checkout_id, equipment_id, due_date
FROM checkout
WHERE return_date IS NULL AND due_date < CURDATE();

EXPLAIN SELECT checkout_id, equipment_id, checkout_date
FROM checkout
WHERE student_id = 1
ORDER BY checkout_date DESC;

EXPLAIN SELECT equipment_id, equipment_name
FROM equipment
WHERE status = 'maintenance';
