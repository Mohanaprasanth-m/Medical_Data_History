-- SUBQUERIES
SELECT patient_id,first_name,height
FROM patients
WHERE height > ( SELECT AVG(height) FROM patients );

-- Subqueries With IN
SELECT patient_id,first_name,last_name
FROM patients
WHERE patient_id IN ( SELECT patient_id FROM admissions );

-- Subqueries With EXISTS
SELECT p.patient_id,p.first_name
FROM patients p
WHERE EXISTS ( SELECT 1 FROM admissions a WHERE a.patient_id = p.patient_id );

-- Correlated Subqueries
SELECT p.patient_id,p.first_name,p.city,p.height
FROM patients p
WHERE p.height > ( SELECT AVG(p2.height)
FROM patients p2
WHERE p2.city = p.city );

-- Common Table Expression ( CTE )
WITH diagnosis_counts AS (SELECT
diagnosis,
COUNT(*) AS total_admissions
    FROM admissions
    GROUP BY diagnosis )
SELECT *
FROM diagnosis_counts
ORDER BY total_admissions DESC;

-- CTE WITH JOINS
WITH patient_admissions AS ( SELECT
patient_id,
COUNT(*) AS total_admissions
FROM admissions
GROUP BY patient_id
) 
SELECT
p.patient_id,
P.first_name,
COALESCE(pa.total_admissions, 0) AS total_admissions
FROM patients p
LEFT JOIN patient_admissions pa
ON p.patient_id = pa.patient_id;
