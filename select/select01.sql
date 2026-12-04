1. Read 조회하기 -> Select 

SELECT 조회대상(컬럼명) FROM 테이블명;
조회대상 전체컬럼 ALL : *

테이블 구조 확인
pgAdmin -> 테이블정보 -> Properties -> Columns


select *
from information_schema.columns
where table_name = 'emp';



select * from dept;
SELECT * FROM DEPT;	  --전체조회   대소문자 구분 X

select * from fruit;
select * from loan;


select * from emp;
select job from emp;
select ename, job from emp;
select ename, job, hiredate from emp;


select
	ename,
	job,
	hiredate
from emp;


--컬럼의 별명 지정
select 
	컬럼명,
	컬럼명 AS "컬럼별칭",
	컬럼명 "컬럼별칭",
	컬럼명 컬럼별칭
from 테이블명;

SELECT
    empno AS "사원번호",
    ename AS "사원이름",
    job AS 직업,
    hiredate AS "고용일지"
FROM emp;

SELECT
    empno empnumber,
    hiredate empHireFate,
    hiredate "empHireFate"  -- 대소문자를 유지하려면 큰따옴표
FROM emp;

------------------------------------------------------------
조회시 리티럴 값 활용

select empno, ename, 123, '문자열' from emp;

select 123, '문자열' from emp;

select 123 number, '문자열' string from dept;
select * from dept;

-- from 없이 그냥 단독으로 select 가능
select 123, '문자열';

select
'문자' AS "문자 별칭",
1+2+3+4 숫자덧셈;

-------------------------------
-- 문자 이어붙이기
||

select '김' || '보석' || '바보';

select * from dept;
select deptno, dname from dept;
select deptno || dname from dept;

select
	'부서번호: '	|| deptno AS "부서번호",
	'부서이름: '	|| dname 부서이름
from dept;

-- concat 함수

select
	concat('부서번호', deptno),
	concat('부서이름', dname, '입니다')
from dept;

-----------------------------------
-- distinct 중복제거
select * from emp;
select job from emp;

select distinct job from emp;

select distinct (job) from emp;

select distinct job, deptno from emp;	-- 셋트로 보고 중복 제거

