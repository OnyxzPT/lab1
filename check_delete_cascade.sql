BEGIN;

-- Удаляем читателя №2
DELETE FROM Readers
WHERE reader_id = 2;

-- Проверяем, что его штраф тоже удалился
SELECT * FROM Fines
WHERE reader_id = 2;

ROLLBACK;