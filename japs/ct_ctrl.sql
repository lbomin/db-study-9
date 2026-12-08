-- 디폴트

SELECT * FROM get_characters();

-- 검색기
select *
from characters
where gender not like '남성' and gender not like '여성'

-- 추가
UPDATE characters
SET height = 164
WHERE name = '김보석'
RETURNING name, height;



----- 고급 설정 -----
-- 컬럼명 변경
ALTER TABLE characters
RENAME COLUMN "1" TO "temp";

-- 컬럼 삭제
ALTER TABLE characters
DROP COLUMN birthdate;

-- 변수 생성
CREATE OR REPLACE FUNCTION get_characters()
RETURNS SETOF characters
LANGUAGE SQL
AS $$
    SELECT id,
	name 이름,
	age 나이,
	gender 성별,
	height 키,
	weight 몸무게,
	iq 지능수치,
	temp 임시,
	sensitivity 민감도,
	personality 성격,
	occupation 직업,
	description 설정
	FROM characters 
	ORDER BY id;
$$;

-- 변수 수정

DROP FUNCTION IF EXISTS get_characters();

CREATE FUNCTION get_characters()
RETURNS TABLE (
    id INTEGER,
    이름 TEXT,
    나이 INTEGER,
    성별 TEXT,
    키 NUMERIC,
    몸무게 NUMERIC,
    지능수치 INTEGER,
    임시 TEXT,
    민감도 INTEGER,
    성격 TEXT,
    직업 TEXT,
    설정 TEXT
)
LANGUAGE SQL
AS $$
    SELECT
        c.id,
        c.name::text,
        c.age,
        c.gender::text,
        c.height,
        c.weight,
        c.iq,
        c.temp::text,
        c.sensitivity,
        c.personality::text,
        c.occupation::text,
        c.description::text
    FROM characters c
    ORDER BY c.id;
$$;

