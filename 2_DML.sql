/*
	DML(Data Mnnipulation Language, 데이터 조작어)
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

desc voca;

insert into voca values ('apple', '사과', 1, now());
select * from voca;
insert into voca (eng, kor) values('banana', '바나나');
insert into voca values ('orange','오렌지', null, null);
-- Error Code: 1062. Duplicate entry 'orange' for key 'voca.PRIMARY'
insert into voca values ('orange','오렌지', null, null);
insert into voca (eng, kor) values('melon', '메론');
insert into voca (eng, kor, lev) values('avocado', '아보카도', 2);

