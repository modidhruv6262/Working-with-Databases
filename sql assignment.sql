create database assignment;
use assignment;

-- Customer table creation and data insertion 

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    cust_name VARCHAR(50),
    city VARCHAR(50),
    grade INT,
    salesman_id INT
);

INSERT INTO customer (customer_id, cust_name, city, grade, salesman_id) VALUES
(3002, 'Nick Rimando', 'New York', 100, 5001),
(3007, 'Brad Davis', 'New York', 200, 5001),
(3005, 'Graham Zusi', 'California', 200, 5002),
(3008, 'Julian Green', 'London', 300, 5002),
(3004, 'Fabian Johnson', 'Paris', 300, 5006),
(3009, 'Geoff Cameron', 'Berlin', 100, 5003),
(3003, 'Jozy Altidor', 'Moscow', 200, 5007),
(3001, 'Brad Guzan', 'London', NULL, 5005);

-- Customer table creation and data insertion 

CREATE TABLE orders (
    ord_no INT PRIMARY KEY,
    purch_amt DECIMAL(10, 2),
    ord_date DATE,
    customer_id INT,
    salesman_id INT
);

INSERT INTO orders (ord_no, purch_amt, ord_date, customer_id, salesman_id) VALUES
(70001, 150.50, '2012-10-05', 3005, 5002),
(70009, 270.65, '2012-09-10', 3001, 5005),
(70002, 65.26, '2012-10-05', 3002, 5001),
(70004, 110.50, '2012-08-17', 3009, 5003),
(70007, 948.50, '2012-09-10', 3005, 5002),
(70005, 2400.60, '2012-07-27', 3007, 5001),
(70008, 5760.00, '2012-09-10', 3002, 5001),
(70010, 1983.43, '2012-10-10', 3004, 5006),
(70003, 2480.40, '2012-10-10', 3009, 5003),
(70012, 250.45, '2012-06-27', 3008, 5002),
(70011, 75.29, '2012-08-17', 3003, 5007),
(70013, 3045.60, '2012-04-25', 3002, 500);

-- Salesman table creation and data insertion 

CREATE TABLE salesman (
    salesman_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    commission DECIMAL(4, 2)
);

INSERT INTO salesman (salesman_id, name, city, commission) VALUES
(5001, 'James Hoog', 'New York', 0.15),
(5002, 'Nail Knite', 'Paris', 0.13),
(5005, 'Pit Alex', 'London', 0.11),
(5006, 'Mc Lyon', 'Paris', 0.14),
(5007, 'Paul Adam', 'Rome', 0.13),
(5003, 'Lauson Hen', 'San Jose', 0.12);

-- Employee details table creation and data insertion 

CREATE TABLE emp_details (
    EMP_IDNO INT PRIMARY KEY,
    EMP_FNAME VARCHAR(50),
    EMP_LNAME VARCHAR(50),
    EMP_DEPT INT
);

INSERT INTO emp_details (EMP_IDNO, EMP_FNAME, EMP_LNAME, EMP_DEPT) VALUES
(127323, 'Michale', 'Robbin', 57),
(526689, 'Carlos', 'Snares', 63),
(843795, 'Enric', 'Dosio', 57),
(328717, 'Jhon', 'Snares', 63),
(444527, 'Joseph', 'Dosni', 47),
(659831, 'Zanifer', 'Emily', 47),
(847674, 'Kuleswar', 'Sitaraman', 57),
(748681, 'Henrey', 'Gabriel', 47),
(555935, 'Alex', 'Manuel', 57),
(539569, 'George', 'Mardy', 27),
(733843, 'Mario', 'Saule', 63),
(631548, 'Alan', 'Snappy', 27),
(839139, 'Maria', 'Foster', 57);

-- Item mast table creation and data insertion 

CREATE TABLE item_mast (
    PRO_ID INT PRIMARY KEY,
    PRO_NAME VARCHAR(50),
    PRO_PRICE DECIMAL(10, 2),
    PRO_COM INT
);

