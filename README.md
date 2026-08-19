# 🏥 Hospital Management System

## 📌 Project Overview

The **Hospital Management System** is a MySQL database project created to manage basic hospital information and practice SQL queries on related tables.

The project contains information about:

- Hospital departments
- Doctors
- Patients
- Appointments
- Medicines
- Prescriptions

The project was developed using **MySQL**, with SQL written and maintained in **Notepad++** and executed in **MySQL Workbench**.

---

## 🎯 Project Objectives

The main objectives of this project are:

- Create a relational hospital database.
- Store doctor and department information.
- Store patient details.
- Manage patient appointments.
- Store medicines and prescriptions.
- Establish relationships between tables using foreign keys.
- Practice SQL operations and interview-oriented queries.
- Analyze hospital data using filtering, grouping, aggregate functions, subqueries, and joins.

---

## 🛠️ Tools & Technologies

- **Database:** MySQL
- **SQL Execution:** MySQL Shell
- **SQL File Editing:** Notepad++
- **Language:** SQL

---

# 🗂️ Database Structure

The database name is:

```sql
hospital_management
```

The project contains **6 tables**.

### 1. Departments

Stores information about hospital departments.

| Column | Description |
|---|---|
| department_id | Primary key |
| department_name | Name of department |
| location | Department location |

---

### 2. Doctors

Stores information about doctors.

| Column | Description |
|---|---|
| doctor_id | Primary key |
| doctor_name | Doctor name |
| email | Doctor email |
| phone | Doctor phone |
| specialization | Medical specialization |
| experience_years | Years of experience |
| salary | Doctor salary |
| department_id | Foreign key referencing departments |

---

### 3. Patients

Stores patient information.

| Column | Description |
|---|---|
| patient_id | Primary key |
| patient_name | Patient name |
| email | Patient email |
| phone | Patient phone |
| age | Patient age |
| gender | Patient gender |
| city | Patient city |
| registration_date | Patient registration date |

---

### 4. Appointments

Stores appointment and consultation information.

| Column | Description |
|---|---|
| appointment_id | Primary key |
| patient_id | Foreign key referencing patients |
| doctor_id | Foreign key referencing doctors |
| appointment_date | Appointment date |
| status | Appointment status |
| diagnosis | Patient diagnosis |
| consultation_fee | Consultation fee |

---

### 5. Medicines

Stores medicine information.

| Column | Description |
|---|---|
| medicine_id | Primary key |
| medicine_name | Medicine name |
| category | Medicine category |
| price | Medicine price |
| stock_quantity | Available stock |

---

### 6. Prescriptions

Stores medicines prescribed for appointments.

| Column | Description |
|---|---|
| prescription_id | Primary key |
| appointment_id | Foreign key referencing appointments |
| medicine_id | Foreign key referencing medicines |
| dosage | Medicine dosage |
| duration_days | Duration of medicine |

---

# 🔗 Table Relationships

The database uses foreign keys to connect related tables.

```text
Departments
     |
     | 1 : Many
     ↓
Doctors
     |
     | 1 : Many
     ↓
Appointments
     ↑
     |
Patients

Appointments
     |
     | 1 : Many
     ↓
Prescriptions
     ↑
     |
Medicines
```

### Relationships used

- `departments.department_id` → `doctors.department_id`
- `patients.patient_id` → `appointments.patient_id`
- `doctors.doctor_id` → `appointments.doctor_id`
- `appointments.appointment_id` → `prescriptions.appointment_id`
- `medicines.medicine_id` → `prescriptions.medicine_id`

---

# 📊 Data Included

The project includes sample data for:

- **5 departments**
- **6 doctors**
- **8 patients**
- **10 appointments**
- **6 medicines**
- **8 prescriptions**

The project also includes data modification through an `UPDATE` statement and data removal through a `DELETE` statement.

---

# 💻 SQL Concepts Used

Based on the SQL files in this project, the following SQL concepts were practiced.

## 1. Database Creation

```sql
DROP DATABASE IF EXISTS hospital_management;

CREATE DATABASE hospital_management;

USE hospital_management;
```

---

## 2. Table Creation

The project uses:

```sql
CREATE TABLE
```

for creating all six tables.

---

## 3. Constraints

The project uses several constraints:

- `PRIMARY KEY`
- `AUTO_INCREMENT`
- `NOT NULL`
- `UNIQUE`
- `CHECK`
- `DEFAULT`
- `FOREIGN KEY`

Example:

```sql
salary DECIMAL(10,2) CHECK (salary >= 0)
```

---

## 4. INSERT

Sample hospital data is inserted using:

```sql
INSERT INTO
```

for departments, doctors, patients, appointments, medicines, and prescriptions.

---

## 5. SELECT

The project uses `SELECT` queries to display table data.

Example:

```sql
SELECT * FROM patients;
```

---

## 6. UPDATE

A doctor's salary is updated using:

```sql
UPDATE doctors
SET salary = 125000
WHERE doctor_id = 1;
```

---

## 7. DELETE

A prescription record is deleted using:

```sql
DELETE FROM prescriptions
WHERE prescription_id = 8;
```

---

