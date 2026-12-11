-- 서브쿼리 2

행번호 :	row_number() over()
행번호 :	row_number() over(order by 기준)

select 
	row_number() over() row_number,
	studno,
	name
from student
-- where row_number < 5;

select *
from (select 
	row_number() over() row_number,
	studno,
	name
from student)
where row_number < 5;



select 
	row_number() over() row_number,
	studno,
	name
from student
limit 5		-- n개만 자른다


select 
	row_number() over(order by height) row_number,
	studno,
	name,
	height
from student
limit 5 
--where row_number <= 5;

select 
	row_number() over(order by height) row_number,
	studno,
	name,
	height
from student
limit 5 offset 5	-- limit 5개만 남겨, offset 5개 건너뚸	 페이징

-- 페이징 공식	lemit 한 페이지에 보여줄 갯수 offset(페이지번호 - 1) * 한 페이지에 보여줄 갯수
--							10						1		-1
--							10						2		-1	*  10
--							10						3		-1	*  10



-- 학생들 -> 3명씩 한팀 -> 팀별로 조회

select *
from(
select 
	row_number() over() row_number,
	ceil(row_number() over()/3.0) team,
	studno,
	name,
	height
from student
)
where team = 3;


----------------------------------------------
group by 집계 + subquery

부서별로 최대 급여

이름, 급여, 부서, 부서별최대급여

select ename, sal, deptno, max(sal) --ename, sal 집계기준도 아니고	집계결과+일반컬럼 같이 조회 안됨
from emp
group by deptno, ename -- 목적에 맞는 그룹화가 아님

select deptno, max(sal)
from emp
group by deptno


이름, 급여, 부서, 부서별최대급여

select a.ename, a.sal, a.deptno, b.max_sal
from emp a,(
select deptno, max(sal) max_sal
from emp
group by deptno
) b
where a.deptno = b.deptno

select a.ename, a.sal, a.deptno, (select max(Sal) from emp b where b.deptno = a.deptno) as "max_sal"
from emp a;



부서번호, 부서이름, 부서별최대급여
select * from emp
select * from dept

select deptno, max(sal)
from emp
group by deptno;

--join
select a.deptno, a.dname, b.max_sal
from dept a, (select deptno, max(sal) max_sal from emp group by deptno) b
where a.deptno = b.deptno


--subquery
select deptno, max(sal) max_sal, (select dname from dept where deptno = e.deptno)
from emp e
group by deptno





