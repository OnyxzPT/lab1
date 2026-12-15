SELECT
    r.reader_id,
    r.surname,
    r.first_name,
    f.return_date,
    f.item_condition,
    f.book_lost,
    f.fine_amount
FROM Readers r
JOIN Fines f
    ON r.reader_id = f.reader_id
ORDER BY r.reader_id;