SELECT @@SPID AS 'Session_1_ID';
BEGIN TRANSACTION;

-- Обновляем строку, накладывая на нее эксклюзивную блокировку (X)
UPDATE T SET value = value + 10 WHERE k = 1;

-- Имитируем долгую работу приложения, задерживая транзакцию на 15 секунд
WAITFOR DELAY '00:00:15';

COMMIT TRANSACTION;