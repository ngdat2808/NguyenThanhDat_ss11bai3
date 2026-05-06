CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Id AS Department_Id,
    d.Name AS Department_Name,
    COUNT(DISTINCT p.Id) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
LEFT JOIN Patients p 
    ON p.Department_Id = d.Id
LEFT JOIN Invoices i 
    ON i.Patient_Id = p.Id
    AND i.Status = 'completed'
GROUP BY d.Id, d.Name;