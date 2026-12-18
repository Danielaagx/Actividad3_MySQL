USE EmpresaDB;

-- Ejercicio 1. Calcular el salario promedio de todos los empleados
SELECT AVG(Salario) AS SalarioPromedio
FROM Empleado;

-- Ejercicio 2. Obtener el salario más alto y más bajo
SELECT MAX(Salario) AS SalarioMaximo,
       MIN(Salario) AS SalarioMinimo
FROM Empleado;

-- Ejercicio 3. Contar el número total de empleados registrados
SELECT COUNT(*) AS TotalEmpleados
FROM Empleado;

-- Ejercicio 4. Calcular la suma de todos los salarios de la empresa
SELECT SUM(Salario) AS TotalSalarios
FROM Empleado;

-- Ejercicio 5. Determinar la edad promedio de los empleados
SELECT AVG(Edad) AS EdadPromedio
FROM Empleado;

-- Ejercicio 6. Determinar cuántos empleados tiene cada departamento
SELECT d.NombreDepto AS Departamento,
       COUNT(e.EmpID) AS TotalEmpleados
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;

-- Ejercicio 7. Calcular el salario promedio de cada departamento
SELECT d.NombreDepto AS Departamento,
       ROUND(AVG(e.Salario), 2) AS SalarioPromedio
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;

-- Ejercicio 8. Mostrar los departamentos con más de 3 empleados
SELECT d.NombreDepto AS Departamento,
       COUNT(e.EmpID) AS TotalEmpleados
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) > 3;

-- Ejercicio 9. Mostrar departamentos con salario promedio superior a 4000000
SELECT d.NombreDepto AS Departamento,
       ROUND(AVG(e.Salario), 2) AS SalarioPromedio
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING AVG(e.Salario) > 4000000;

-- Ejercicio 10. Identificar el salario máximo de cada departamento
SELECT d.NombreDepto AS Departamento,
       MAX(e.Salario) AS SalarioMaximo
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;

-- Ejercicio 11. Mostrar el nombre y apellido de cada empleado junto con su departamento
SELECT e.Nombre,
       e.Apellido,
       d.NombreDepto AS Departamento
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID;

-- Ejercicio 12. Consultar los empleados del departamento de Tecnologia
SELECT e.Nombre,
       e.Apellido,
       d.NombreDepto AS Departamento
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.NombreDepto = 'Tecnologia';

-- Ejercicio 13. Mostrar cada departamento y su cantidad de empleados asociados
SELECT d.NombreDepto AS Departamento,
       COUNT(e.EmpID) AS TotalEmpleados
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto;

-- Ejercicio 14. Consultar los empleados que trabajan en el edificio principal
SELECT e.Nombre,
       e.Apellido,
       d.NombreDepto AS Departamento,
       d.Ubicacion
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.Ubicacion LIKE '%Edificio principal%';

-- Ejercicio 15. Mostrar departamento, nombre completo y salario de cada empleado
SELECT d.NombreDepto AS Departamento,
       CONCAT(e.Nombre, ' ', e.Apellido) AS NombreCompleto,
       e.Salario
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
ORDER BY d.NombreDepto ASC, e.Salario DESC;

-- Ejercicio 16. Consultar empleados con salario superior al promedio de la empresa
SELECT Nombre,
       Apellido,
       Salario
FROM Empleado
WHERE Salario > (
    SELECT AVG(Salario)
    FROM Empleado
);

-- Ejercicio 17. Identificar los empleados con el salario más alto de la empresa
SELECT Nombre,
       Apellido,
       Salario
FROM Empleado
WHERE Salario = (
    SELECT MAX(Salario)
    FROM Empleado
);

-- Ejercicio 18. Consultar empleados con salario superior al promedio de su departamento
SELECT e.Nombre,
       e.Apellido,
       e.Salario,
       d.NombreDepto AS Departamento
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE e.Salario > (
    SELECT AVG(e2.Salario)
    FROM Empleado e2
    WHERE e2.DeptID = e.DeptID
);
-- Ejercicio 19. Identificar el departamento con mayor número de empleados
SELECT d.NombreDepto AS Departamento,
       COUNT(e.EmpID) AS TotalEmpleados
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) >= ALL (
    SELECT COUNT(*)
    FROM Empleado
    GROUP BY DeptID
);