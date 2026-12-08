-- Aggregate functions
SELECT COUNT(*) AS total_patients
FROM patients;

SELECT MIN(height) AS minimum_height,
MAX(height) AS maximum_height
FROM patients;

SELECT AVG(height) AS average_height,
AVG(weight) AS average_weight
FROM patients;

SELECT SUM(weight) AS total_weight
FROM patients;

-- Group BY Function
-- A. Count patients by gender
SELECT gender,COUNT(*) AS total_patients
FROM patients
GROUP BY gender;

-- B. Count patients by city
SELECT city,COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC;

-- HAVING FUNCTION 
SELECT city,COUNT(*) AS total_patients
FROM patients
GROUP BY city
HAVING COUNT(*) > 100;

-- STRING FUNCTION
-- A. UPPER() and LOWER()
SELECT first_name,
UPPER(first_name) AS uppercase_name,
LOWER(first_name) AS lowercase_name
FROM patients;

-- B. CONCAT()
SELECT patient_id,
CONCAT(first_name, ' ', last_name) AS full_name
FROM patients;

-- C. LENGTH()
SELECT first_name,LENGTH(first_name) AS name_length
FROM patients;

-- CASE WHEN
SELECT patient_id,height,
CASE 
WHEN height >= 180 THEN 'Tall'
WHEN height >= 160 THEN 'Medium'
ELSE 'Below 160'
END AS height_category
FROM patients;

