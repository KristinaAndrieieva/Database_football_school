
USE szkolka;

-- Czyszczenie
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE Obecnosc;
TRUNCATE TABLE Skladka;
TRUNCATE TABLE Trening;
TRUNCATE TABLE Zawodnik;
TRUNCATE TABLE Grupa;
TRUNCATE TABLE Trener;
TRUNCATE TABLE Rodzic;
TRUNCATE TABLE Uzytkownik;
TRUNCATE TABLE Rola;
SET FOREIGN_KEY_CHECKS = 1;


-- Role
INSERT INTO Rola (nazwa) VALUES ('ADMIN'), ('TRENER'), ('RODZIC');

-- Uzytkownicy: 
INSERT INTO Uzytkownik (id_rola, email, haslo_hash) VALUES
  (1, 'admin@szkolka.pl',     'hash'),
  (2, 'trener1@szkolka.pl',   'hash'),
  (2, 'trener2@szkolka.pl',   'hash'),
  (2, 'trener3@szkolka.pl',   'hash'),
  (3, 'rodzic1@example.com',  'hash'),
  (3, 'rodzic2@example.com',  'hash'),
  (3, 'rodzic3@example.com',  'hash'),
  (3, 'rodzic4@example.com',  'hash'),
  (3, 'rodzic5@example.com',  'hash'),
  (3, 'rodzic6@example.com',  'hash'),
  (3, 'rodzic7@example.com',  'hash'),
  (3, 'rodzic8@example.com',  'hash'),
  (3, 'rodzic9@example.com',  'hash'),
  (3, 'rodzic10@example.com', 'hash');


-- Trenerzy
INSERT INTO Trener (id_uzytkownika, imie, nazwisko, telefon, licencja_trenerska) VALUES
  (2, 'Marek',  'Wiśniewski', '600100200', 'UEFA B'),
  (3, 'Tomasz', 'Lis',        '600300400', 'UEFA C'),
  (4, 'Adam',   'Mazur',      '600500600', NULL);

-- Rodzice
INSERT INTO Rodzic (id_uzytkownika, imie, nazwisko, telefon) VALUES
  (5,  'Anna',      'Kowalska',    '500100201'),
  (6,  'Piotr',     'Nowak',       '500100202'),
  (7,  'Katarzyna', 'Wiśniewska',  '500100203'),
  (8,  'Tomasz',    'Wójcik',      '500100204'),
  (9,  'Marta',     'Kamińska',    '500100205'),
  (10, 'Paweł',     'Lewandowski', '500100206'),
  (11, 'Ewa',       'Zielińska',   '500100207'),
  (12, 'Krzysztof', 'Szymański',   '500100208'),
  (13, 'Agnieszka', 'Woźniak',     '500100209'),
  (14, 'Michał',    'Dąbrowski',   '500100210');


-- Grupy 
INSERT INTO Grupa (id_trenera, nazwa, rocznik_od, rocznik_do, miesieczna_skladka, limit_miejsc) VALUES
  (1, 'U8',  2018, 2019,  80.00, 4),
  (2, 'U10', 2016, 2017, 100.00, 8),
  (3, 'U12', 2014, 2015, 120.00, 8),
  (2, 'U14', 2012, 2013, 130.00, 8);


-- Zawodnicy 
INSERT INTO Zawodnik (id_rodzica, id_grupy, imie, nazwisko, data_urodzenia, pozycja) VALUES
  (1,  2, 'Jan',      'Kowalski',    '2016-05-10', 'napastnik'),
  (2,  2, 'Łukasz',   'Nowak',       '2016-09-02', NULL),
  (1,  1, 'Kacper',   'Kowalski',    '2018-03-15', 'bramkarz'),
  (3,  1, 'Zuzanna',  'Wiśniewska',  '2019-01-20', 'pomocnik'),
  (4,  1, 'Michał',   'Wójcik',      '2018-11-05', 'obrońca'),
  (5,  2, 'Filip',    'Kamiński',    '2017-02-27', 'pomocnik'),
  (6,  2, 'Antoni',   'Lewandowski', '2017-07-14', 'napastnik'),
  (7,  3, 'Jakub',    'Zieliński',   '2015-04-09', 'obrońca'),
  (8,  3, 'Szymon',   'Szymański',   '2014-10-30', 'bramkarz'),
  (9,  3, 'Oskar',    'Woźniak',     '2015-08-12', 'pomocnik'),
  (10, 3, 'Maja',     'Dąbrowska',   '2014-12-01', 'napastnik'),
  (3,  4, 'Mateusz',  'Wiśniewski',  '2013-06-18', 'obrońca'),
  (5,  4, 'Bartosz',  'Kamiński',    '2012-09-23', 'napastnik'),
  (7,  4, 'Wojciech', 'Zieliński',   '2013-02-11', 'pomocnik'),
  (9,  4, 'Igor',     'Woźniak',     '2012-12-05', NULL),
  (4,  1, 'Hubert',   'Wójcik',      '2019-05-22', NULL);


