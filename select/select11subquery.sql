/********************/
서브쿼리 (Sub-Query)

SELECT (쿼리 : 스칼라 서브쿼리)
FROM (쿼리 : 인라인 뷰)
WHERE (쿼리 : 서브쿼리)
;


SELECT * FROM EMP;

--20번 부서사람들만 조회
SELECT * FROM EMP
where deptno = 20;


사번이 7844인 사원과 같은 부서 사람들 조회

SELECT * FROM EMP
where deptno = 30;

SELECT * FROM EMP
where deptno = (SELECT deptno
FROM EMP
where empno = 7844);

------------------------------------------
select * from emp2;
select * from dept2;

--포항 사무실에서 일하는 직원 목록 조회

--JOIN
select *
from emp2 e, dept2 d
where e.deptno = d.dcode
AND d.area = 'Pohang Main Office';

--서브쿼리

select *
from emp2
where deptno IN (select dcode
from dept2
where area = 'Pohang Main Office');



--포항 사무실에서 일하는 직원 목록 조회 + 0001번 부서를 제외하고
select *
from emp2
where deptno IN (select dcode
from dept2
where area = 'Pohang Main Office')
AND deptno <> '0001';



select *
from emp2
where deptno IN (select dcode
from dept2
where area = 'Pohang Main Office'
AND dcode != '0001' )

--------------------------------------------------

select *
from emp2
where deptno IN (select dcode
from dept2
where area = 'Pohang Main Office'
AND dcode = deptno );

select *
from emp2
where EXISTS (select dcode
from dept2
where area = 'Pohang Main Office'
AND dcode = deptno );

select *
from emp2 e2
where EXISTS (select dcode
from dept2
where area = 'Pohang Main Office'
AND dcode = e2.deptno );

----------------------------------------------------
student

select * from student;

> 학번 9513 학생의 키보다 작은 학생들 조회


select height
from student
where studno = 9513;

select *
from student
where height < (select height
from student
where studno = 9513)
;


> 2학년 중 제일 많이 나가는 몸무게보다,
전체 학생들 중 몸무게가 더 많이 나가는 학생 목록 조회

select *
from student
where weight > (select MAX(weight)
from student
where grade = 2);

select MAX(weight)
from student
where grade = 2;

----------------------
ANY
ALL

--학년별 가장 큰몸무게
select grade,MAX(weight)
from student
group by grade;

select *
from student
where weight <ALL (select MAX(weight)
from student
group by grade);

비교군 < ANY (58 81 83 82) < 83
비교군 < ALL (58 81 83 82) < 58
비교군 > ANY (58 81 83 82) > 58
비교군 > ALL (58 81 83 82) > 83

서브쿼리 결과
>> 내부에 존재하는가 EXISTS
>> 단일행 비교 = < IN
>> 다중행 비교 IN , NOT IN , >ANY ALL
>> 다중컬럼 비교 (컬럼수에 맞춰서) = IN ...

------------------------------
각 학년별로 가장 큰 몸무게를 가진 학생들 조회



select *
from student
where weight IN (select MAX(weight) --(58 81 83 82)
from student
group by grade );


select *
from student
where (grade, weight) IN (select grade, MAX(weight) --(58 81 83 82)
from student
group by grade );


---------------------------------
emp2 기준 전체 평균급여보다 많이 받는 직원들 조회

select *
from emp2
where pay > (select AVG(pay)
from emp2);

----------------------------------
emp2 특정 사람의 포지션의 평균급여
'AL Pacino' or 19960101


select position
from emp2
where empno = 19960101;
--where name = 'AL Pacino'

select ROUND(AVG(pay))
from emp2
where position = (select position
from emp2
where empno = 19960101);


--emp2 기준, 각자 자기자신의 직급(position)의 평균급여보다 많이 받는 직원

select *
from emp2 A
where pay > (select ROUND(AVG(pay))
from emp2 B
where B.position = A.position)
--where position = 각자 자신의 포지션;

select ROUND(AVG(pay))
from emp2 B
where B.position = 'Section head'

--emp2 기준 자신과 같은 고용형태(emp_type)의 평균급여보다 적게 받는 직원 목록 조회

select *
from emp2 A
WHERE pay < (
select AVG(pay)
from emp2 B
where B.emp_type = A.emp_type
);

select AVG(pay)
from emp2 B
where B.emp_type = 'Perment employee';


------------------------------------------------
--select

사원이름 부서번호 부서이름
select * from emp2;
select * from dept2;

-- join
select e.name, e.deptno, d.dname
from emp2 e, dept2 d
where e.deptno = d.dcode

select e.name, e.deptno,(select dname
						from dept2
						where dcode = e.deptno)
from emp2 e;

select dname
from dept2
where dcode = '1004'



select * from panmae;
select * from product;

-- 날짜, 상품코드, 상품명

-- join
select pa.p_date, pa.p_code, pr.p_name
from panmae pa, product pr
where pa.p_code = pr.p_code

-- subquery
select pa.p_date, pa.p_code,(select p_name
						from product
						where p_code = pa.p_code)
from panmae pa;

---------------------------------------
-- from 서브쿼리

select empno, ename, job, sal, comm
from emp;

select empno, ename, job --, sal	from 절에 속해있는 select 결과를 테이블(뷰)로 간주
from(
select empno, ename, job
from emp)
;

select 
	enum, 
	emp_name, 
	김보석
from(
	select -- 컬럼 별칭 설정시, 외부 조회시에도 별칭을 컬럼명으로 인식
		empno enum, 
		ename emp_name, 
		job 김보석
	from emp)
;



select *
from(
select e.name, e.deptno, d.dname
from emp2 e, dept2 d
where e.deptno = d.dcode
);



--emp2 기준 자신과 같은 고용형태(emp_type)의 평균급여보다 적게 받는 직원 목록 조회

select emp_type, trunc(avg(pay)) avg_pay
from emp2
group by emp_type

--select a.name, a.pay, b.avg_pay
select *
from emp2 a , (select emp_type, trunc(avg(pay)) avg_pay
				from emp2
				group by emp_type) b
where A.EMP_TYPE = B.EMP_TYPE
and a.pay < b.avg_pay
;

-- emp2 내 pay 내 emp_type 평균급여
select name, pay, emp_type, trunc((select avg(pay)
								from emp2
								where emp_type = a.emp_type))
from emp2 a;





