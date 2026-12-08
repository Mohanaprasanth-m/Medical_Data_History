-- Checking missing values
SELECT
COUNT(*) AS total_records,
SUM(patient_id IS NULL) AS missing_patient_id,
SUM(first_name IS NULL) AS missing_first_name,
SUM(last_name IS NULL) AS missing_last_name,
SUM(gender IS NULL) AS missing_gender,
SUM(birth_date IS NULL) AS missing_birth_date,
SUM(city IS NULL) AS missing_city,
SUM(province_id IS NULL) AS missing_province_id,
SUM(allergies IS NULL) AS missing_allergies,
SUM(height IS NULL) AS missing_height,
SUM(weight IS NULL) AS missing_weight
FROM patients;

SELECT
COUNT(*) AS total_records,
SUM(patient_id IS NULL) AS missing_patient_id,
SUM(admission_date IS NULL) AS missing_admission_date,
SUM(discharge_date IS NULL) AS missing_discharge_date,
SUM(diagnosis IS NULL) AS missing_diagnosis,
SUM(attending_doctor_id IS NULL) AS missing_doctor_id
FROM admissions;

SELECT
COUNT(*) AS total_records,
SUM(first_name IS NULL) AS missing_first_name,
SUM(last_name IS NULL) AS missing_last_name,
SUM(specialty IS NULL) AS missing_specialty
FROM doctors;

SELECT
COUNT(*) AS total_records,
SUM(province_name IS NULL) AS missing_province_name
FROM province_names;

-- Checking for a duplicates records in a tables
SELECT patient_id,
COUNT(*) AS duplicate_count
FROM patients
GROUP BY patient_id
HAVING COUNT(*) > 1;

SELECT doctor_id,
COUNT(*) AS duplicate_count
FROM doctors
GROUP BY doctor_id
HAVING COUNT(*) > 1;

SELECT patient_id,admission_date,
COUNT(*) AS duplicate_count
FROM admissions
GROUP BY patient_id, admission_date
HAVING COUNT(*) > 1;

-- Check Invalid Admission and discharge date
SELECT * FROM admissions
WHERE discharge_date < admission_date;

SELECT
COUNT(*) AS invalid_date_records
FROM admissions
WHERE discharge_date < admission_date;

-- Checking a relationship between tables
SELECT a.* FROM admissions a
LEFT JOIN patients p
ON a.patient_id = p.patient_id
WHERE p.patient_id IS NULL;

SELECT a.* FROM admissions a
LEFT JOIN doctors d
ON a.attending_doctor_id = d.doctor_id
WHERE a.attending_doctor_id IS NOT NULL
AND d.doctor_id IS NULL;

SELECT p.*
FROM patients p
LEFT JOIN province_names pn
ON p.province_id = pn.province_id
WHERE p.province_id IS NOT NULL
AND pn.province_id IS NULL;

-- Checking for an unusal patient measurement
SELECT * FROM patients
WHERE height <= 0 OR weight <= 0;


