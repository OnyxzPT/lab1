-- ==========================================
-- ЛАБОРАТОРНАЯ РАБОТА №1
-- ВАРИАНТ 4
-- ==========================================

-- Главная таблица: Читатели
CREATE TABLE Readers (
    reader_id SERIAL PRIMARY KEY,
    surname VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    patronymic VARCHAR(50),
    birth_date DATE NOT NULL,
    passport_data VARCHAR(20) NOT NULL UNIQUE,
    address TEXT NOT NULL,
    phone VARCHAR(20) NOT NULL
);

-- Зависимая таблица: Штрафы
CREATE TABLE Fines (
    fine_id SERIAL PRIMARY KEY,
    reader_id INTEGER NOT NULL,
    return_date DATE NOT NULL,
    item_condition VARCHAR(100) NOT NULL,
    book_lost BOOLEAN NOT NULL DEFAULT FALSE,
    fine_amount NUMERIC(10,2) NOT NULL
        CHECK (fine_amount >= 0),

    CONSTRAINT fk_reader
        FOREIGN KEY (reader_id)
        REFERENCES Readers(reader_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);