사전준비.
CREATE TABLE temp_professor
AS
SELECT * FROM professor;

begin		트랜젝션 시작
commit		확정
rollback	취소(되돌리기)

1.
temp_professor 테이블에서 직급이 조교수(assistant professor) 인 교수들의 BONUS 를 200 만원으로 인상하세요.
select * from temp_professor

begin;
update temp_professor
set bonus = 200
--select * from temp_professor
where position = 'assistant professor'
commit;
rollback;

2.
temp_professor 테이블에서 'Sharon Stone' 교수의 직급과 동일한 직급을 가진 교수들 중 
현재 급여가 250 만원이 안 되는 교수들의 급여를 15% 인상하세요.
select * from temp_professor

begin;
update temp_professor
set pay = pay * 1.15
--select * from temp_professor
where (select position from temp_professor where name = 'Sharon Stone') = position
and pay < 250
commit;
rollback;



