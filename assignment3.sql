#------------SubQuery---------------30/11/2026--------------
#Query inside another query is called as subquery it is also called as nested query.
use demo;
show tables;
select * from emp;
select * from dept;

# List the employee working in the reserch department
select ename from emp where deptno in (select deptno from dept where dname='RESEARCH');


# List the employee working in the reserch department
SELECT * FROM EMP WHERE DEPTNO = ( SELECT DEPTNO FROM DEPT WHERE DNAME = 'RESEARCH');

#List the department name that are having analyst job profile.
SELECT DNAME FROM DEPT WHERE DEPTNO IN ( SELECT DEPTNO FROM EMP WHERE JOB = 'ANALYST');

# list the employees in the reserch and sales department.
SELECT * FROM EMP WHERE DEPTNO IN ( SELECT DEPTNO FROM DEPT WHERE DNAME IN ('RESEARCH', 'SALES'));

#List the department name which are having salesman in it.
SELECT DNAME FROM DEPT WHERE DEPTNO IN (SELECT DEPTNO FROM EMP WHERE JOB = 'SALESMAN');

#Display the employee whos location is having atleast 1 "O" in it.  Like '%O%'
SELECT * FROM EMP WHERE DEPTNO IN (SELECT DEPTNO FROM DEPT WHERE LOC LIKE '%O%');

#Lit the department name that are having atleast one employee in it.
SELECT DNAME FROM DEPT WHERE DEPTNO IN (SELECT DEPTNO FROM EMP);

#List the department name that  are having 4 employee in it.
SELECT DNAME FROM DEPT WHERE DEPTNO IN (SELECT DEPTNO FROM EMP GROUP BY DEPTNO HAVING COUNT(*) = 4);

#List display the department name which are having atleast 2 clerks in it.
SELECT DNAME FROM DEPT WHERE DEPTNO IN (SELECT DEPTNO FROM EMP WHERE JOB = 'CLERK' GROUP BY DEPTNO HAVING COUNT(*) >= 2);

#List the department name that having no employee at a all.
SELECT DNAME FROM DEPT WHERE DEPTNO NOT IN (SELECT DEPTNO FROM EMP);

select ename,sal+70000000 from emp;
select ename,sal-70000000 from emp;
select length ('ename') from emp;

#Display employee who have exactly 5  characters in their name and job coulmn.
select * from emp where ename like '_____' and job like '_____';

select replace(ename,'A','B') from emp;

select ename || 'work as' || job 'Statement' from emp;

