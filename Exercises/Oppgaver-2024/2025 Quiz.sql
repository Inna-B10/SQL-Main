-- QUIZ 1
create database SportsOutlet

use SportsOutlet

create table Jackets(JacketNo int, SeasonCategory char(50), Quantity int, Price int)
select * from Jackets
select SeasonCategory,  Price from Jackets
alter table Jackets add Brand varchar(255)
alter table Jackets drop column Quantity
exec sp_rename 'dbo.Jackets.JacketNo', 'JacketCode', 'column';
alter table Jackets alter column Price tinyint

-- QUIZ 2
alter table Jackets
alter column Price decimal(10, 2);

alter table Jackets
alter column JacketCode varchar(10);

insert into Jackets values
('123456', 'Summer', 500, 'Cubus'),
('987456', 'Autumn', 1000, 'XXL'),
('000001', 'Winter', 3000, 'Intersports'),
('456789', 'Spring', 2000, 'H&M'),
('123457', 'Summer', 1000, 'Veramoda'),
('000002', 'Winter', 4000, 'Sports');


insert into Jackets values
('000003', 'Winter',null, 'SportNorge'),
('123458', 'Summer',null, 'Bikbok');

begin transaction
delete from Jackets where Price = 1000 and SeasonCategory = 'Autumn';
rollback transaction

select * from Jackets where Price is null

update Jackets
set Brand = 'SportNorge' where Brand = 'Sports'

select Price as NOKprice from Jackets



truncate table Jackets
select * from Jackets