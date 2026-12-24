CREATE DATABASE hospital_intelligence;
USE hospital_intelligence;
SHOW VARIABLES LIKE 'local_infile';

CREATE TABLE healthcare_raw (
    Name TEXT,
    Age INT,
    Gender VARCHAR(20),
    Blood_Type VARCHAR(10),
    Medical_Condition VARCHAR(100),
    Date_of_Admission DATE,
    Doctor TEXT,
    Hospital TEXT,
    Insurance_Provider VARCHAR(100),
    Billing_Amount DECIMAL(12,2),
    Room_Number INT,
    Admission_Type VARCHAR(50),
    Discharge_Date DATE,
    Medication VARCHAR(100),
    Test_Results VARCHAR(100)
);

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/healthcare_dataset.csv'
INTO TABLE healthcare_raw
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    Name, Age, Gender, Blood_Type, Medical_Condition,
    @admission_date, Doctor, Hospital, Insurance_Provider,
    @billing_amount, Room_Number, Admission_Type,
    @discharge_date, Medication, Test_Results
)
SET
    Date_of_Admission = STR_TO_DATE(@admission_date, '%Y-%m-%d'),
    Billing_Amount = NULLIF(@billing_amount, ''),
    Discharge_Date = STR_TO_DATE(@discharge_date, '%Y-%m-%d');
    
DESCRIBE healthcare_raw;

SELECT
    COUNT(*) AS total_records,
    COUNT(Billing_Amount) AS valid_billing_amounts,
    COUNT(*) - COUNT(Billing_Amount) AS null_amounts,
    MIN(Billing_Amount) AS minimum_amount,
    MAX(Billing_Amount) AS maximum_amount
FROM healthcare_raw;

SELECT
    SUM(Age IS NULL) AS missing_age,
    SUM(Age < 0 OR Age > 120) AS invalid_age,
    SUM(Name IS NULL OR TRIM(Name) = '') AS missing_names,
    SUM(Billing_Amount < 0) AS negative_billing,
    SUM(Date_of_Admission IS NULL) AS missing_admission_dates,
    SUM(Discharge_Date IS NULL) AS missing_discharge_dates
FROM healthcare_raw;

SELECT Name, Age, Billing_Amount,
       Admission_Type, Medical_Condition
FROM healthcare_raw
WHERE Billing_Amount < 0
LIMIT 20;

CREATE TABLE healthcare_clean AS
SELECT *
FROM healthcare_raw
WHERE Billing_Amount >= 0
  AND Age BETWEEN 0 AND 120
  AND Name IS NOT NULL
  AND TRIM(Name) <> ''
  AND Date_of_Admission IS NOT NULL
  AND Discharge_Date IS NOT NULL;
  
  SELECT COUNT(*) AS clean_records
FROM healthcare_clean;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT Name, Age, Gender,
          Date_of_Admission, Hospital) AS unique_records
FROM healthcare_clean;

SELECT Name, Age, Gender,
       Date_of_Admission, Hospital,
       COUNT(*) AS occurrences
FROM healthcare_clean
GROUP BY Name, Age, Gender,
         Date_of_Admission, Hospital
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 20;

SELECT COUNT(*) AS invalid_date_records
FROM healthcare_clean
WHERE Discharge_Date < Date_of_Admission;

SELECT
    MIN(DATEDIFF(Discharge_Date, Date_of_Admission)) AS min_stay,
    MAX(DATEDIFF(Discharge_Date, Date_of_Admission)) AS max_stay,
    ROUND(AVG(DATEDIFF(Discharge_Date, Date_of_Admission)), 2) AS avg_stay
FROM healthcare_clean;

SELECT
    Medical_Condition,
    COUNT(*) AS total_admissions,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM healthcare_clean), 2
    ) AS admission_percentage
FROM healthcare_clean
GROUP BY Medical_Condition
ORDER BY total_admissions DESC;

SELECT
    Hospital,
    COUNT(*) AS total_admissions,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare_clean),
        2
    ) AS admission_percentage
FROM healthcare_clean
GROUP BY Hospital
ORDER BY total_admissions DESC
LIMIT 10;

SELECT
    Medical_Condition,
    COUNT(*) AS total_patients,
    ROUND(
        AVG(DATEDIFF(Discharge_Date, Date_of_Admission)), 2
    ) AS avg_stay_days
FROM healthcare_clean
GROUP BY Medical_Condition
ORDER BY avg_stay_days DESC;

SELECT
    Admission_Type,
    COUNT(*) AS total_admissions,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare_clean),
        2
    ) AS admission_percentage
FROM healthcare_clean
GROUP BY Admission_Type
ORDER BY total_admissions DESC;

SELECT
    Insurance_Provider,
    COUNT(*) AS total_patients,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM healthcare_clean),
        2
    ) AS patient_percentage
FROM healthcare_clean
GROUP BY Insurance_Provider
ORDER BY total_patients DESC;

SELECT *
FROM healthcare_clean
LIMIT 10;
