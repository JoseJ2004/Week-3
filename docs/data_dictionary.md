# Data Dictionary
**Student:** Jose Joao

MySQL 8.0.16+; InnoDB; `utf8mb4`. PK = primary key; FK = foreign key; UQ = unique; NN = NOT NULL. Dates are calendar dates.

| Table | Column | Type | Constraints / meaning |
|---|---|---|---|
| student | student_id | INT | PK; registered student ID |
| student | first_name | VARCHAR(60) | NN; given name |
| student | last_name | VARCHAR(60) | NN; family name |
| student | email | VARCHAR(120) | NN, UQ; contact email |
| student | birth_date | DATE | NN; date of birth |
| student | eligible | BOOLEAN | NN; default TRUE; borrowing eligibility |
| student_phone | student_id | INT | NN, PK part, FK → student.student_id |
| student_phone | phone_number | VARCHAR(25) | NN, PK part; contact number |
| category | category_id | INT | PK; category ID |
| category | category_name | VARCHAR(80) | NN, UQ; category label |
| category | description | VARCHAR(255) | Nullable; optional details |
| equipment | equipment_id | INT | PK; physical asset ID |
| equipment | category_id | INT | NN, FK → category.category_id |
| equipment | equipment_name | VARCHAR(100) | NN; asset name |
| equipment | serial_number | VARCHAR(100) | NN, UQ; asset serial |
| equipment | purchase_date | DATE | Nullable; acquisition date |
| equipment | status | ENUM | NN; available, maintenance, retired; default available |
| checkout | checkout_id | INT | PK; transaction ID |
| checkout | student_id | INT | NN, FK → student.student_id |
| checkout | equipment_id | INT | NN, FK → equipment.equipment_id |
| checkout | checkout_date | DATE | NN; loan start |
| checkout | due_date | DATE | NN; must be on/after checkout_date |
| checkout | return_date | DATE | Nullable; actual return on/after checkout_date |
| checkout | return_condition | ENUM | Nullable; good, damaged, needs_repair; paired with return_date |
| checkout | active_equipment_id | INT | Stored generated UQ; equipment_id for open loan, otherwise NULL |

IDs are supplied explicitly, not AUTO_INCREMENT. Foreign keys use restrictive default referential actions. Additional indexes and role privileges are documented in `performance.md` and `security.md`.
