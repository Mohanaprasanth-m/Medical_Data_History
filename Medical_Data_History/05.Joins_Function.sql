-- JOINS

-- INNER JOINS
SELECT p.patient_id,p.first_name,p.last_name,a.admission_date,a.discharge_date,a.diagnosis
FROM patients p
INNER JOIN admissions a
ON p.patient_id = a.patient_id;

-- LEFT JOINS
SELECT p.patient_id,p.first_name,p.last_name,a.admission_date,a.diagnosis
FROM patients p
LEFT JOIN admissions a
ON p.patient_id = a.patient_id;

-- RIGHT JOINS
SELECT d.doctor_id,d.first_name,d.last_name,a.patient_id,a.diagnosis
FROM admissions a
RIGHT JOIN doctors d
ON a.attending_doctor_id = d.doctor_id;

-- JOINS FOUR TABLE
SELECT p.patient_id,p.first_name AS patient_name,p.city,pn.province_name,a.diagnosis,d.first_name AS doctor_name
FROM patients p
INNER JOIN province_names pn
ON p.province_id = pn.province_id
INNER JOIN admissions a
ON p.patient_id = a.patient_id
INNER JOIN doctors d
ON a.attending_doctor_id = d.doctor_id;

-- JOIN WITH GROUPBY
SELECT d.doctor_id,d.first_name,d.last_name,COUNT(a.patient_id) AS total_admissions
FROM doctors d
LEFT JOIN admissions a
ON d.doctor_id = a.attending_doctor_id
GROUP BY d.doctor_id,d.first_name,d.last_name
ORDER BY total_admissions DESC;

-- JOIN using USING
SELECT patient_id,first_name,admission_date,diagnosis
FROM patients
INNER JOIN admissions
USING (patient_id);

-- ANTI JOINS
SELECT p.patient_id,p.first_name
FROM patients p
LEFT JOIN admissions a
ON p.patient_id = a.patient_id
WHERE a.patient_id IS NULL;
