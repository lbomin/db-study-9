ddl 테이블 제약조건

- default : 저장되는 값이 없을때 저장할 기본값

create table kimbosuk3	--테이블 설계 정의		테이블 스키마
(
	no numeric(3) default 0,	-- 3자리 숫자
	name varchar(8) default 'noname', -- 8자리 문자
	birth date default current_date		-- 날짜
)

select * from kimbosuk3

insert into kimbosuk3
values(1, 'name1', '2020-11-12')

insert into kimbosuk3
values(2, null, '2020-11-14')

insert into kimbosuk3 (no,birth)
values(3, '2020-11-14')

insert into kimbosuk3 (no,name)
values(3, 'name3')

insert into kimbosuk3 (name,birth)
values('name4', '2020-11-16')

insert into kimbosuk3
values(default, default, default)

insert into kimbosuk3
values(6, '123', default)

------------------------------------------

unique : 중복되지 않는 유일한 값
not null : null 값 저장불가

무결성 ( db 기본내용 > 키값 > 중복 x + not null)
	> 정확성 : 실제값이 정확하게 올바르게 저장
			키 저장 	: 172.4	-> 1724
			생일		: 1995-01-01 -> 1989-06-04
	> 일관성 : 같은 의미를 가진 데이터는 일관된 값을 보존(보유) > 데이터가 동일
			식당 테이블 키오스크 : 15000원
			식당 포스기(인포카운터) : 13000원
	> 완전성 : 필요 데이터가 존재
			회원가입 > 전화번호 인증 필수 > 전화번호:null ?? xx
			배달주문 > 메뉴O, 주문자O > 메뉴만 있고 주문자가 없으면 ㄴㄴ
	> 신뢰성 : 데이터에 대한 믿음 
			계좌 잔액 10만원 -> 조회할때마다 10만원 > 조회만 했는데 8만 9만으로 변하면 안됨
			신발 구매 > 재고확인 1개 > 창고 > 가지러갔더니 0개? 없네? 이런일 없게

check : 저장 가능한 범위 설정

-----------------------------------------------------

create table tl
(
	no numeric(3) unique,
	name varchar(8) not null,
	birth date
);

insert into tl
values(1, '111', current_date)

insert into tl
values(2, null, current_date)
-- 오류:  "name" 칼럼(해당 릴레이션 "tl")의 null 값이 not null 제약조건을 위반했습니다.

insert into tl
values(2, '222', current_date)

insert into tl
values(2, '333', current_date)
-- 오류:  중복된 키 값이 "tl_no_key" 고유 제약 조건을 위반함

insert into tl
values(3, '333', current_date)

select * from tl

insert into tl (no, birth)
values(4, current_date)

insert into tl (name, birth)
values('444', current_date)

---------------------------

create table t2
(
    no numeric constraint t2_no_unique unique,
    name varchar(8) constraint t2_name_notnull not null,
    birth date,
    score numeric(3) constraint t2_score_check
        check (score between 0 and 100),
    pass varchar(2) constraint t2_pass_check
        check (pass in ('y','n'))
);

데이터 타입
숫자 / 문자 / 날짜
numeric, integer / varchar, text / date, timestamp

numeric(자릿수)
numeric(3) : 3자리수

numeric(전체자리수, 소수점 자리수)
numeric(6, 3) : 전체 6자리, 소수점 3자리

numeric : 자리수 없이 표기 > 제한없는 숫자

varchar(글자수)
varcher(6) : 6글자, 한글 6글자 포함 <- pgsql은 글자수, oracle은 바이트
			바이트 : 숫자 영문 1바이트, 한글 3바이트
			varchar(12)	-> 12자리? 12바이트? 인식기준 확인
						-> 12바이트일땐 한글은 4글자까지

date / timestamp

boolean true / falsc

-------------------------------------------

insert into t2
values(1, '111', current_date, 60, 'y')

select * from t2

insert into t2
values(1, '111', current_date, 60, 'y') -- 중복위반

insert into t2
values(2, null, current_date, 60, 'y')	-- not null 위반

insert into t2							
values(2, '222', current_date, 160, 'y') -- score 범위 위반

insert into t2
values(2, '222', current_date, 60, 'ㅅ') -- pass y, n 위반

insert into t2
values(2, '222', current_date, 60, 'n')

----------- boolean 컬럼

create table t3
(
	co integer,
	pass boolean default false
)

insert into t3 values(1, true)
insert into t3 values(2, false)
insert into t3 values(3)

select * from t3 where pass = false

select * from t3 where pass

select * from t3 where not pass

select *
from information_schema.table_constraints
where table_name = 't2';

