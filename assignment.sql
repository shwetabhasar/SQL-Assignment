use demo;
show tables;
select * from EMP;
select * from Dept;

-- List all employees of department 20
SELECT * FROM EMP
WHERE DEPTNO = 20;

-- List employees earning more than 2500
SELECT * FROM EMP
WHERE SAL > 2500;

-- List all employees whose job is SALESMAN
SELECT * FROM EMP
WHERE JOB = 'SALESMAN';

-- Display employees whose job is CLERK and ANALYST
SELECT * FROM EMP
WHERE JOB IN ('CLERK', 'ANALYST');

-- List employees whose name starts with S
SELECT * FROM EMP
WHERE ENAME LIKE 'S%';

-- List employees having exactly 5 characters in their job
SELECT * FROM EMP
WHERE JOB LIKE '_____';

-- List employees whose salary is between 2000 and 8000
SELECT * FROM EMP
WHERE SAL BETWEEN 2000 AND 8000;