-- Milestone 7: Useful views | Jose Joao
-- Run after scripts 01-05, in MySQL 8.0.16+.
USE equipment_checkout;

-- What assets are in inventory, and which are currently checked out?
-- A LEFT JOIN retains assets that have never been borrowed.
CREATE OR REPLACE SQL SECURITY INVOKER VIEW current_inventory AS
SELECT e.equipment_id, e.equipment_name, e.serial_number,
       c.category_name, e.status AS administrative_status,
       CASE
         WHEN ch.checkout_id IS NOT NULL THEN 'checked_out'
         WHEN e.status = 'available' THEN 'available_to_borrow'
         ELSE e.status
       END AS availability,
       ch.checkout_id AS active_checkout_id,
       ch.due_date AS active_due_date
FROM equipment AS e
JOIN category AS c ON c.category_id = e.category_id
LEFT JOIN checkout AS ch
  ON ch.equipment_id = e.equipment_id AND ch.return_date IS NULL;

-- Which active checkouts are overdue, and which student should staff contact?
CREATE OR REPLACE SQL SECURITY INVOKER VIEW overdue_checkouts AS
SELECT ch.checkout_id, ch.student_id, s.first_name, s.last_name,
       s.email, e.equipment_id, e.equipment_name,
       ch.checkout_date, ch.due_date,
       DATEDIFF(CURDATE(), ch.due_date) AS days_overdue
FROM checkout AS ch
JOIN student AS s ON s.student_id = ch.student_id
JOIN equipment AS e ON e.equipment_id = ch.equipment_id
WHERE ch.return_date IS NULL AND ch.due_date < CURDATE();

-- Verification (run manually):
-- SELECT * FROM current_inventory ORDER BY equipment_id;
-- SELECT * FROM overdue_checkouts ORDER BY days_overdue DESC;