-- Treningi
INSERT INTO Trening (id_grupy, data_treningu, godzina_start, godzina_koniec, boisko) VALUES
  (1, '2026-11-26', '16:00', '17:00', 'Boisko A'),
  (1, '2026-12-01', '16:00', '17:00', 'Boisko A'),
  (1, '2026-12-03', '16:00', '17:00', 'Boisko A'),
  (1, '2026-12-08', '16:00', '17:00', 'Boisko A'),
  (2, '2026-11-26', '16:30', '18:00', 'Boisko B'),
  (2, '2026-12-01', '16:30', '18:00', 'Boisko B'),
  (2, '2026-12-03', '16:30', '18:00', 'Boisko B'),
  (2, '2026-12-08', '16:30', '18:00', 'Boisko B'),
  (3, '2026-11-26', '17:30', '19:00', 'Boisko A'),
  (3, '2026-12-01', '17:30', '19:00', 'Boisko A'),
  (3, '2026-12-03', '17:30', '19:00', 'Boisko A'),
  (3, '2026-12-08', '17:30', '19:00', 'Boisko A'),
  (4, '2026-11-26', '18:15', '19:45', 'Boisko B'),
  (4, '2026-12-01', '18:15', '19:45', 'Boisko B'),
  (4, '2026-12-03', '18:15', '19:45', 'Boisko B'),
  (4, '2026-12-08', '18:15', '19:45', 'Boisko B');


-- Obecnosc na odbytych treningach
INSERT INTO Obecnosc (id_treningu, id_zawodnika, status_obecnosci, uwagi_rodzica)
SELECT t.id_treningu, z.id_zawodnika,
  CASE WHEN MOD(t.id_treningu + z.id_zawodnika, 7) = 0 THEN 'NIEOBECNY'
       WHEN MOD(t.id_treningu + z.id_zawodnika, 5) = 0 THEN 'USPRAWIEDLIWIONY'
       ELSE 'OBECNY' END,
  CASE WHEN MOD(t.id_treningu + z.id_zawodnika, 7) <> 0
        AND MOD(t.id_treningu + z.id_zawodnika, 5) = 0 THEN 'Choroba'
       ELSE NULL END
FROM Trening t
JOIN Zawodnik z ON z.id_grupy = t.id_grupy
WHERE t.data_treningu < '2026-12-05';


-- Nieobecnosci zgloszone 
INSERT INTO Obecnosc (id_treningu, id_zawodnika, status_obecnosci, uwagi_rodzica, data_zgloszenia) VALUES
  (4, 3, 'USPRAWIEDLIWIONY', 'Wizyta u lekarza', '2026-12-04 18:30:00'),
  (8, 6, 'USPRAWIEDLIWIONY', 'Wyjazd rodzinny',  '2026-12-04 20:10:00');


-- Skladki
INSERT INTO Skladka (id_zawodnika, okres_miesiac, kwota, termin_platnosci, status_skladki, data_wplaty)
SELECT z.id_zawodnika, '2026-10-01', g.miesieczna_skladka, '2026-10-10',
  CASE WHEN z.id_zawodnika = 7 THEN 'ZALEGLA' ELSE 'OPLACONA' END,
  CASE WHEN z.id_zawodnika = 7 THEN NULL ELSE '2026-10-05' END
FROM Zawodnik z JOIN Grupa g ON g.id_grupy = z.id_grupy;


INSERT INTO Skladka (id_zawodnika, okres_miesiac, kwota, termin_platnosci, status_skladki, data_wplaty)
SELECT z.id_zawodnika, '2026-11-01', g.miesieczna_skladka, '2026-11-10',
  CASE WHEN MOD(z.id_zawodnika, 4) = 0 THEN 'ZALEGLA' ELSE 'OPLACONA' END,
  CASE WHEN MOD(z.id_zawodnika, 4) = 0 THEN NULL ELSE '2026-11-05' END
FROM Zawodnik z JOIN Grupa g ON g.id_grupy = z.id_grupy;


INSERT INTO Skladka (id_zawodnika, okres_miesiac, kwota, termin_platnosci, status_skladki, data_wplaty)
SELECT z.id_zawodnika, '2026-12-01', g.miesieczna_skladka, '2026-12-10',
  CASE WHEN MOD(z.id_zawodnika, 3) = 0 THEN 'OPLACONA' ELSE 'OCZEKUJACA' END,
  CASE WHEN MOD(z.id_zawodnika, 3) = 0 THEN '2026-12-02' ELSE NULL END
FROM Zawodnik z JOIN Grupa g ON g.id_grupy = z.id_grupy;


-- Kontrola
SELECT 'Rola' AS tabela, COUNT(*) AS wierszy FROM Rola
UNION ALL SELECT 'Uzytkownik', COUNT(*) FROM Uzytkownik
UNION ALL SELECT 'Rodzic',     COUNT(*) FROM Rodzic
UNION ALL SELECT 'Trener',     COUNT(*) FROM Trener
UNION ALL SELECT 'Grupa',      COUNT(*) FROM Grupa
UNION ALL SELECT 'Zawodnik',   COUNT(*) FROM Zawodnik
UNION ALL SELECT 'Trening',    COUNT(*) FROM Trening
UNION ALL SELECT 'Obecnosc',   COUNT(*) FROM Obecnosc
UNION ALL SELECT 'Skladka',    COUNT(*) FROM Skladka;