CREATE PROCEDURE sp_get_full_employee_details AS 
BEGIN
    SELECT e.*, d.department_name, j.job_title, l.city AS location
    FROM employees e
    INNER JOIN departments d ON e.department_id = d.department_id
    INNER JOIN jobs j ON e.job_id = j.job_id
    LEFT JOIN locations l ON d.location_id = l.location_id;

    DECLARE @oldest_hire_date DATE;
    SET @oldest_hire_date = (SELECT MIN(hire_date) FROM employees);

    SELECT e.employee_id, e.first_name, e.last_name, DATEDIFF(YEAR, e.hire_date, GETDATE()) AS years_of_service
    FROM employees e 
    WHERE e.hire_date = @oldest_hire_date;

    DECLARE @high_performer_salary DECIMAL(10,2);
    SET @high_performer_salary = (SELECT AVG(salary) * 1.5 FROM employees);

    SELECT e.first_name, e.last_name, e.salary, d.department_name
    FROM employees e
    INNER JOIN departments d ON e.department_id = d.department_id
    WHERE e.salary > @high_performer_salary;
END;
