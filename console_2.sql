SELECT @@SPID AS 'Session_2_ID';
BEGIN TRANSACTION;

-- Эта команда попытается обновить ту же строку и "зависнет", ожидая снятия блокировки
UPDATE T SET value = value + 20 WHERE k = 1;

COMMIT TRANSACTION;