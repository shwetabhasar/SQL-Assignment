#---------30/11/2026-----------Joins---------------Monday----------

use demo;
select * from emp;
select * from dept;

#Display employee name along with department name
select a.ename,a.sal,b.dname from emp a,dept b;

#Display employee name and his department name for the employee whos name start with s
select a.ename,b.dname from emp a,dept b where a.deptno=b.deptno and a.ename like 's%';

