-- 테이블 : 생성, 수정, 삭제
-- 데이터 : 생성, 수정, 삭제, (조회)

ddl : 테이블 조작

테이블 생성
create table 테이블명
(
	컬럼명 컬럼타입 기타속성/제약,
	컬럼명 컬럼타입 기타속성/제약,
	컬럼명 컬럼타입 기타속성/제약,
	컬럼명 컬럼타입 기타속성/제약,
	컬럼명 컬럼타입 기타속성/제약,
	컬럼명 컬럼타입 기타속성/제약
);

postgreSQL 주요 데이터 타입(컬럼타입)
	정수 	:	smallint, integer(int), bigint
	실수		:	numeric(전체자리, 소수자리), real, double precision
	문자		:	char(n) 고정길이, varchar(n) 가변길이, text 길이제한 없이 문자열
	날짜		:	date 날짜, time 시간, timestamp 날짜+시간
	논리		: 	boolean	(trne|false)
	기타		:	json, jsonb, uuid ...등 (vector)

	* varchar(8) : 문자 글자수 8자리 지정

create table kimbosuk	--테이블 설계 정의		테이블 스키마
(
	no numeric(3),	-- 3자리 숫자
	name varchar(8), -- 8자리 문자
	birth date		-- 날짜
)

select * from kimbosuk



create table kimbosuk2
(
	no integer,
	name varchar(16),
	birth date,
	created_at timestamp default now(),	-- 생성일시 기본값 현재시간
	is_active boolean default true	-- 논리형 기본값 창
)

select * from kimbosuk2


-- 테이블 목록 확인
select table_name
from information_schema.tables
where table_schema = 'public';

select table_name
from information_schema.tables
where table_schema = 'public'
and table_name like '%kim%';


------------------------------------------
테이블 복사

create table as	...

select * from dept2;

> dept2 테이블 복사 -> dept3 테이블 생성
> 테이블 구조 + 데이터
create table dept3
as
select * from dept2;

select * from dept3

> 테이블 구조 일부 + 데이터	-> dept4 테이블 생성
create table dept4
as
select dcode, dname from dept2
--where dcode in (1001, 1002, 1003)

select * from dept4

> 테이블 구조만 (데이터제외)	-> dept5 테이블 생성
create table dept5
as
select * from dept2
where 1=2;	--테이터 조회 안되게 거짓 조건

delete table dept5

> 구조만 복사 PostgreSQL 전용 문법
create table dept6 (like dept2 including all);
-- 기본값, null, pk 제약조건도 다 복사

select * from dept6

--------------------------------------------------

테이블 변경(수정)

select * from dept4

> loc 컬럼 추가
alter table dept4
add column loc varchar(32);

> lv 컬럼 추가 기본값 1
alter table dept4
add column lv integer default 1;

> 컬럼 이름 변경 loc -> area

alter table dept4
rename column loc to area;

select * from dept4

> 컬럼 타입 변경

alter table dept4
alter column area type varchar(50);

> 컬럼 기본값 변경 (제약/속성)

alter table dept4
alter column lv set default 2;

컬럼 삭제 	lv 컬럼 삭제

alter table dept4
drop column lv;

> 테이블 이름 변경

alter table dept4
rename to bosuk;

select * from bosuk;

> 테이블 초기화
truncate table 테이블명;

select * from bosuk;
truncate table bosuk;

> 테이블 삭제
drop table 테이블명;

drop table bosuk;

--
drop table if exists dept5;
select * from dept5;
select * from dept6;






