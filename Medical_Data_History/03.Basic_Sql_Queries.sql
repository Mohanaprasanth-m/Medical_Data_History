-- Select specific columns
SELECT patient_id,first_name,last_name,gender,city
FROM patients;

-- Filter records using WHERE
SELECT * FROM patients
WHERE gender = 'M';

-- Using Comparison operators 
SELECT patient_id,first_name,height
FROM patients
WHERE height > 170;

-- Using Logical operators
SELECT * FROM patients
WHERE gender = 'M' AND city = 'Hamilton';

-- Using IN operator
SELECT * FROM admissions
WHERE diagnosis IN ('Pneumonia', 'Asthma', 'Hypertension');

-- Using OR operator
SELECT * FROM patients
WHERE city = 'Hamilton' OR city = 'Toronto';

-- Using BETWEEN operator
SELECT * FROM patients
WHERE weight BETWEEN 60 AND 80;

-- Using IS NULL operator
SELECT * FROM patients
WHERE allergies IS NULL;

-- Using a LIKE operator
SELECT *
FROM patients
WHERE first_name LIKE 'A%';

-- Using a OrderBy and Limit
SELECT patient_id,first_name,height
FROM patients
ORDER BY height DESC
LIMIT 10;

-- Using a columns aliases
SELECT patient_id AS Patient_ID,first_name AS First_Name,birth_date AS Date_Of_Birth
FROM patients;

