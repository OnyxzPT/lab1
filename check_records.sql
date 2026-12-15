SELECT 'Readers' AS table_name, COUNT(*) AS records
FROM Readers

UNION ALL

SELECT 'Fines', COUNT(*)
FROM Fines;