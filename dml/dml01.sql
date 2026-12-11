---------------------
dml 	테이블 내부의 데이터 조작

데이터(행단위) -> 컬럼값

저장		insert
수정		update
삭제		delete
병합		merge

insert into 테이블명 (컬럼명, 컬럼명, ...)
values (데이터값, 데이터값, ...)

--전체 컬럼에 데이터 저장 + 컬럼 순서에 맞춰서 저장 -> 컬럼명 생략 가능
-- 컬럼 갯수가 맞지 않으면 -> 컬럼 순서대로 앞에서브타 자징, 니머지는 기록값
insert into 테이블명
values (데이터값, 데이터값, ...)

select * from kimbosuk;

insert into kimbosuk (no, name, birth)
values (1, '김보석', current_date);

insert into kimbosuk (no, name, birth)	-- 컬럼/값 순서가 다름. 컬럼 타입이 다
values ('이보석', 2,  current_date);	-- 저장불가

insert into kimbosuk (no, name, birth)
values (2, '이보석', current_date);

insert into kimbosuk (name, no, birth)
values ('이보석', 3, '2020-02-02');

select * from kimbosuk;

insert into kimbosuk
values (4, '정보석', current_Date);

insert into kimbosuk
values (5, '민보석');

insert into kimbosuk
values (6, '널보석', null);

-- 여러 데이터를 한번에 저장
insert into kimbosuk
values (7, '김보민', null),
	   (8, '이보민', null),
	   (9, '박보민', null);

-----------------------------------
데이터 복사

다른 테이블에 있는 데이터를 조회 -> 데이터 복사

select * from kimbosuk
select * from kimbosuk2

insert into kimbosuk2 (no, name, birth) -- 5개컬럼 존재	3개컬럼 복사, 나머지 2개는 기본값(default)
select no, name, birth from kimbosuk

insert into kimbosuk2 (no, name, birth)
select no, name, birth from kimbosuk
where no <5;

insert into kimbosuk2 (no, name, birth)
select 10, 'name10', current_date;

-----------------------------------
데이터 수정 update

update 테이블명
    컬럼명 = 값,
    컬럼명 = 값,
    컬럼명 = 값
where 조건;

select * from dept3

seoul branch office -> incheon branch office

update dept3
set area = 'incheon branch office'
where area = 'Seoul Branch Office'
select * from dept3

sales1 team -> sales first team

	update dept3
	set dname = 'sales first team'
	where dname = 'Sales1 Team'
	select * from dept3

-- delete uptate 처리 -> 타겟을 명확하게 지정하고 진행 -> 식별자|기본키|pk 역할 컬럼을 기준으로 처리

-- 테이블 복사
create table professor2
as
select * from professor

select * from professor
> bonus를 받는 교수들의 보너스 금액을 + 100	(100원 인상)

update professor2
--set bonus = 200
set bonus = bonus + 100
--select * from professor2
where bonus is not null;

select * from professor2

교수번호 1001인 사람 bonus 10만원 더 인상
update professor2
set bonus = bonus + 10
--select * from professor2
where profno = 1001;	   

------------------------------
tcl
transaction

begin		트랜젝션 시작
commit		확정
rollback	취소(되돌리기)

1)rollback

select * from kimbosuk2

begin;
insert into kimbosuk2 (no, name, birth) values (11, 'name11', current_date)

rollback;

2) commit

select * from kimbosuk2

begin;
insert into kimbosuk2 (no, name, birth) values (12, 'name12', current_date)

commit;


3) ddl  테이블 생성/수정/삭제
begin;
drop table kimbosuk2;
rollback
select * from kimbosuk2


--------------------------------
데이터 삭제
delete

delete from 테이블명
where 조건;

select * from dept3;

select *
delete 
from dept3
where dcode = '0001';

begin;
select *
delete 
from dept3
where dcode = '1003';
rollback;

--삭제
truncate vs delete
delete : dml	where 조건 적용 후 삭제가능	특정행만 삭제
truncate : ddl	전체 포멧 삭제

	