## 8. ORDER BY

Appointments are sorted by appointment date:

```sql
SELECT *
FROM appointments
ORDER BY appointment_date;
```

---

## 9. COUNT()

The project counts appointments by diagnosis:

```sql
SELECT diagnosis,
       COUNT(*) AS PATIENT_NUMBER
FROM appointments
GROUP BY diagnosis;
```

---

## 10. GROUP BY

The project groups doctors by specialization:

```sql
SELECT specialization,
       AVG(salary) AS avg_salary
FROM doctors
GROUP BY specialization;
```

---

## 11. HAVING

The project filters grouped results using `HAVING`:

```sql
SELECT specialization,
       AVG(salary) AS avg_salary
FROM doctors
GROUP BY specialization
HAVING AVG(salary) > 100000;
```

This finds specializations whose average doctor salary is greater than `100000`.

---

## 12. CASE

The project uses `CASE` to categorize patients by age.

```sql
SELECT *,
       CASE
           WHEN age BETWEEN 1 AND 30 THEN 'YOUNG'
           WHEN age BETWEEN 31 AND 60 THEN 'MIDDLE AGED'
           ELSE 'OLD'
       END AS AGE_CATEGORY
FROM patients;
```

The categories are:

- `YOUNG`
- `MIDDLE AGED`
- `OLD`

---

## 13. Subquery

The project finds doctors whose salary is greater than the average doctor salary:

```sql
SELECT doctor_name,
       specialization,
       salary
FROM doctors
WHERE salary > (
    SELECT AVG(salary)
    FROM doctors
);
```

The inner query calculates the average salary, and the outer query finds doctors earning more than that average.

---

## 14. INNER JOIN

The project combines patient, appointment, and doctor information:

```sql
SELECT
    p.patient_name,
    d.doctor_name,
    d.specialization
FROM patients p
INNER JOIN appointments a
    ON p.patient_id = a.patient_id
INNER JOIN doctors d
    ON a.doctor_id = d.doctor_id;
```

This connects patients with their appointments and doctors.

---

## 15. LEFT JOIN

The project attempts to identify doctors without appointments:

```sql
SELECT d.doctor_name
FROM doctors d
LEFT JOIN appointments a
    ON d.doctor_id = a.doctor_id
WHERE a.appointment_id IS NULL;
```

This is useful for finding doctors who currently have no matching appointment records.

---

# 📚 SQL Topics NOT Used in the Current Project

The current SQL files **do not contain implementations** of the following concepts:

- CTE (`WITH`)
- Views
- Indexes
- `RANK()`
- `DENSE_RANK()`
- `ROW_NUMBER()`
- `PARTITION BY`
- Transactions (`START TRANSACTION`, `COMMIT`, `ROLLBACK`)

These concepts are therefore **not listed as completed features of this project**.

They can be added later if the project needs more advanced SQL functionality.

---

# ▶️ How to Run the Project

## Step 1 — Open Notepad++

Create/open:

```text
queries.sql
```

or

```text
queries1.sql
```

---

## Step 2 — Open MySQL shell

Connect to your MySQL server.

---

## Step 3 — Create the database and tables

Run the database and `CREATE TABLE` statements first.

```sql
CREATE DATABASE hospital_management;
USE hospital_management;
```

Then execute the table creation statements.

---

## Step 4 — Insert the data

Execute the `INSERT INTO` statements in this order:

```text
Departments
      ↓
Doctors
      ↓
Patients
      ↓
Appointments
      ↓
Medicines
      ↓
Prescriptions
```

This order is important because the tables contain foreign-key relationships.

---

## Step 5 — Check the tables

```sql
SHOW TABLES;
```

Then:

```sql
SELECT * FROM departments;
SELECT * FROM doctors;
SELECT * FROM patients;
SELECT * FROM appointments;
SELECT * FROM medicines;
SELECT * FROM prescriptions;
```

---

# 📁 Project Structure

```text
Hospital-Management-System/
│
├── queries.sql
├── queries1.sql
└── README.md
```

---

# 🔍 Project Highlights

This project demonstrates practical use of:

- Relational database design
- Primary and foreign keys
- Data integrity constraints
- Data insertion
- Data updating
- Data deletion
- Filtering and sorting
- Aggregate functions
- Grouping
- `HAVING`
- `CASE`
- Subqueries
- `INNER JOIN`
- `LEFT JOIN`

---

# 🚀 Future Improvements

The project can be extended with advanced SQL features such as:

- CTEs
- Views
- Index optimization
- Transactions
- Ranking functions
- Window functions
- `PARTITION BY`
- More complex hospital analytics

These features are **possible future enhancements and are not part of the current SQL files**.

---

## 👩‍💻 Project Purpose

This project was created as a practical SQL project for learning and interview preparation. It demonstrates how a hospital's departments, doctors, patients, appointments, medicines, and prescriptions can be organized in a relational MySQL database and queried using SQL.

---

## ⭐ Conclusion

The **Hospital Management System** provides a practical environment for learning SQL using a real-world scenario. The project focuses on core and intermediate SQL concepts rather than claiming advanced features that are not currently implemented in the SQL files.
