1. professor 테이블과 department 테이블을 조회하여 각 학과별로 입사일이 가장 오래된 교수의
교수번호와 이름, 학과명을 출력하세요
(입사일 순으로 오름차순 정렬)
select * from professor
select * from department

select p.profno "PROFNO", p.name "NAME", d.dname "DNAME"
from professor p, department d, (select deptno, min(hiredate) min_hd
from professor 
group by deptno) a
where p.deptno = d.deptno
and p.deptno = a.deptno
and p.hiredate = a.min_hd
order by p.hiredate, p.name desc

2. emp2 테이블 조회하여 직급별로 해당 직급에서 최대 연봉을 받는 직원의 이름과 직급, 연봉을 출력하세요
(연봉순으로 오름차순 정렬)
select * from emp2

select e.name "NAME", e.position "POSITION", e.pay "PAY"
from emp2 e, (
select position, max(pay) max_pay
from emp2 
group by position
) a
where e.position = a.position
and e.pay = a.max_pay
order by e.pay