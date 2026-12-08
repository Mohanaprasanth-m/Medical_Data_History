-- Check Table Structures
DESCRIBE patients;

DESCRIBE admissions;

DESCRIBE doctors;

DESCRIBE province_names;

-- Check the sample records of every tables.
SELECT * FROM patients LIMIT 10;

SELECT * FROM admissions LIMIT 10;

SELECT * FROM doctors LIMIT 10;

SELECT * FROM province_names LIMIT 10;

-- Check total records
SELECT 'patients' AS table_name, COUNT(*) AS total_records
FROM patients
UNION ALL
SELECT 'admissions', COUNT(*)
FROM admissions
UNION ALL
SELECT 'doctors', COUNT(*)
FROM doctors
UNION ALL
SELECT 'province_names', COUNT(*)
FROM province_names;

-- Check unique values in database
SELECT DISTINCT gender
FROM patients;

SELECT DISTINCT city
FROM patients
ORDER BY city;

SELECT DISTINCT province_id
FROM patients;

SELECT DISTINCT diagnosis
FROM admissions
ORDER BY diagnosis;

SELECT DISTINCT specialty
FROM doctors;

-- Check date ranges
SELECT
MIN(birth_date) AS earliest_birth_date,
MAX(birth_date) AS latest_birth_date
FROM patients;

SELECT
MIN(admission_date) AS first_admission,
MAX(admission_date) AS last_admission
FROM admissions;

SELECT
MIN(discharge_date) AS first_discharge,
MAX(discharge_date) AS last_discharge
FROM admissions;


