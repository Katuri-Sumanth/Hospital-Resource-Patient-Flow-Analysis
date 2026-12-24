# 🏥 Hospital Resource & Patient Flow Analysis Using SQL

## 📌 Project Overview

This project focuses on analysing hospital data using SQL to understand patient admissions, hospital performance, patient stay duration, admission patterns, and insurance provider distribution.

The project uses MySQL to clean, organise, and analyse healthcare data and answer five important business questions.

## 🎯 Project Objectives

- Analyse patient admission patterns.
- Identify medical conditions with the highest admissions.
- Compare patient admissions across hospitals.
- Understand patient stay duration.
- Analyse admission types and insurance providers.
- Extract meaningful insights using SQL.

## 🛠️ Tools & Technologies

- **Database:** MySQL
- **Language:** SQL
- **Dataset:** Healthcare Dataset
- **Version Control:** Git & GitHub

## 📂 Dataset Information

- **Dataset:** Healthcare Dataset
- **Total Records:** 55,500
- **Total Columns:** 15
- **File:** `healthcare_dataset.csv`

The dataset includes patient information, age, gender, blood type, medical conditions, admission and discharge dates, hospitals, doctors, insurance providers, billing amounts, admission types, medications, and test results.

## 🧹 Data Cleaning & Preparation

The following operations were performed using SQL:

- Checked missing and invalid values.
- Identified negative billing amounts.
- Removed records with invalid ages.
- Removed records with missing patient names and dates.
- Checked duplicate records.
- Validated admission and discharge dates.
- Created a cleaned table for analysis.

## 📊 Business Questions & SQL Analysis

### 1. Which medical conditions have the highest number of patient admissions?

Analysed patient admissions across different medical conditions and calculated their admission percentages.

### 2. Which hospitals handle the highest number of patient admissions?

Identified the top 10 hospitals based on total patient admissions.

### 3. Which medical conditions have the longest average patient stay?

Calculated the average hospital stay duration for each medical condition.

### 4. What are the most common types of hospital admissions?

Analysed admission types and their percentage distribution.

### 5. Which insurance providers cover the highest number of patients?

Compared insurance providers based on the number and percentage of patients covered.

## 📸 SQL Query Results

Screenshots of the five SQL analyses and their results are available below:

1. [Question 1 – Medical Conditions](Screenshots/1st.png)
2. [Question 2 – Hospital Admissions](Screenshots/2nd.png)
3. [Question 3 – Average Patient Stay](Screenshots/3rd.png)
4. [Question 4 – Admission Types](Screenshots/4th.png)
5. [Question 5 – Insurance Providers](Screenshots/5th.png)

## 📁 Project Structure

```text
Hospital-Resource-Patient-Flow-Analysis/
│
├── healthcare_dataset.csv
├── Hospital_Analysis.sql
├── README.md
│
└── Screenshots/
    ├── 1st.png
    ├── 2nd.png
    ├── 3rd.png
    ├── 4th.png
    └── 5th.png
```

## 💡 Key Learnings

- SQL data cleaning and validation.
- Aggregate functions such as COUNT, SUM and AVG.
- GROUP BY and ORDER BY operations.
- Subqueries and filtering.
- Date calculations using DATEDIFF.
- Healthcare data analysis and business insights.

## 👨‍💻 Author

**Katuri Sumanth**

MSc Data Science Student

GitHub: [Katuri-Sumanth](https://github.com/Katuri-Sumanth)
