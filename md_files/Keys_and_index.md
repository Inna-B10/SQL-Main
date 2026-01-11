### Получения списка всех внешних ключей в таблице

```sql
SELECT
fk.name AS ForeignKeyName,
tp.name AS TableName,
cp.name AS ColumnName
FROM
sys.foreign_keys AS fk
INNER JOIN
sys.foreign_key_columns AS fkc ON fk.object_id = fkc.constraint_object_id
INNER JOIN
sys.tables AS tp ON fkc.parent_object_id = tp.object_id
INNER JOIN
sys.columns AS cp ON fkc.parent_object_id = cp.object_id AND fkc.parent_column_id = cp.column_id
WHERE
tp.name = 'Users';
```

### Вставка ключа

```sql
-- FOREIGN
ALTER TABLE table_name
ADD CONSTRAINT FK_sc_prod_id FOREIGN KEY (sc_prod_id) REFERENCES Products(prod_id);

-- PRIMARY
ALTER TABLE table_name
ADD CONSTRAINT PK_fav_id PRIMARY KEY (fav_id);
```

### Create index

```sql
CREATE INDEX idx_prod_name ON Products(prod_name);
```

### Create unique key

```sql
ALTER TABLE Categories
ADD CONSTRAINT UQ_cat_name UNIQUE (cat_name);
```

### Удаление ключа

```sql
ALTER TABLE Products
DROP CONSTRAINT FK_prod_cat_id;
```

### Ограничение на диапазон значений prod_price и prod_price_discount

```sql
ALTER TABLE Products
ADD CONSTRAINT CK_prod_price CHECK (prod_price >= 0);

ALTER TABLE Products
ADD CONSTRAINT CK_prod_price_discounted CHECK (prod_price_discounted >= 0);
```
