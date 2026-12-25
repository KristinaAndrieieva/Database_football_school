USE szkolka;

SELECT * FROM Rola;
SELECT * FROM Uzytkownik;
SELECT * FROM Rodzic;
SELECT * FROM Trener;
SELECT * FROM Grupa;
SELECT * FROM Zawodnik;
SELECT * FROM Trening;
SELECT * FROM Obecnosc;
SELECT * FROM Skladka;

-- Create
INSERT INTO Zawodnik (id_rodzica, id_grupy, imie, nazwisko, data_urodzenia, pozycja)
VALUES (2, 4, 'Bartek', 'Nowak', '2013-03-15', 'bramkarz');
SET @nowy_zawodnik = LAST_INSERT_ID();

SELECT * FROM Zawodnik WHERE id_zawodnika = @nowy_zawodnik;


-- Read
SELECT z.imie, z.nazwisko, g.nazwa AS grupa,r.imie, r.nazwisko AS rodzic
FROM Zawodnik z
JOIN Grupa g ON g.id_grupy = z.id_grupy
JOIN Rodzic r ON r.id_rodzica = z.id_rodzica
ORDER BY g.nazwa, z.nazwisko;


-- Update 
UPDATE Zawodnik SET pozycja= 'obrońca' WHERE id_zawodnika = 2;
SELECT * FROM Zawodnik WHERE id_zawodnika = 2;

SELECT * FROM Skladka WHERE id_zawodnika = 1 AND okres_miesiac = '2026-12-01';   

UPDATE Skladka SET status_skladki = 'OPLACONA', data_wplaty = '2026-12-05'
WHERE id_zawodnika = 1 AND okres_miesiac = '2026-12-01';

SELECT * FROM Skladka
WHERE id_zawodnika = 1 AND okres_miesiac = '2026-12-01'; 


-- Delete
DELETE FROM Zawodnik WHERE id_zawodnika = @nowy_zawodnik;
SELECT COUNT(*) AS liczba_zawodników FROM Zawodnik;


UPDATE Uzytkownik SET aktywny = 0 WHERE email = 'rodzic10@example.com';
SELECT id_uzytkownika, email, aktywny FROM Uzytkownik WHERE email = 'rodzic10@example.com';
SELECT COUNT(*) AS skladki_dezaktywowanego
FROM Skladka s JOIN Zawodnik z ON z.id_zawodnika = s.id_zawodnika
WHERE z.id_rodzica = 10;
UPDATE Uzytkownik SET aktywny = 1 WHERE email = 'rodzic10@example.com';



SELECT * FROM v_obsadzenie_grup;

UPDATE Grupa SET id_trenera = 3, limit_miejsc = 12 WHERE id_grupy = 1;

SELECT g.nazwa, g.limit_miejsc, t.nazwisko AS trener 
FROM Grupa g 
JOIN Trener t ON t.id_trenera = g.id_trenera 
WHERE g.id_grupy = 1;

UPDATE Grupa SET id_trenera = 1, limit_miejsc = 4 WHERE id_grupy = 1; 


INSERT INTO Trening (id_grupy, data_treningu, godzina_start, godzina_koniec, boisko)
VALUES (3, '2026-12-10', '17:30', '19:00', 'Boisko A');
SET @nowy_trening = LAST_INSERT_ID();
SELECT * FROM Trening WHERE id_treningu = @nowy_trening;




SELECT z.id_zawodnika, z.imie, z.nazwisko
FROM Trening t 
JOIN Zawodnik z ON z.id_grupy = t.id_grupy
WHERE t.id_treningu = @nowy_trening;


INSERT INTO Obecnosc (id_treningu, id_zawodnika, status_obecnosci)
SELECT @nowy_trening, z.id_zawodnika, 'OBECNY'
FROM Trening t JOIN Zawodnik z ON z.id_grupy = t.id_grupy
WHERE t.id_treningu = @nowy_trening
ON DUPLICATE KEY UPDATE status_obecnosci = VALUES(status_obecnosci);

UPDATE Obecnosc SET status_obecnosci = 'NIEOBECNY'
WHERE id_treningu = @nowy_trening AND id_zawodnika = 9;

SELECT * FROM Obecnosc WHERE id_treningu = @nowy_trening;



INSERT INTO Obecnosc (id_treningu, id_zawodnika, status_obecnosci, uwagi_rodzica, data_zgloszenia)
VALUES (4, 4, 'USPRAWIEDLIWIONY', 'Wyjazd rodzinny', '2026-12-06 19:00:00');


