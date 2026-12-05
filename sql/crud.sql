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

INSERT INTO Zawodnik (id_rodzica, id_grupy, imie, nazwisko, data_urodzenia, pozycja)
VALUES (2, 4, 'Bartek', 'Nowak', '2013-03-15', 'bramkarz');
SET @nowy_zawodnik = LAST_INSERT_ID();
SELECT * FROM Zawodnik WHERE id_zawodnika = @nowy_zawodnik;

SELECT z.imie, z.nazwisko, g.nazwa AS grupa, r.nazwisko AS rodzic
FROM Zawodnik z
JOIN Grupa g ON g.id_grupy = z.id_grupy
JOIN Rodzic r ON r.id_rodzica = z.id_rodzica
ORDER BY g.nazwa, z.nazwisko;

UPDATE Zawodnik SET pozycja= 'obrońca' WHERE id_zawodnika = 2;
SELECT * FROM Zawodnik WHERE id_zawodnika = 2;

SELECT * FROM Skladka where id_skladki = 8;
UPDATE Skladka SET status_skladki = 'OPŁACONA', data_wplaty = '2026-12-05'
WHERE id_skladki = 8;
SELECT * FROM Skladka where id_skladki = 8;

DELETE FROM Zawodnik WHERE id_zawodnika = @nowy_zawodnik;
SELECT COUNT(*) AS liczba_zawodników FROM Zawodnik;