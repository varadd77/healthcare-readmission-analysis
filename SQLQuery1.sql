select * from tblcleaned_healthcare_data

------- Analyze patient distribution across readmission categories

select readmitted,COUNT(*) as
patient_count 
from tblcleaned_healthcare_data
group by readmitted

--------Average Hospital stay by readmission

select readmitted , AVG(time_in_hospital)
as avg_stay
from tblcleaned_healthcare_data
group by readmitted

----Average Diagnoses by readmission

SELECT readmitted, 
       ROUND(AVG(number_diagnoses), 2) AS avg_diagnoses
FROM tblcleaned_healthcare_data
GROUP BY readmitted

----Medication

SELECT readmitted, AVG(num_medications) AS avg_medications
FROM tblcleaned_healthcare_data
GROUP BY readmitted

---- Patients readmitted within 30 days

SELECT COUNT(*) AS high_risk_patients
FROM tblcleaned_healthcare_data
WHERE readmitted = 'Readmitted Within 30 Days'

---High-Risk Patients by Age

SELECT age, COUNT(*) AS patient_count
FROM tblcleaned_healthcare_data
WHERE readmitted = 'Readmitted Within 30 Days'
GROUP BY age
ORDER BY patient_count DESC

----Identify Highest Medication Burden High-Risk Age Groups

SELECT age, AVG(num_medications) AS avg_medications
FROM tblcleaned_healthcare_data
WHERE readmitted = 'Readmitted Within 30 Days'
GROUP BY age
ORDER BY avg_medications DESC

-- Count elderly patients (70–80) who were readmitted within 30 days

SELECT COUNT(*) AS elderly_high_risk
FROM tblcleaned_healthcare_data
WHERE age = '[70-80)' 
AND readmitted = 'Readmitted Within 30 Days'


------ Show top 5 age groups with highest short-term readmission counts

SELECT TOP 5 age, COUNT(*) AS patient_count
FROM tblcleaned_healthcare_data
WHERE readmitted = 'Readmitted Within 30 Days'
GROUP BY age
ORDER BY patient_count DESC

----- Count female patients readmitted within 30 days

SELECT COUNT(*) AS female_high_risk
FROM tblcleaned_healthcare_data
WHERE gender = 'Female'
AND readmitted = 'Readmitted Within 30 Days'
