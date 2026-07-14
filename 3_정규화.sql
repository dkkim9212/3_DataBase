drop table orders;
drop table member;
drop table voca;
/*
	DML(Data Manipulation Language, 데이터 조작어)
    select: 데이터를 조회(검색)
    insert: 데이터를 테이블에 삽입
    update: 데이터를 수정
    delete: 데이터를 삭제
*/
create table voca (
	eng varchar(50) primary key,
    kor varchar(50) not null,
    lev int default 1,
    regdate datetime default now()
);
/*
	DML(Data Manipulation Language, 데이터 조작어)
    select: 데이터를 조회(검색)
    insert: 데이터를 테이블에 삽입
    update: 데이터를 수정
    delete: 데이터를 삭제
*/
create table voca (
	eng varchar(50) primary key,
    kor varchar(50) not null,
    lev int default 1,
    regdate datetime default now()
);

use ai;
desc voca;

insert into voca values ('apple', '사과', 1, now());
select * from voca;
insert into voca (eng, kor) values ('banana', '바나나');
insert into voca values ('orange', '오렌지', null, null);
-- Error Code: 1062. Duplicate entry 'orange' for key 'voca.PRIMARY'
insert into voca values ('orange', '오렌지', null, null);
insert into voca (eng, kor) values ('melon', '메론');
insert into voca (eng, kor, lev) values ('avocado', '아보카도', 2);

delete from voca;
delete from voca where eng = 'banana';

update voca set lev=1;
update voca set lev=2 where eng='avocado';

desc member;

select * from member;
create table member (
	idx int auto_increment primary key,
    userid varchar(20) unique not null,
    userpw varchar(20) not null,
    name varchar(20) not null,
    hp varchar(20) not null,
    email varchar(50) not null,
    ssn1 char(6) not null,
    ssn2 char(7) not null,
    zipcode varchar(5),
    address1 varchar(100),
    address2 varchar(100),
    address3 varchar(100),
    regdate datetime default now(),
    point int default 1000
);

alter table member add gender varchar(10) not null;
desc member;
-- 회원 가입
insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('apple', '1111', '김사과', '010-1111-1111', 'apple@apple.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자');
-- 회원 가입
select * from member;
insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('apple', '1111', '김사과', '010-1111-1111', 'apple@apple.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자');
insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('banana', '2222', '반하나', '010-2222-2222', 'banana@banana.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자');
insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('orange', '3333', '오렌지', '010-3333-3333', 'orange@orange.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '남자');
insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('melon', '4444', '이메론', '010-4444-4444', 'melon@melon.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '남자');
insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender) values ('cherry', '5555', '채리', '010-5555-5555', 'cherry@cherry.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자');

/*
	산술 연산자: +, -, *, /, mod, div
    비교 연산자: =, <, >, <=, >=, <>
    대입 연산자: =
    논리 연산자: and, or, not, xor
    is: 양쪽의 피연산자가 모두 같으면 true, 아니면 false
    between A and B: A 보다는 크거나 같고, B 보다는 작거나 같으면 true, 아니면 false
    in: 매개변수로 전달된 리스트에 값이 존재하면 true 아니면 false
    like: 패턴으로 문자열을 검색하여 값이 존재하면 true, 아니면 false

*/

insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender, regdate) values ('berry', '6666', '배애리', '010-6666-6666', 'berry@berry.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자', null);

/*
	산술 연산자: +, -, *, /, mod, div
    비교 연산자: =, <, >, <=, >=, <>
    대입 연산자: =
    논리 연산자: and, or, not, xor
    is: 양쪽의 피연산자가 모두 같으면 true, 아니면 false
    between A and B: A 보다는 크거나 같고, B 보다는 작거나 같으면 true, 아니면 false
    in: 매개변수로 전달된 리스트에 값이 존재하면 true 아니면 false
    like: 패턴으로 문자열을 검색하여 값이 존재하면 true, 아니면 false
*/
-- 포인트가 150이상인 멤버의 아이디, 이름, 포인트를 검색
select userid, name, point from member where point >= 150;
-- 포인트가 150이상이고, 200이하인 멤버의 아이디, 이름, 포인트, 성별을 검색
select userid, name, point, gender from member where point >= 150 and point <= 200;
select userid, name, point, gender from member where point between 150 and 200;
-- 로그인
select userid from member where userid='apple' and userpw='1111'; -- 성공
select userid from member where userid='apple' and userpw='2222'; -- 실패
-- 이름이 김사과, 반하나, 오렌지인 사람의 모든 정보를 검색
select * from member where name='김사과' or name='반하나' or name='오렌지';
select * from member where name in ('김사과', '반하나', '오렌지');

insert into member (userid, userpw, name, hp, email, ssn1, ssn2, zipcode, address1, address2, address3, gender, regdate) values ('berry', '6666', '배애리', '010-6666-6666', 'berry@berry.com', '001011', '4011111', '12345', '서울 서초구', '양재동', '111-11', '여자', null);
-- regdate가 null인 멤버를 검색
-- select * from member where regdate = null;
select * from member where regdate is null;
select * from member where regdate is not null;

-- 아이디가 a로 시작하는 멤버의 정보를 검색
select * from member where userid like 'a%';
-- 아이디가 a로 끝나는 멤버의 정보를 검색
select * from member where userid like '%a';
-- 아이디가 'a'를 포함하는 멤버의 정보를 검색
select * from member where userid like '%a%';

-- 이메일이 '.com'으로 끝나는 멤버의 정보를 검색
select * from member where email like '%.com';
-- 이름이 3자인 멤버를 검색
select * from member where name like '___';
-- 이름이 첫 글자가 '김'씨이며 3자인 멤버를 검색
select * from member where name like '김__';

select * from member order by idx; -- 오름차순 asc 생략
select * from member order by idx desc; -- 내림차순
-- 멤버를 포인트 순으로 정렬
select * from member order by point desc;
-- 멤버를 포인트 순으로 정렬. 단 포인트가 같으면 가입 최신순으로 정렬
select * from member order by point desc, regdate desc;

-- limit: 일부 로우(레코드)를 검색
-- limit 검색할 로우의 개수, limit 시작로우(인덱스) 가져올 로우의 개수
select * from member limit 2;
select * from member limit 2, 3;
-- 멤버에서 포인트순으로 내림차순 정렬하고 포인트가 같다면 가입순으로 내림차순 한 뒤 top 3를 검색
select * from member order by point desc, regdate desc limit 3;

/*
	멤버 중 포인트가 50 이상인 멤버중에서 성별로 그룹을 나눈 뒤,
    각 그룹의 포인트 평균을 구하고 평균의 포인트가 100이상인 성별만 출력
    (단, 성별이 남자, 여자 모두 출력된다면 포인트가 높은 성별을 우선으로 출력)
*/
select gender, avg(point) as 평균 from member where point >= 50 group by gender having 평균 >= 100 order by 평균 desc;