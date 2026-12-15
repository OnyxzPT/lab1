BEGIN;

-- Меняем ID читателя №1 на временный ID
UPDATE Readers
SET reader_id = 101
WHERE reader_id = 1;

-- Проверяем, что ID автоматически изменился
-- и в таблице штрафов
SELECT * FROM Fines
WHERE reader_id = 101;

ROLLBACK;