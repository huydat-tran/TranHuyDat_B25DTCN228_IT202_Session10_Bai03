CREATE TABLE Departments (
	Dept_id INT PRIMARY KEY,
    Dept_name VARCHAR(100)
);

CREATE TABLE Invoices (
	Invoice_ID INT PRIMARY KEY,
    Patien_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10,2)
);

INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại');

INSERT INTO Invoices VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00), 
(103, 3, 2, 1000.00);

CREATE VIEW Department_Revenue_View AS
SELECT
	d.Dept_name,
    COUNT(DISTINCT p.patient_id) AS total_patients,
    SUM(i.amount) AS total_revenue
FROM Departments d
JOIN Patients p 
ON d.department_id = p.department_id
JOIN Invoices i 
ON p.patient_id = i.patient_id
GROUP BY d.department_name;

UPDATE Department_Revenue_View
SET total_revenue = 99999999
WHERE department_name = 'Khoa A';