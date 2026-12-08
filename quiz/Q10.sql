1.
professor 테이블에서 교수의 이름과 부서번호를 출력하고
101 번 부서 중에서 이름이 "Audie Murphy" 교수에게 "BEST!" 라고 출력하고
101번 부서 중에서 이름이 "Audie Murphy" 교수가 아닌 나머지에는 NULL 값을 출력하세요.
만약 101 번 외 다른 학과에 "Audie Murphy" 교수가 있어도 "BEST!" 가 출력되면 안됩니다.
select name, deptno,
	case
		when deptno = 101 then (
				case
					when name = 'Audie Murphy' then 'BEST!'
					else 'NULL'
				end
			)
		else NULL
	end decord
from professor;


2.
professor 테이블에서 교수의 이름과 부서번호를 출력하고 101 번 부서 중에서 이름이 "Audie Murphy" 교수에게
비고란에 “BEST!”라고 출력하고 101번 학과의 "Audie Murphy" 교수 외에는 비고란에
“GOOD!”을 출력하고 101번 교수가 아닐 경우는 비고란이 공란이 되도록 출력하세요.
select name, deptno,
	case
		when deptno = 101 then (
				case
					when name = 'Audie Murphy' then 'BEST!'
					else 'GOOD!'
				end
			)
		else NULL
	end decord
from professor;

3.
professor 테이블에서 교수의 이름과 부서번호를 출력하고 101 번 부서 중에서
이름이 "Audie Murphy" 교수에게 비고란에 “BEST!” 이라고 출력하고
101번 학과의 "Audie Murphy" 교수 외에는 비고란에 “GOOD!”을 출력하고
101번 교수가 아닐 경우는 비고란에 "N/A" 을 출력하세요.
select name, deptno,
	case
		when deptno = 101 then (
				case
					when name = 'Audie Murphy' then 'BEST!'
					else 'GOOD!'
				end
			)
		else 'N/A'
	end decord
from professor;


4.
Student 테이블을 사용하여 제 1 전공 (deptno1) 이 101 번인 학과 학생들의 이름과 주민번호, 성별을 출력하되 
성별은 주민번호(jumin) 컬럼을 이용하여 7번째 숫자가 1일 경우 '남자' , 2일 경우 '여자' 로 출력하세요.
select *
from Student;

select name, jumin,
case
	when substr(jumin,7,1)::int = 1 then '남성'
	when substr(jumin,7,1)::int = 2 then '여성'
	else '김보석'
end 성별
from Student
where deptno1 = 101;

5.
Student 테이블에서 1 전공이 (deptno1) 101번인 학생의 이름과 연락처와 지역을 출력하세요. 
단,지역번호가 02 는 "SEOUL" , 031 은 "GYEONGGI" , 051 은 "BUSAN" , 052 는 "ULSAN" , 055 는 "GYEONGNAM"입니다.
select name, tel,
case substr(tel, 1, strpos(tel, ')')-1)
	when '02' then 'SEOUL'
	when '031' then 'GYEONGGI'
	when '051' then 'BUSAN'
	when '052' then 'ULSAN'
	when '055' then 'GYEONGNAM'
	else '김보석'
end 지역명
from Student
where deptno1 = 101;