INSERT INTO item_mast (PRO_ID, PRO_NAME, PRO_PRICE, PRO_COM) VALUES
(101, 'Motherboard', 3200.00, 15),
(102, 'Keyboard', 450.00, 16),
(103, 'ZIP drive', 250.00, 14),
(104, 'Speaker', 550.00, 16),
(105, 'Monitor', 5000.00, 11),
(106, 'DVD drive', 900.00, 12),
(107, 'CD drive', 800.00, 12),
(108, 'Printer', 2600.00, 13),
(109, 'Refill cartridge', 350.00, 13),
(110, 'Mouse', 250.00, 12);

-- ----------------- Queries from here ----------------------------

-- 1. write a SQL query to find customers who are either from the city 'NewYork' or
-- who do not have a grade greater than 100. Return customer_id, cust_name, city, grade, and salesman_id.

SELECT customer_id, cust_name, city, grade, salesman_id 
FROM customer 
WHERE city = 'New York' 
   OR grade <= 100;
   
-- 2. write a SQL query to find all the customers in ‘New York’ city who have a grade value above 100.
-- Return customer_id, cust_name, city, grade, and salesman_id.

SELECT customer_id, cust_name, city, grade, salesman_id 
FROM customer 
WHERE city = 'New York' 
  AND grade > 100;
  
-- 3. Write a SQL query that displays order number, purchase amount, and the
-- achieved and unachieved percentage (%) for those orders that exceed 50% of the target value of 6000.

SELECT ord_no, purch_amt, 
       (purch_amt / 6000.0) * 100 AS achieved_percentage, 
       (100 - ((purch_amt / 6000.0) * 100)) AS unachieved_percentage
FROM orders 
WHERE purch_amt > 3000;

-- 4. write a SQL query to calculate the total purchase amount of all orders. 
-- Returntotal purchase amount.

SELECT SUM(purch_amt) AS total_purchase_amount 
FROM orders;

-- 5. write a SQL query to find the highest purchase amount ordered by each customer. 
-- Return customer ID, maximum purchase amount.

SELECT customer_id, MAX(purch_amt) AS max_purchase_amount 
FROM orders 
group by customer_id;

-- 6. write a SQL query to calculate the average product price. 
-- Return average product price.

SELECT AVG(PRO_PRICE) AS average_product_price 
FROM item_mast;

-- 7. write a SQL query to find those employees whose department is located at ‘Toronto’. 
-- Return first name, last name, employee ID, job ID.

use hr_db;

SELECT e.first_name, e.last_name, e.employee_id, e.job_id, l.city
FROM employees e 
JOIN departments d ON e.department_id = d.department_id 
JOIN locations l ON d.location_id = l.location_id 
WHERE l.city = 'Toronto';

-- 8. write a SQL query to find those employees 
-- whose salary is lower than that of employees whose job title is "MK_MAN". 
-- Exclude employees of the Jobtitle‘MK_MAN’. Return employee ID, first name, last name, job ID.

SELECT employee_id, first_name, last_name, job_id 
FROM employees 
WHERE salary < (SELECT MAX(salary) FROM employees WHERE job_id = 'MK_MAN') 
  AND job_id != 'MK_MAN';
  
-- 9. write a SQL query to find all those employees who work in department ID80or40. 
-- Return first name, last name, department number and department name.

SELECT e.first_name, e.last_name, e.department_id, d.department_name 
FROM employees e 
JOIN departments d ON e.department_id = d.department_id 
WHERE e.department_id IN (80, 40);

-- 10.write a SQL query to calculate the average salary, the number of employees
-- receiving commissions in that department. 
-- Return department name, average salary and number of employees.

SELECT d.department_name, AVG(e.salary) AS average_salary, COUNT(e.commission_pct) AS commissioned_employees
FROM employees e 
JOIN departments d 
ON e.department_id = d.department_id 
GROUP BY d.department_name;

-- 11.write a SQL query to find out which employees have the same 
-- designationas the employee whose ID is 169. 
-- Return first name, last name, department IDandjobID.

select * from employees where employee_id = 169;

