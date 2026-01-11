use ModulD

alter table Bergen
alter column Dno int not null

insert into Bergen values
('555', 'Noa', '', '2023-05-12')

alter table Bergen
add Constraint UC_DModul Unique (DModul)

update Bergen
set DNo = 456 where DName = 'Sra'

insert into Bergen values
(749, 'David', '', '2023-05-10')
select * from Bergen

alter table Bergen
drop Constraint UC_DModul 

alter table Bergen
add Constraint UC_Dnum Unique (DNo)


--use ModulD
--Select * from Deltaker
--alter table deltaker add Email varchar(100)
--alter table deltaker drop column email
--exec sp_rename 'begen', 'Bergen'
--Select * from Bergen
--exec sp_rename 'dbo.Bergen.DName', 'DFullName', 'Column'
--exec sp_rename 'Bergen.DFullName', 'DName', 'Column'

--ALTER table Bergen ALTER column DModul char(10)

--exec sp_renamedb 'ModulD', 'ModulS'

--ALTER Database ModulS
--Modify Name = ModulD

--insert into Bergen
--Values
--(222, 'Kaido', 'S', '2023-01-02'),
--(333,'Tord','', '2023-01-02'),
--(444, 'Camila', 'S', '2023-01-02')

--Select * from Bergen where DModul != '' or DModul != null

--truncate table Bergen

--create database SportsOutlet

--use SportsOutlet
--create table Jackets(JacketNo int, SeasonCategory char(50), Quantity int, Price int)
--select * from Jackets
--select SeasonCategory,  Price from Jackets
--alter table Jackets add Brand varchar(255)
--alter table Jackets drop column Quantity
--exec sp_rename 'dbo.Jackets.JacketNo', 'JacketCode', 'column';
--alter table Jackets alter column Price tinyint