# ------------30/11/2026  Monday---------------
#------------------SQL Functions-------------------

use demo;
Show tables;
select * from Emp;
select * from Dept;


#Display the Maximum and Minimum Salry from emp table
select max(Sal) from Emp;
select min(Sal) from Emp;

# Write a query give the total no of employee
select count(empno) from Emp;

#Write a query give the no of employee who have commission
select count(comm) from Emp  where comm > 0;

#List no of emp from dept 30
select count(deptno) from emp where deptno=30;

#Total salary from dept 30
select sum(sal) from emp where deptno=30;

#No.Of clerks from dept 20
select count(*) from emp where deptno=20 and job='Clerk';

#List highest & lowest salary earned by salesman
select max(sal) from Emp where job='salesman';
select min(sal) from Emp where job='salesman';

#-------Group By Clause--------
select * from Emp;

#Find total salry from all departments
select deptno, sum(sal) from Emp group by deptno;
 
# Find max sal from each job
select job,max(sal) from Emp group by job;

# Display 
select job,max(sal) from Emp group by job  having max(Sal>1500);

# Display job wise hightst salary only if the highest salry is more than 1500 excluding department 30 and sort the data best on the highst salary in the asceding order
select job,max(sal) as highest_sal from Emp where deptno not in(30) group by job having max(Sal)>1500 order by highest_sal asc;  

#Dispay the department no along with no of employee in .
select deptno, count(*) from EMP GROUP BY deptno;

#Display the deptno which are having more than 4 enployee in them.
select deptno, COUNT(*) from EMP GROUP BY deptno having COUNT(*) > 4;

#Display the max sal for each of the job excluding all the employee whos name end with 'S'.
select job, MAX(SAL) from EMP where ENAME not like '%S' GROUP BY job;

#Display the deptno which are having more than 9k as there departmental total salary.
select deptno, SUM(SAL) from EMP GROUP BY deptno having SUM(SAL) > 9000;


