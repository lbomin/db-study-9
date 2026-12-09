
복수행(다중행) 함수

count(대상)	갯수세기	대상에 따라서 갯수가 계산(null은 제외됨)
			* 전체, 기본 키(primary key, pk, 마더??)
			중복이 안되는 유니크 값, null이 아닌 값 존재

select *
from emp;

select count(*)
from emp;

select 
count(empno),
count(ename),
count(empno),
count(mgr),
count(comm)
from emp;

select
	count(*)
from emp
where comm is not null;

select
	count(*)
from emp
where comm is null;

-- student 4학년 학생 몇 명?
select 
count(*)
from student
where grade = 4;

수치 집계

sum / avg / max / min stodev / variance

select
	empno, ename,
	count(*)
from emp; -- group by 절 내에 있거나 하지 않으면 안 됨

-- 총 직원수, 전체급여 합계, 전체 성과금(comm) 합계
select 
	count(*), sum(sal), sum(comm)
from emp;

--- 10, 20 부서에 다니는 사람들만, 총 직원수, 전체급여 합계
select count(*), sum(sal), '김보석' 바보	-- 리티럴 값
from emp
where deptno in (10, 20);

select 
	count(height),
	count(studno),
	sum(height),
	avg(height),
	max(height),
	min(height),
	stddev(height),		-- 표준편차
	variance(height),	-- 분산
	avg(weight)
from student;



----------------------------------
그룹화 group by

select ....
from ...
where ...
group by 컬럼대상지정(지정된 컬럼으로 그룹지어 계산)
			* group by 에 지정한 칼럼 -> select 조회로 사용 가능
having 
order by ...


-- 학생들 학년별 평균 키

-- 이렇게 해도 볼 순 있음.
select '1', avg(height)
from student
where grade = 1
union all
select '2', avg(height)
from student
where grade = 2
union all
select '3', avg(height)
from student
where grade = 3
union all
select '4', avg(height)
from student
where grade = 4;

-- 근데 이건 너무 김보석 방식 같잖아..

-- 그래서 group by 사용
select grade, avg(height) --, name (그룹 밖에 있는건 안 됨)
from student
group by grade
order by grade;

select grade, avg(height), count(*), avg(weight)
from student
group by grade
order by grade;

select 
	studno, count(*)
from student
group by studno;

-- 1,2,3 학년만 학년별 평균 키	학년기준 내림차순 정렬
select grade, avg(height)
from student
where grade in (1,2,3)
group by grade
--order by 1 desc;
order by grade desc;

emp
1) 급여가 2000 이상인 직원 대상으로, 부서별 평균급여
select 
	deptno, avg(sal)
from emp
where sal >= 2000
group by deptno;

2) 부서별 평균급여가 2000 이상인 부서의 부서별 평균급여
select 
	deptno, avg(sal)
from emp
-- where avg(sal) >= 2000	<--- XXXXXXXXXXXXX group by 및 집계함수 결과 사용 불가
group by deptno
having avg(sal) >= 2000; -- group by 및 집계함수는 having에서 사용 가능

student
학생 학년별 평균 몸무게
평균 몸무게가 65키로 이상만
select grade, avg(weight)
from student
group by grade
having avg(weight) > 65;

student
4학년 제외 학생 학년별 평균 몸무게
평균 몸무게가 65키로 이상만
학년별 오름차순
select grade, avg(weight)
from student
where grade <> 4
group by grade
having avg(weight) > 65
order by grade;


select
	deptno, avg(sal)
from emp
group by deptno;

select
	job, avg(sal)
from emp
group by job;

select
	deptno, job, avg(sal)
from emp
group by deptno, job
order by job, deptno desc;