
-- select 컬럼 from 테이블;
조건 where 절
필터링 가능

select ...
from ...
where ...

select * from emp;

select * from emp where empno = 7369;

select *			-- 전체 칼럼 조회
from emp			-- emp 테이블에서
where sal > 2500; 	-- sal 값이 2500보다 큰 경우

select ename			-- 전체 칼럼 조회
from emp			-- emp 테이블에서
where sal > 2500; 	-- sal 값이 2500보다 큰 경우

select *
from emp
where job = 'SALESMAN';


-- 부서번호가 10번인 사람들의 정보 조회
select *
from emp
where deptno = 10;


-- 부서번호가 10번이 아닌 사원 정보
-- 10번 부서가 아닌 다른 사람들 정보
select *
from emp
-- where deptno != 10;
where deptno <> 10;


-- and or
select *
from student
where weight >= 55; -- 몸무게 55kg 이상

-- 몸무게 55kg - 70kg
select *
from student
where weight between 55 and 70; -- 55 <= 대상 <= 70
-- where weight >= 55 and weight <= 70; 



-- student 학생 테이블  1-3학년만 조회
select *
from student
-- where grade >= 1 and grade <= 3;
-- where grade between 1 and 3;
-- where grade = 1 or grade = 2 or grade = 3;
-- where grade != 4;
-- where grade <> 4;
where grade in (1,2,3);


-- not
-- 2학년 4학년만 조회
select *
from student
-- where grade in (2,4);
-- where grade = 2 or grade = 4;
-- where grade != 1 and grade <> 3;
where grade not in (1,3);


-- 패턴 검색
like   패턴검색(문자)
	% : 0-n개 아무 갯수나
	_ : 해당 위치에 한개

select *
from emp
-- where ename = 'SMITH';
-- where ename like '%M%';
-- where ename like 'M%'
-- where ename like '%M'
where ename like '__M%'

select * from emp;

select *
from emp
where comm is not null;
-- where comm is null;
-- where comm = null;	비교 X


-- 날짜 비교
-- 미래일수록 큰 값, 과거일수록 작은값

select *
from emp
--where hiredate = '81/02/20';
--where hiredate = '1981-02-20';
where hiredate <= '1981-04-05';
--where c_date <= '1989-06-04';
--고용일자(취업일)

/************************************/
-- 정렬
-- 기본 조회는 정렬이 보장되지 않음
order by
order by 정렬기준칼럼 [asc(오름차순) | desc(내림차순)]

select *
from emp

select ...
from ...
where ...
order by ...

select ...
from ...
order by ...

select *
from student
order by name asc;
--order by name;  asc는 생략 가능(오름차순이 기본값)

select *
from student
order by name desc;

-- 학년 내림차순 정렬 -> 이름과 학년만 조회
select name, grade
from student
order by grade desc;

-- 1,2,3 학년 학생들만 이름, 학년, 키	정보만 조회할건데, 키 내림차순 조회
select name, grade, height
from student
where grade in (1,2,3)
order by height desc;

select name, grade, height
from student
order by height, grade;

select *
from student		-- 날짜도 정렬	오름차순 작은값->큰값
--order by birthday asc;
order by birthday desc;


--null 정렬
select *
from emp
--order by comm;
order by comm desc;

select *
from emp
order by comm nulls first;
--order by comm nulls last;

select *
from emp
where comm is not null
order by comm desc;