SELECT employee_id, first_name, last_name, department_id, job_id 
FROM employees 
WHERE job_id = (SELECT job_id FROM employees WHERE employee_id = 169);

-- 12.write a SQL query to find those employees who earn more than the averagesalary. 
-- Return employee ID, first name, last name.

SELECT employee_id, first_name, last_name 
FROM employees 
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 13.write a SQL query to find all those employees who work in the Finance department. 
-- Return department ID, name (first), job ID and department name.

SELECT e.department_id, e.first_name AS name, e.job_id, d.department_name 
FROM employees e 
JOIN departments d ON e.department_id = d.department_id 
WHERE d.department_name = 'Finance';

-- 14. From the following table, write a SQL query to find the employees who
-- earn lessthan the employee of ID 182. 
-- Return first name, last name and salary.

SELECT first_name, last_name, salary 
FROM employees 
WHERE salary < (SELECT salary FROM employees WHERE employee_id = 182);

SELECT salary FROM employees WHERE employee_id = 182;

-- 15.Create a stored procedure Count Employees By Dept that returns the number of
-- employees in each department.

use assignment;

DELIMITER //
CREATE PROCEDURE CountEmployeesByDept()
BEGIN
    SELECT EMP_DEPT, COUNT(*) AS total_employees 
    FROM emp_details 
    GROUP BY EMP_DEPT;
END //
DELIMITER ;

CALL CountEmployeesByDept();

-- 16.Create a stored procedure AddNewEmployee that adds a new employee tothedatabase.

DELIMITER //
CREATE PROCEDURE AddNewEmployee(
    IN p_emp_id INT, 
    IN p_fname VARCHAR(50), 
    IN p_lname VARCHAR(50), 
    IN p_dept INT
)
BEGIN
    INSERT INTO emp_details (EMP_IDNO, EMP_FNAME, EMP_LNAME, EMP_DEPT) 
    VALUES (p_emp_id, p_fname, p_lname, p_dept);
END //
DELIMITER ;

CALL AddNewEmployee(999111, 'Jane', 'Doe', 47);

-- 17.Create a stored procedure DeleteEmployeesByDept that removes all employeesfrom a specific department.

DELIMITER //
CREATE PROCEDURE DeleteEmployeesByDept(IN p_dept_id INT)
BEGIN
    DELETE FROM emp_details 
    WHERE EMP_DEPT = p_dept_id;
END //
DELIMITER ;

CALL DeleteEmployeesByDept(47);

-- 18.Create a stored procedure GetTopPaidEmployees that retrieves 
-- the highest-paid employee in each department.

use hr_db;

DELIMITER //
CREATE PROCEDURE GetTopPaidEmployees()
BEGIN
    SELECT department_id, first_name, last_name, salary 
    FROM employees e1 
    WHERE salary = (SELECT MAX(salary) FROM employees e2 WHERE e1.department_id = e2.department_id);
END //
DELIMITER ;

CALL GetTopPaidEmployees();

-- 19.Create a stored procedure PromoteEmployee that increases an employee’s salaryand changes their job role.

DELIMITER //
CREATE PROCEDURE PromoteEmployee(
    IN p_emp_id INT, 
    IN p_new_salary DECIMAL(10,2), 
    IN p_new_job_id VARCHAR(50)
)
BEGIN
    UPDATE employees 
    SET salary = p_new_salary, job_id = p_new_job_id 
    WHERE employee_id = p_emp_id;
END //
DELIMITER ;

CALL PromoteEmployee(127323, 85000.00, 'SR_MAN');

-- 20.Create a stored procedure AssignManagerToDepartment that assigns a newmanager to all employees in a specific department.

DELIMITER //
CREATE PROCEDURE AssignManagerToDepartment(
    IN p_dept_id INT, 
    IN p_new_manager_id INT
)
BEGIN
    UPDATE employees 
    SET manager_id = p_new_manager_id 
    WHERE department_id = p_dept_id;
END //
DELIMITER ;

CALL AssignManagerToDepartment(57, 127323);