타입 변환

to_char		문자로
to_date		날짜로
to_number	숫자로
::타입	postresql  형변환 연산자	::int  ::text  ::date  ::numeric
cast(값 as 타입)   sql 형변환



select 2 + 3;
select 2 + '3';	-- 자동형변환(암묵적/묵시적) : '4' 숫자로 바꿔서 계산
select 2 || '4';
select 2 + '4'::int; 		-- 명시적 형변환
select 2 + cast('4' as int) -- 명시적 형변환


select sal + 500 from emp;

select jumin::numeric + 500 from student;

select 
	12345,
	12345::text,
	to_char(current_date, 'yyyy'),
	to_char(current_date, 'yy'),
	to_char(current_date, 'mm'),
	to_char(current_date, 'dd'),
	to_char(current_date, 'day'),	-- 요일
	to_char(current_date, 'q')		-- 분기
;

select
	to_char(birthday, 'yy'),
	to_char(birthday, 'mm'),
	to_char(birthday, 'dd')
from student;
	--			y m d	q day	hh24	mi	ss
select
	to_char(current_date, 'yyyy-mm-dd hh24:mi:ss'),
	to_char(current_timestamp, 'yyyy-mm-dd hh24:mi:ss'),
	to_char(now(), 'yyyy-mm-dd hh24:mi:ss'),
	to_char(now(), 'yyyy-mm-dd hh:mi:ss'),
	to_char(now(), 'yyyy-mm-dd am hh:mi:ss')
;

select
	'12345'::int,
	to_number('12345', '99999'),
	to_number('12345', '999'),	-- 데이터 손실
	'123456789'::int,
	'123456789123456789'::numeric,
	-- '123456789123456789'::int		--int 정수형 숫자
	5/2,
	5/2.0,
	5/2::numeric,
	to_number('12a345', '99999'),
	to_number('12,345', '99999'),
	to_number('12,345', '99,999')
;








