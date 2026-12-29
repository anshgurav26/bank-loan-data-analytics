create database Bank_Data;
use Bank_data;

CREATE TABLE loan_data1 (
State_Abbr VARCHAR(10),
Account_ID VARCHAR(50) PRIMARY KEY,
Age VARCHAR(10),
BH_Name VARCHAR(100),
Bank_Name VARCHAR(100),
Branch_Name VARCHAR(100),
Caste VARCHAR(50),
Center_Id VARCHAR(50),
City VARCHAR(100),
Client_id VARCHAR(50),
Client_Name VARCHAR(150),
Close_Client VARCHAR(20),
Closed_Date VARCHAR(50),
Credif_Officer_Name VARCHAR(100),
Dateof_Birth VARCHAR(50),
Disb_By VARCHAR(100),
Disbursement_Date VARCHAR(50),
Disbursement_Date_Months VARCHAR(20),
Disbursement_Date_Years VARCHAR(20),
Gender_ID VARCHAR(20),
Home_Ownership VARCHAR(50),
Loan_Status VARCHAR(50),
Loan_Transferdate varchar(50),
NextMeetingDate VARCHAR(50),
Product_Code VARCHAR(50),
Grade VARCHAR(10),
Sub_Grade VARCHAR(10),
Product_Id VARCHAR(30),
Purpose_Category VARCHAR(100),
Region_Name VARCHAR(100),
Religion VARCHAR(50),
Verification_Status VARCHAR(50),
State_Name VARCHAR(100),
Tranfer_Logic VARCHAR(50),
Is_Delinquent_Loan VARCHAR(10),
Is_Default_Loan VARCHAR(10),
Age_T VARCHAR(50),
Delinq_2_Yrs VARCHAR(50),
Application_Type VARCHAR(50),
Loan_Amount VARCHAR(50),
Funded_Amount VARCHAR(50),
Funded_Amount_Inv VARCHAR(50),
Term VARCHAR(20),
Int_Rate VARCHAR(50),
Total_Pymnt VARCHAR(50),
Total_Pymnt_inv VARCHAR(50),
Total_Rec_Prncp VARCHAR(50),
Total_Fees VARCHAR(50),
Total_Rrec_int VARCHAR(50),
Total_Rec_Late_fee VARCHAR(50),
Recoveries VARCHAR(50),
Collection_Recovery_fee VARCHAR(50)
);

select count(*) from loan_data1;

-- 1) Total Loan Funded
SELECT ROUND(SUM(Funded_Amount),2) AS Total_Loan_Funded
FROM loan_data1;

-- 2) Total Interest 
SELECT
ROUND(SUM(Total_Rrec_int),2) AS Total_Interest
FROM loan_data1;

-- 3) Total Collection
SELECT ROUND(SUM(Total_Pymnt),2) AS Total_Collection
FROM loan_data1;

-- 4) Total Loans
SELECT COUNT(Account_ID) AS Total_Loans
FROM loan_data1;

-- 5) Loans "Not Verified"
SELECT COUNT(*) AS Loans_Not_Verified
FROM loan_data1
WHERE Verification_Status='Not Verified';

-- 6) Loan Trend Over Time
SELECT
Disbursement_Date_Years AS Year, COUNT(Account_ID) AS Total_Loans
FROM loan_data1
GROUP BY Disbursement_Date_Years
ORDER BY Disbursement_Date_Years;

-- 7) State-Wise Loan
SELECT
State_Name, COUNT(Account_ID) AS Total_Loans
FROM loan_data1
GROUP BY State_Name
ORDER BY Total_Loans DESC;

-- 8) Religion-Wise Loan
SELECT
Religion, COUNT(Account_ID) AS Total_Loans
FROM loan_data1
GROUP BY Religion
ORDER BY Total_Loans DESC;

-- 9) Grade-Wise Loan
SELECT Grade, COUNT(Account_ID) AS Total_Loans
FROM loan_data1
GROUP BY Grade
ORDER BY Grade;

-- 10) Status-Wise Loan
SELECT Loan_Status, COUNT(Account_ID) AS Total_Loans
FROM loan_data
GROUP BY Loan_Status
ORDER BY Total_Loans DESC;

-- 11) Age Group-Wise Loan
SELECT CASE
    WHEN Age BETWEEN 18 AND 25 THEN '18-25'
    WHEN Age BETWEEN 26 AND 35 THEN '26-35'
    WHEN Age BETWEEN 36 AND 45 THEN '36-45'
    WHEN Age BETWEEN 46 AND 55 THEN '46-55'
    ELSE '56+'
END AS Age_Group,
COUNT(Account_ID) AS Total_Loans
FROM loan_data1
GROUP BY Age_Group
ORDER BY Age_Group;

-- 12) Purpose-Wise Loan_Amount
SELECT
Purpose_Category,
COUNT(Account_ID) AS Total_Loans
FROM loan_data1
GROUP BY Purpose_Category
ORDER BY Total_Loans DESC;

