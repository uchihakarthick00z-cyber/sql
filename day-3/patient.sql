

USE HospitalDB;

SELECT * FROM Patients WHERE Age BETWEEN 25 AND 60
AND Disease IN ('Diabetes', 'Asthma') AND Status IN ('Pending') AND DischargeDate IS NULL;
SELECT PatientName AS Patient,BillAmount AS Outstanding_Amount FROM Patients
WHERE Status = 'Pending'ORDER BY BillAmount DESC LIMIT 3;
SELECT SUM(BillAmount) AS Total_Pending_Amount,AVG(BillAmount) AS Average_Pending_Amount,
MAX(BillAmount) AS Highest_Pending_Amount,COUNT(*) AS Number_of_Patients FROM Patients WHERE Status = 'Pending'AND DischargeDate IS NULL;
SELECT * FROM Patients WHERE PatientName LIKE '_a%' AND Disease NOT IN ('Fever', 'Asthma') ORDER BY Age DESC;
UPDATE Patients
SET BillAmount = BillAmount - (BillAmount * 15/100)
WHERE Age >= 60 AND Status = 'Pending' AND DischargeDate IS NULL;
INSERT INTO Patients VALUES (217, 'Manoj', 42, 'Asthma', 20000, 'Pending', NULL);
SELECT *FROM Patients WHERE Status = 'Pending' ORDER BY BillAmount DESC;
SELECT * FROM Patients;

