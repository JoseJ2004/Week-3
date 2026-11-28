-- Milestone 7: Roles and least-privilege grants | Jose Joao
-- Run as an account allowed to CREATE ROLE and GRANT privileges.
-- This file deliberately contains NO user accounts or passwords.
-- Roles are not login accounts; assign them to real accounts separately.
USE equipment_checkout;

CREATE ROLE IF NOT EXISTS 'equipment_reporter', 'equipment_operator';

-- Report-only role: SELECT only (no write privileges).
-- Underlying table SELECT is necessary for SQL SECURITY INVOKER views.
GRANT SELECT ON equipment_checkout.* TO 'equipment_reporter';

-- Operational role: can read and enter/modify day-to-day checkout data.
-- No DELETE, DROP, ALTER, CREATE USER, or GRANT OPTION privileges.
GRANT SELECT ON equipment_checkout.* TO 'equipment_operator';
GRANT INSERT, UPDATE ON equipment_checkout.checkout TO 'equipment_operator';

-- Verify role privileges as administrator:
-- SHOW GRANTS FOR 'equipment_reporter';
-- SHOW GRANTS FOR 'equipment_operator';

-- After creating individual login accounts securely OUTSIDE this repository,
-- assign roles as an administrator, e.g. using actual provisioned account names:
-- GRANT 'equipment_reporter' TO 'some_report_login'@'localhost';
-- GRANT 'equipment_operator' TO 'some_staff_login'@'localhost';
-- SET DEFAULT ROLE 'equipment_reporter' TO 'some_report_login'@'localhost';
-- SET DEFAULT ROLE 'equipment_operator' TO 'some_staff_login'@'localhost';
-- Never save account credentials or secret provisioning commands to GitHub.
