/* MODULE 5 */
/* SELF JOIN */


/* 1. Create a self-joining hierarchy */

DROP TABLE IF EXISTS TEMP.employees;
CREATE TEMP TABLE TEMP.employees 
(
emp_id INT
,emp_name text
,mgr_id INT
);

INSERT INTO TEMP.employees
VALUES(1,'Thomas',3)
,(2,'Niyaz', 4)
,(3,'Rohan', NULL)
,(4, 'Jennie',3);

SELECT * FROM TEMP.employees;


SELECT 
e.emp_name as employee_name
,m.emp_name as manager_name -- rename the column so its possible to under the structure

FROM temp.employees as e -- employees
LEFT JOIN temp.employees as m -- managers
	ON e.mgr_id = m.emp_id -- identifying which id is the parent and which id is the child