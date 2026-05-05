drop database if exists ss10b5;
create database ss10b5;
use ss10b5;

create table Records_North (
Record_ID int primary key,
Patient_Name varchar(100), 
Diagnosis text,
Record_Date date
);

create table Records_South (
Record_ID int primary key,
Patient_Name varchar(100), Diagnosis text,
Record_Date date
);

insert into Records_North 
values
(1, 'Nguyen Van A', 'Flu', '2026-04-28');
insert into Records_South
values
(1, 'Le Thi B', 'Cold', '2026-04-28');

create or replace view National_Record_View  as
select *,'North'as Branch_name
from Records_North
union all
select *,'South'as Branch_name
from Records_South;

select * from National_Record_View;

	-- Không bị mất dữ liệu vì khi sử dụng union all hệ thống sẽ không tiến hành kiểm tra trùng lặp. Hiện đã có cột branch name để kiểm tra nguồn dữ  liệu