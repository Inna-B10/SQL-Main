### Проверка прав на создание триггеров

```sql
SELECT USER_NAME(), HAS_PERMS_BY_NAME(DB_NAME(), 'DATABASE', 'ALTER');
```

### Проверка прав на выполнение триггеров

```sql
SELECT USER_NAME(), HAS_PERMS_BY_NAME(DB_NAME(), 'DATABASE', 'EXECUTE');
```

### Удаление старого триггера, если он существует

```sql
IF OBJECT_ID('trgGenerateActivationKey', 'TR') IS NOT NULL
    DROP TRIGGER trgGenerateActivationKey;
GO
```

### Создание нового триггера с использованием RAISERROR

```sql
CREATE TRIGGER trgGenerateActivationKey
ON Users
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- Проверка, была ли произведена вставка. Если да, идет ее обработка
    IF EXISTS (SELECT 1 FROM inserted)
    BEGIN
		PRINT 'Trigger trgGenerateActivationKey fired.';
    -- Генерация случайного 32-символьного ключа
    DECLARE @GeneratedKey VARCHAR(32);
    SELECT @GeneratedKey = SUBSTRING(REPLACE(CONVERT(VARCHAR(36), NEWID()), '-', ''), 1, 32);

    -- Логирование для отладки
    RAISERROR ('Triggered: Generated Key: %s', 0, 1, @GeneratedKey) WITH NOWAIT;

    -- Обновление добавленных строк
        UPDATE u
        SET u.user_activationkey = @GeneratedKey
        FROM Users u
        INNER JOIN inserted i ON u.user_id = i.user_id;
    END;
END;
GO
```

### чтобы проверить, есть ли триггер на таблице Users:

```sql
SELECT name
FROM sys.triggers
WHERE parent_class_desc = 'OBJECT_OR_COLUMN' AND parent_id = OBJECT_ID('Users');
```
