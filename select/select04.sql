--DB 함수

-- 단일행 함수, 복수행 함수


-- 행 하나에 적용해서 행마다 결과가 나오는 함수 : 단일행 함수 ( 문자, 숫자, 날짜, 형변환 ... )



SELECT initcap('abc'); 

select ename, initcap(ename) from emp;

select name, LOWER(name), UPPER(name) from student;

select name, LENGTH(name) from student;

select LENGTH('abcd'), OCTET_LENGTH('abcd'),		--사이즈 몇바이트  (오라클DB기준:LENGTHB)
       LENGTH('한글'), OCTET_LENGTH('한글');	--한글은 한글자에 3바이트
		


-- emp 직원이름이 5글자 이상한 직원들은?
select *
from emp
where LENGTH(ename) >= 5;


SELECT '아침'||'점심',
	CONCAT('아침', '점심');


--     SUBSTR(대상값|컬럼, 시작지점(1~), 자릿수)
SELECT SUBSTR('abcdefg', 1, 3);
select SUBSTR(name, 3, 5) from student;

SELECT
	LEFT('abcdefg', 3),
	RIGHT('abcdefg', 3);

	--뒤에서 4번째부터 2글자    -4, 2 XXX
select 
	RIGHT('abcdefg', 4),
	LEFT(RIGHT('abcdefg', 4), 2),
	SUBSTR(RIGHT('abcdefg', 4), 1, 2);


--특정 대상의 시작위치
select
	'2026-02-14 10:11:36',
	STRPOS('2026-02-14 10:11:36', '-'),
	POSITION(':' IN '2026-02-14 10:11:36'),
	STRPOS('2026-02-14 10:11:36', '-'),
	SUBSTR('2026-02-14 10:11:36', 5+1),
	SUBSTR('2026-02-14 10:11:36', (STRPOS('2026-02-14 10:11:36', '-'))+1),
	STRPOS(SUBSTR('2026-02-14 10:11:36', (STRPOS('2026-02-14 10:11:36', '-'))+1), '-'),
	STRPOS('2026-02-14 10:11:36', '-') + STRPOS(SUBSTR('2026-02-14 10:11:36', (STRPOS('2026-02-14 10:11:36', '-'))+1), '-')
	-- 5													3
	; --두번째 - 표시 위치값

-- split_part(대상값, 구분자, 몇번째)  
select 
	'2026-02-14',
	split_part('2026-02-14', '-', 1),
	split_part('2026-02-14', '-', 2),
	split_part('2026-02-14', '-', 3);

select tel,
	split_part(tel, ')', 1),
	strpos(tel, ')'),
	substr(tel, 1, 3),
	substr(tel, 1, strpos(tel, ')')-1)
from student;
--055)381-2158
--지역번호 추출

select
lpad('문자', 10, '-'),
rpad('abcd', 8, '*'),
lpad(5::text, 2, '0'),	-- 숫자::text  문자형태로 전환
lpad(5::text, 3, '0'),
lpad(19::text, 2, '0')

-- 공백/특정문자 양쪽 제거
trim()

select
	'*' || trim(' abcd ') || '*',
	'*' || ltrim(' abcd ') || '*',
	'*' || rtrim(' abcd ') || '*',
	'*' || ' abcd ' || '*',
	ltrim('**abcd**', '*'),
	rtrim('//abcd//', '/')



--replace(대상, 찾는값, 바꿀값)
select
	replace('abcde', 'c', '!');

select
	birthday,
	replace(birthday::text, '-', '/')
from student



-- 숫자


select
	round(1.123),
	round(1.789),
	round(1.789, 1),	--소숫점 1번쨰 자릿수 까지 반올림
	round(1.7891234, 3),
	round(1.7891234, 0),
	round(3421.7891234, -1),
	round(3421.7891234, -2),
	trunc(1.7891234, 2), --버림
	mod(15, 4),	-- 나머지 연산자
	15%4,
	ceil(123.123),	-- 가장 인접한 큰 정수
	floor(123.123) -- 인접한 작은 정수
	power(2, 5)	-- 제곱함수 	2의 5제곱
	power(3, 4) -- 3의 4제곱

-- 주의사항 나누기
select
	7/2,			--정수/정수 -> 결과도 정수(소수점 자릿수 손실)
	7/2.0,			--2.0 실수형
	7::numeric/2	--numerinc 자료형 변환


select
	row_number() over() 행번호,
	ceil(row_number() over() / 3.0) 그룹번호,
	ceil(row_number() over() / 4.0) 팀번호,
	empno,
	ename
from emp;

/*
	1 / 3.0 = 0.333 -> 1
	2 / 3.0 = 0.666 -> 1
	3 / 3.0 = 1.0	 -> 1

	4 / 3.0 = 1.333 -> 2
	5 / 3.0 = 1.666 -> 2
	6 / 3.0 = 2.0   -> 2
*/

----------------------------------------------
-- 날짜

select
	current_date, -- 현재 날짜
	now()	-- 현재 날짜 + 시간
	current_timestamp
;

select		-- 날짜의 간격/기간
	age('2026-05-15', '2026-12-05'),
	age('2026-12-05', '2026-05-15'),
	'2026-05-15'::date - '2026-12-05'::date,	--dete 날짜로 타입 변환	날짜 - 날짜 연산
	-- 일수 단의의 차이
	age('2026-02-29', '2026-11-31')
;

-- 월단위
select
	extract(month from age('2026-12-05', '2026-05-15')),
	extract(month from age('2026-12-05', '2024-05-15')),
	extract(year from age('2026-12-05', '2024-05-15')),
	extract(day from age('2026-12-05', '2024-05-15')),
	extract(year from age('2026-12-05', '2024-05-15')) * 12 + extract(month from age('2026-12-05', '2024-05-15')), age(current_date, '2024-05-15')
;


select
	current_date + interval '3 months',
	current_date + interval '6 months',
	current_date + interval '9 months',
	current_date - interval '4 months',
	current_date - interval '3 years',
	current_date - interval '3 day',
	current_date + interval '24 day',
	(current_date + interval '3 days')::date	-- 시간 제외하고 날짜만 남기기
;

select
	now(),
	date_trunc('day', now()),
	date_trunc('months', now()),
	date_trunc('years', now()),
	current_date + 7,		-- date 타입 + 연신 일단위 계산
	current_date + interval '7 days',
	-- 다음달의 첫날
select
	date_trunc('month', current_date + interval '1 month'),
	-- 저번달의 다음날
	((date_trunc('month', current_date)) - interval '1 day')::date



select
	hiredate,
	extract(year from hiredate),
	extract(month from hiredate),
	extract(day from hiredate),
	age(current_date, hiredate)	-- 오늘기준 근속일
from emp;
	