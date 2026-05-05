CREATE TABLE Patients (
    Patient_ID CHAR(5) PRIMARY KEY,              
    Full_Name VARCHAR(100) NOT NULL,             
    Admission_Time TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
);
CREATE TABLE Vitals_Logs (
    Log_ID INT AUTO_INCREMENT PRIMARY KEY,       
    Patient_ID CHAR(5),                          
    Heart_Rate INT CHECK (Heart_Rate > 0)
);
INSERT INTO Patients (Patient_ID, Full_Name, Admission_Time)
VALUES
('BN001', 'Nguyen Van A', DEFAULT),
('BN002', 'Tran Thi B', DEFAULT),
('BN003', 'Le Van C', DEFAULT);
INSERT INTO Vitals_Logs (Patient_ID, Heart_Rate, Blood_Pressure, Record_Time)
VALUES
('BN001', 72, '120/80', DEFAULT),
('BN001', 75, '118/79', DEFAULT),
('BN002', 90, '130/85', DEFAULT),
('BN003', 65, '110/70', DEFAULT);
SELECT * FROM Patients;
SELECT * FROM Vitals_Logs;
CREATE INDEX idx_patient_recordtime 
ON Vitals_Logs (Patient_ID, Record_Time);
SELECT Patient_ID, Heart_Rate, Blood_Pressure, Record_Time
FROM Vitals_Logs
WHERE Patient_ID = 'BN001'
ORDER BY Record_Time DESC
LIMIT 1;
CREATE VIEW ER_Dashboard_View AS
SELECT 
    p.Patient_ID,
    p.Full_Name,
    p.Admission_Time,
    COALESCE(v.Heart_Rate, 'Pending') AS Heart_Rate,
    v.Blood_Pressure,
    v.Record_Time,
    CASE 
        WHEN v.Heart_Rate > 120 OR v.Heart_Rate < 50 THEN 'CRITICAL'
        ELSE 'STABLE'
    END AS Urgency_Level
FROM Patients p
LEFT JOIN Vitals_Logs v 
    ON p.Patient_ID = v.Patient_ID;
UPDATE ER_Dashboard_View
SET Heart_Rate = 200
WHERE Patient_ID = 'BN001';
INSERT INTO ER_Dashboard_View (Patient_ID, Full_Name, Admission_Time, Heart_Rate)
VALUES ('BN004', 'Pham Thi D', DEFAULT, 80);
