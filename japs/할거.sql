병원 DB 요구사항 (교재 10장 요약) 
-> 아래 내용을 보고 실제 테이블 설계 (데이터 모델링)과정을 연습할 것.
-> 요구사항을 충족시키기 위해서 어떤 테이블을 만들것인가?
-> 기본키(PK)를 무엇으로 잡을것인가?
-> 테이블들 간의 관계, JOIN 은 한다면 어떻게 할것인가?


- 의사는 의사번호, 이름, 진료과목을 가지며 의사번호로 구분한다
create table doc
(
    doc_num numeric primary key, 
	doc_name varchar, 
	med_type varchar,
	dept_num varchar,
	assigned_date date
)
- 의사는 하나의 진료과에 소속되며 배정날짜를 기록한다.
  진료과는 과번호, 과이름을 가진다
create table med
(
	dept_num primary key, 
	dept_name varchar
)
    

- 선배 의사 한 명이 여러 후배 의사를 지도하며 지도 시간을 기록한다
create table sen
(
	senior_doc_num, 
	junior_doc_num, 
	mentoring_hours
)

- 의사는 전문의와 전공의로 구분한다.
  전문의는 근무기간, 전공의는 수련기간을 가진다
    doc_num, work_period
    doc_num, training_period

- 의사는 여러 환자를 진료하고 환자는 여러 의사에게 진료받을 수 있다.
  진료날짜, 진료내용을 기록한다
    doc_num, patient_jumin, treatment_date, treatment_content

- 환자는 주민등록번호, 이름, 나이, 연락처를 가진다
    patient_jumin, patient_name, patient_age, patient_tel

- 간병인 한 명은 환자 한 명을 간병하며 간병일수를 기록한다.
  간병인은 전화번호, 이름, 경력연수를 가진다
    caregiver_tel, caregiver_name, caregiver_exp_years
    patient_jumin, caregiving_days

- 환자는 병실에 입원/퇴원하며 입원날짜, 퇴원날짜를 기록한다.
  병실은 병실번호, 건물명, 층, 수용인원을 가진다
    patient_jumin, admission_date, discharge_date
    room_num, building_name, floor, room_capacity
	
- 병실은 여러 침대를 보유한다.
  침대는 병실 안에서 침대일련번호로 구분하며
  침대종류, 청결상태를 가진다
    room_num, bed_num, bed_type, bed_cleanliness

create table 