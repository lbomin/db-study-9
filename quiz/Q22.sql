emp2 dept2 테이블을 참고하여,

'AL Pacino'와 "같은 지역"에서
근무하는 직원들의 평균 연봉보다
많이 받는 직원들의 사번, 이름, 부서번호, 부서이름, 근무지역, 급여 를 출력하세요.

select * from emp2
select * from dept2

select e.empno "EMPNO", e.name "NAME", e.deptno "DEPTNO", d.dname "DNAME", d.area "AREA", e.pay "PAY"
from emp2 e, dept2 d
where e.deptno = d.dcode
and(
select avg(pay)
from emp2 e, dept2 d
where e.deptno = d.dcode
and d.area = (
    select d.area
    from emp2 e, dept2 d
    where e.deptno = d.dcode
    and e.name = 'AL Pacino'
)) < pay