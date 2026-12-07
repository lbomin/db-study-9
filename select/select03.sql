
-- 집합 연산자
-- 조회 결과를 집합 연산

-- 합집합 
union		(합치면서 중복 제거)
union all	(전체 다 합치고 중복 제거 안 함)

-- 교집합
intersect

-- 차집합
except

* 제약조건
1. 컬럼 갯수 동일
2. 컬럼 데이터 타입 동일
3. 컬럼명은 상관 없음

-- 101번 학과 학생, 102번 학과 학생의 종합 정보 조회

select *
from student
where deptno1 in (101,102);

select *
from student
where deptno1 = 101
union all
select *
from student
where deptno1 = 102;	

-- 101번 학과와 102학과에서 170이상 학생만

select *
from student
where deptno1 = 101
union all
select *
from student
where deptno1 = 102 and height > 170;	

select *
from student
where deptno1 = 101 or (deptno1 = 102 and height > 170);

-- 101학과 다니는 학생
-- 101학과 재직중인 교수
select studno, name, deptno1
from student
where deptno1 = 101
union all
select profno, id, deptno
from professor
where deptno = 101;



select studno 식별번호, name 이름, deptno1 학과
from student
where deptno1 = 101
union all
select profno, id, deptno
from professor
where deptno = 101
--order by 이름;
--order by 식별번호;
--order by 학과;
order by 2;



select studno 식별번호, name 이름, deptno1 학과, tel
from student
where deptno1 = 101
union all
select profno, id, deptno, null
--select profno, id, deptno, email,
--select profno, id, deptno, '연락처 비공개'
from professor
where deptno = 101



-- 교집합
-- 주전공 101	부전공 201

select *
from student
where deptno1 = 101 and deptno2 = 201;

select *
from student
where deptno1 = 101
intersect
select *
from student
where deptno2 = 201;



-- 차집합
select *
from student
where deptno1 = 101
except
select *
from student
where deptno2 = 201;











