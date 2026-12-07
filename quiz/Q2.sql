1.
--emp 테이블 사전기준 이름순 정렬.
select *
from emp
order by ename;

2.
--emp 테이블 부서번호 별 정렬 + 급여가 높은 순서대로
select *
from emp
order by empno, sal;

3.
--emp 급여가 2000이 넘는 사람들 중 급여가 높은 순서대로
select *
from emp
where sal > 2000
order by sal desc;

4.
--student 테이블 1학년을 제외하고, 나이가 어린순서대로
select *
from student
where grade >= 2
order by birthday desc;

1) dept 테이블을 활용하여 아래와 같은 결과를 만드는 쿼리를 작성하세요
select deptno as "부서번호", dname as "부서이름", loc as "위치"
from dept ;

2) professor 테이블을 활용하여 아래와 같은 결과를 만드는 쿼리를 작성하세요
select 
(name || '(' || id || ')') as "교수정보",
POSITION as "POSITION",
hiredate as "입사일자",
email as "이메일"
from professor;