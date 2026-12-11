1.
student, department 테이블 활용
학과 이름, 학과별 최대키, 학과별 최대키를 가진 학생들의 이름과 키를 출력 하세요.
select * from student
select * from department

select d.dname "DNAME", a.max_h "MAX_HEIGHT", s.name "NAME", s.height "HEIGHT"
from student s, department d, 
(select deptno1, max(height) max_h from student group by deptno1) a
where s.deptno1 = d.deptno
and s.deptno1 = a.deptno1
and s.height = a.max_h

2.
student 테이블에서 학생의 키가 동일 학년의 평균 키 보다 큰 학생들의 학년과 이름과 키,
해당 학년의 평균 키를 출력 하세요.
(학년 컬럼으로 오름차순 정렬해서 출력하세요)

select s.grade "GRADE", s.name "NAME", s.height "HEIGHT", round(a.avg_h,1) "AVG_HEIGHT"
from student s,
(
select grade, avg(height) avg_h from student group by grade
) a
where s.grade = a.grade
and s.height > a.avg_h
order by s.grade