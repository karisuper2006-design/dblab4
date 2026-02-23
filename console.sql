-- Удаляем таблицу, если она уже существует (для чистоты эксперимента)
DROP TABLE IF EXISTS T;

-- Создаем таблицу и наполняем данными
CREATE TABLE T (k INT PRIMARY KEY, value INT NOT NULL);
INSERT INTO T (k, value) VALUES (0, 0), (1, 1), (10, 10);

-- Проверяем, что данные на месте
SELECT * FROM T;