1. 학생 테이블 (student) 과 학과 테이블 (department) 테이블을 사용하여 
학생이름, 1전공학과번호(deptno1) , 1전공 학과 이름을 출력하세요.

select s.name STU_NAME, s.deptno1, d.dname "DEPT_NAME"
from student s, department d
where s.deptno1 = d.deptno;



2. emp2 테이블과 p_grade 테이블을 조회하여
현재 직급이 있는 사원의 이름과 직급, 현재 연봉,
해당 직급의 연봉의 하한금액과
상한 금액을 아래 결과 화면과 같이 출력하세요.

select * from emp2;
select * from p_grade;

select * 
from emp2
where position is not null;

select e.name, e.position, 
TO_CHAR(e.pay, 'FM999,999,999'), 
TO_CHAR(p.s_pay, 'FM999,999,999') "LOW PAY", 
TO_CHAR(p.e_pay, 'FM999,999,999') "HIGH PAY"
-- from emp2 e, p_grade p
-- where e.position = p.position
from emp2 e 
left OUTER JOIN p_grade p
ON e.position = p.position
where e.position is not null;




3. Emp2 테이블과 p_grade 테이블을 조회하여
사원들의 이름과 나이, 현재 직급 , 예상 직급 을 출력하세요.
예상 직급은 나이로 계산하며 해당 나이가 받아야 하는 직급을 의미합니다.
나이는 '2010-05-30'을 기준으로 하되 가능하면 trunc 로 소수점 이하는 절삭해서 계산하세요.

select * from emp2;
select * from p_grade;

select 
	e.name,
	2010 - TO_CHAR(birthday, 'YYYY')::int + 1 나이,			-- 기준년도 - 태어난년도 + 1 -> 한국나이
	--2010 - extract('year' from birthday) + 1 나이,			-- 기준년도 - 태어난년도 + 1 -> 한국나이
	e.position 현재포지션,
	p.position 나이에맞는포지션
from emp2 e, p_grade p
--where 나이 BETWEEN p.s_age AND p.e_age;
where (2010 - TO_CHAR(birthday, 'YYYY')::int + 1) BETWEEN p.s_age AND p.e_age;


-- 만나이 계산?
--생일 일자까지 계산
select
	birthday,
	'2010-05-30'::date,
	TO_DATE('2010-05-30', 'YYYY-MM-DD'),
	'2010-05-30'::date - birthday,
	('2010-05-30'::date - birthday) / 365.0,
	ROUND(('2010-05-30'::date - birthday) / 365.0, 0),
	TRUNC(('2010-05-30'::date - birthday) / 365.0, 0),
	('2010-05-30'::date - birthday) / 365,
	AGE('2010-05-30'::date, birthday),
	extract('year' from AGE('2010-05-30'::date, birthday))
from emp2;

4 . customer 테이블과 gift 테이블을 Join하여 
고객이 자기 포인트보다 낮은 포인트의 상품 중 한가지를 선택할 수 있다고 할 때
Notebook 을 선택할 수 있는 고객명과 포인트, 상품명을 출력하세요.

select * from customer;
select * from gift;

select *
from customer c, gift g
where c.point BETWEEN g.g_start AND g.g_end
--AND g.gname = 'Notebook';
AND g.gno = 7;


select c.gname, c.point, g.gname
from customer c, gift g
where c.point >= g.g_start
--AND g.gno = 7
order by c.gno, g.gno;


select c.gname, c.point, 'Notebook' gname --g.gname
from customer c, gift g
where c.point BETWEEN g.g_start AND g.g_end
AND g.gno >= 7;

5. professor 테이블에서 교수의 번호, 교수이름, 입사일, 자신보다 입사일 빠른 사람 인원수를 출력하세요. 
단 자신보다 입사일이 빠른 사람수를 오름차순으로 출력하세요.

select count(*) 
--select *
from professor
where hiredate < '1987-01-30';

select 
	p1.profno, p1.name, p1.hiredate,
	p2.profno, p2.name, p2.hiredate
from professor p1, professor p2
where p1.hiredate > p2.hiredate;

select 
	p1.profno, p1.name, p1.hiredate, count(*)
from professor p1, professor p2
where p1.hiredate > p2.hiredate
group by p1.profno, p1.name, p1.hiredate
order by p1.hiredate;

select 
	p1.profno, p1.name, p1.hiredate, count(*)	--group by 기준이 pk(기본키) 인 경우, 그에 종속된 컬럼 select 가능
from professor p1, professor p2
where p1.hiredate > p2.hiredate
group by p1.profno
order by p1.hiredate;


select 
	p1.profno, p1.name, p1.hiredate,
	p2.profno, p2.name, p2.hiredate
from professor p1 left outer join professor p2
ON p1.hiredate > p2.hiredate;

select 
	p1.profno, p1.name, p1.hiredate, count(p2.profno)	--group by 기준이 pk(기본키) 인 경우, 그에 종속된 컬럼 select 가능
from professor p1 left outer join professor p2
ON p1.hiredate > p2.hiredate
group by p1.profno
order by p1.hiredate;


select 
	profno, name, hiredate,
	(RANK () OVER (order by hiredate)) - 1 "COUNT"
	--(DENSE_RANK () OVER (order by hiredate)) - 1 "COUNT"
from professor;


6. emp 테이블에서 사원번호,
사원이름, 입사일, 자신보다 먼저 입사한 사람 인원수를 출력하세요. 
단 자신보다 입사일이 빠른 사람수를 오름차순으로 출력하세요.


select *
from emp;


select empno, ename, hiredate,
	RANK () OVER (order by hiredate) - 1  "COUNT"
from emp;


select e1.empno, e1.ename, e1.hiredate, COUNT(e2.empno)
from emp e1 LEFT OUTER JOIN emp e2
ON e1.hiredate > e2.hiredate
group by e1.empno, e1.ename, e1.hiredate
order by e1.hiredate;



