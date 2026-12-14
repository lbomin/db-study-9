※ 과정에 따라 수행한 전체 쿼리 모아서 제출
1. 테이블 생성 쿼리
2. 데이터 저장 쿼리
3. 데이터 수정 쿼리
4. 데이터 삭제 쿼리
5. 데이터 조회 쿼리

* 다음 조건에 맞는 테이블을 생성하시오.
* 테이블명 : T_MENU_12

* 내부 컬럼 (컬럼명은 적절하게 지을 것!)
메뉴 아이디 : 숫자형, 기본키
메뉴 이름 : 128바이트 문자형, Null 이면 안됨!
가격 : 10자리 숫자형
종류 : 64바이트 문자형, Null 가능
메뉴개발일자 : 날짜타입

create table T_MENU_12
(
	m_id integer PRIMARY KEY,
	m_name varchar(128) not null,
	price numeric(10),
	menu varchar(64),
	m_date date
)

select * from T_MENU_12

* 아래 데이터를 테이블에 저장하시오.

1 싸이버거 6000 완전식품 저장시점
2 콩나물비빔밥 7000 탄수화물 저장시점
3 닭가슴살 3000 단백질 저장시점
4 베트남쌀국수 8000 탄수화물 저장시점
5 라면 2000 밀가루 저장시점

insert into T_MENU_12
values (1, '싸이버거', 6000, '완전식품', current_date),
(2, '콩나물비빔밥', 7000, '탄수화물', current_date),
(3, '닭가슴살', 3000, '단백질', current_date),
(4, '베트남쌀국수', 8000, '탄수화물', current_date),
(5, '라면', 2000, '밀가루', current_date);

* 생성한 해당 데이터를 조회하시오.

* 베트남쌀국수의 가격을 8500원으로 변경하시오.

update T_MENU_12
set price = 8500
--select price from T_MENU_12
where m_id = 4

* 메뉴에서 라면을 삭제하시오.

delete from T_MENU_12
--select * from T_MENU_12
where m_id = 5
