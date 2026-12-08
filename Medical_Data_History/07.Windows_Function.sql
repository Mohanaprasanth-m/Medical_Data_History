-- WINDOWS FUNCTION
SELECT patient_id,admission_date,diagnosis,COUNT(*) OVER() AS total_admissions
FROM admissions;

-- ROW NUMBER
SELECT patient_id,admission_date,diagnosis,
ROW_NUMBER() OVER
(PARTITION BY patient_id ORDER BY admission_date) AS admission_number
FROM admissions;

-- RANK AND DENSE RANK
SELECT doctor_id,total_admissions,
RANK() OVER
( ORDER BY total_admissions DESC ) AS doctor_rank,
DENSE_RANK() OVER
( ORDER BY total_admissions DESC ) AS dense_doctor_rank
FROM (
SELECT attending_doctor_id AS doctor_id,COUNT(*) AS total_admissions
FROM admissions
GROUP BY attending_doctor_id
) AS doctor_counts;

-- PARTITION BY
SELECT patient_id,admission_date,diagnosis,
COUNT(*) OVER
(PARTITION BY patient_id) AS patient_admission_count
FROM admissions;

-- LAG
SELECT patient_id,admission_date,
LAG(admission_date) OVER( PARTITION BY patient_id ORDER BY admission_date) AS previous_admission_date
FROM admissions;

-- LEAD
SELECT patient_id,admission_date,
LEAD(admission_date) OVER
( PARTITION BY patient_id
ORDER BY admission_date ) AS next_admission_date
FROM admissions;

-- FIRST VALUE
SELECT patient_id,
admission_date,
FIRST_VALUE(admission_date) OVER
( PARTITION BY patient_id ORDER BY admission_date ) AS first_admission_date
FROM admissions;

-- NTILE
SELECT patient_id,height,
NTILE(4) OVER ( ORDER BY height ) AS height_group
FROM patients
WHERE height IS NOT NULL;
