### Сброс значения идентификатора (user_id) на 0

NB: таблица должна быть пустой!

```sql
DBCC CHECKIDENT ('Users', RESEED, 0);
```

### Create DB

```sql
create database SportsOutlet
```

### Connect to DB

```sql
use SportsOutlet
```

### Create new user for DB

```sql
create login bergen1 with password = '12345';

use NewData;
create user deltaker2 for login bergen1;
```

### Create table

```sql
create table Jackets(JacketNo int, SeasonCategory char(50), Quantity int, Price int)
```

### Rename DB

```sql
exec sp_renamedb 'ModulD', 'ModulS'

-- or
ALTER Database ModulD
Modify Name = ModulS
```

### Удаление колонки

```sql
ALTER TABLE Products DROP COLUMN prod_size;
```

### Добавление колонки

```sql
ALTER TABLE Jackets ADD Brand varchar(255);
```

### Rename column (JacketNo to JacketCode, table Jackets)

```sql
exec sp_rename 'dbo.Jackets.JacketNo', 'JacketCode', 'column';
```

### Изменение формата для колонки Price

```sql
ALTER TABLE Jackets ALTER COLUMN Price decimal(10, 2);
```

### Вставка данных

```sql
insert into Jackets values
('000003', 'Winter',null, 'SportNorge'),
('123458', 'Summer',null, 'Bikbok');
```

### Безопасное Удаление

```sql
begin transaction
delete from Jackets where Price = 1000 and SeasonCategory = 'Autumn';
rollback transaction
```

### Select

```sql
select * from Jackets where Price is null
```

### Update

```sql
update Jackets
set Brand = 'SportNorge' where Brand = 'Sports'
```

### Delete the data inside a table, but not the table itself.

```sql
truncate table Jackets;
```

### Delete table (drop an existing table in DB)

```sql
DROP TABLE table_name;
```
