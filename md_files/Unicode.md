### доступные кодировки utf-8

```sql
SELECT name, description
FROM sys.fn_helpcollations()
WHERE name LIKE '%UTF8%';
```

### проверка кодировки таблицы

```sql
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLLATION_NAME
FROM
    INFORMATION_SCHEMA.COLUMNS
WHERE
    TABLE_NAME = 'Categories';
```

### создание БД с заданной кодировкой

```sql
CREATE DATABASE MyUTF8Database
COLLATE Latin1_General_100_CI_AS_SC_UTF8;
```

или

```sql
CREATE DATABASE MyUTF8Database
COLLATE Norwegian_100_CI_AI_SC_UTF8;
```

### изменение существующей кодировки БД на utf8

```sql
ALTER DATABASE ShopDb
COLLATE Latin1_General_100_CI_AS_SC_UTF8;
```

### изменение существующей кодировки отдельного столбца на utf8

```sql
ALTER TABLE Categories
ALTER COLUMN cat_name VARCHAR(255) COLLATE Latin1_General_100_CI_AS_SC_UTF8;
```