INSERT IGNORE INTO Obecnosc (id_treningu, id_zawodnika, status_obecnosci, uwagi_rodzica, data_zgloszenia)
VALUES (4, 4, 'USPRAWIEDLIWIONY', 'Drugie zgłoszenie', '2026-12-06 19:05:00');
SELECT ROW_COUNT() AS zapisanych_wierszy;   -- 0



SELECT * FROM v_zgloszenia_nieobecnosci WHERE id_treningu = 4;


SELECT v.*
FROM v_zgloszenia_nieobecnosci v
JOIN Grupa g ON g.id_grupy = v.id_grupy
WHERE g.id_trenera = 1 AND v.data_treningu >= CURDATE();



SELECT f.*
FROM v_frekwencja f
JOIN Zawodnik z ON z.id_zawodnika = f.id_zawodnika
WHERE z.id_rodzica = 1;


SELECT t.data_treningu, t.godzina_start, o.status_obecnosci
FROM Obecnosc o JOIN Trening t ON t.id_treningu = o.id_treningu
WHERE o.id_zawodnika = 1
  AND t.data_treningu BETWEEN '2026-11-01' AND '2026-12-31'
ORDER BY t.data_treningu;



SELECT s.okres_miesiac, s.kwota, s.termin_platnosci, s.status_skladki
FROM Skladka s JOIN Zawodnik z ON z.id_zawodnika = s.id_zawodnika
WHERE z.id_rodzica = 1
ORDER BY z.nazwisko, z.imie, s.okres_miesiac;


SELECT SUM(s.kwota) AS do_zaplaty
FROM Skladka s JOIN Zawodnik z ON z.id_zawodnika = s.id_zawodnika
WHERE z.id_rodzica = 4 AND s.status_skladki IN ('OCZEKUJACA', 'ZALEGLA');   

SELECT * FROM v_zaleglosci;



START TRANSACTION;
INSERT IGNORE INTO Skladka (id_zawodnika, okres_miesiac, kwota, termin_platnosci, status_skladki)
SELECT z.id_zawodnika, '2027-01-01', g.miesieczna_skladka, '2027-01-10', 'OCZEKUJACA'
FROM Zawodnik z JOIN Grupa g ON g.id_grupy = z.id_grupy
WHERE z.id_grupy = 4;
SELECT ROW_COUNT() AS wystawione;
COMMIT;


START TRANSACTION;
INSERT IGNORE INTO Skladka (id_zawodnika, okres_miesiac, kwota, termin_platnosci, status_skladki)
SELECT z.id_zawodnika, '2027-01-01', g.miesieczna_skladka, '2027-01-10', 'OCZEKUJACA'
FROM Zawodnik z JOIN Grupa g ON g.id_grupy = z.id_grupy
WHERE z.id_grupy = 4;
SELECT ROW_COUNT() AS wystawione;   -- 0
COMMIT;


START TRANSACTION;
INSERT INTO Skladka (id_zawodnika, okres_miesiac, kwota, termin_platnosci, status_skladki)
SELECT z.id_zawodnika, '2027-02-01', g.miesieczna_skladka, '2027-02-10', 'OCZEKUJACA'
FROM Zawodnik z JOIN Grupa g ON g.id_grupy = z.id_grupy
WHERE z.id_grupy = 4;
ROLLBACK;
SELECT COUNT(*) AS skladki_luty FROM Skladka WHERE okres_miesiac = '2027-02-01';   -- 0

SELECT * FROM Skladka WHERE okres_miesiac = '2027-01-01';



DELETE FROM Skladka WHERE okres_miesiac IN ('2027-01-01', '2027-02-01');
DELETE FROM Obecnosc WHERE id_treningu = @nowy_trening;
DELETE FROM Trening WHERE id_treningu = @nowy_trening;
DELETE FROM Obecnosc WHERE id_treningu = 4 AND id_zawodnika = 4;



INSERT INTO Zawodnik (id_rodzica, id_grupy, imie, nazwisko, data_urodzenia, pozycja)
VALUES (2, 1, 'Test', 'Limit', '2018-06-01', NULL);


UPDATE Grupa SET limit_miejsc = 2 WHERE id_grupy = 1;

INSERT INTO Obecnosc (id_treningu, id_zawodnika, status_obecnosci, data_zgloszenia)
VALUES (1, 4, 'USPRAWIEDLIWIONY', '2026-12-06 10:00:00');
