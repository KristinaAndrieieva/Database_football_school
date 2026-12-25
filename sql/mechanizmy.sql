USE szkolka;


CREATE OR REPLACE VIEW v_zaleglosci AS
SELECT s.id_skladki,
       z.id_zawodnika,
       z.imie, z.nazwisko,
       g.nazwa AS grupa,
       r.imie AS rodzic_imie, r.nazwisko AS rodzic_nazwisko, r.telefon AS rodzic_telefon,
       s.okres_miesiac, s.kwota, s.termin_platnosci
FROM Skladka s
JOIN Zawodnik z ON z.id_zawodnika = s.id_zawodnika
JOIN Grupa g ON g.id_grupy = z.id_grupy
JOIN Rodzic r ON r.id_rodzica = z.id_rodzica
WHERE s.status_skladki = 'ZALEGLA';


CREATE OR REPLACE VIEW v_frekwencja AS
SELECT z.id_zawodnika,
       z.imie, z.nazwisko,
       g.nazwa AS grupa,
       COUNT(o.id_obecnosc) AS liczba_treningow,
       SUM(o.status_obecnosci = 'OBECNY') AS liczba_obecnosci,
       ROUND(100 * SUM(o.status_obecnosci = 'OBECNY') / COUNT(o.id_obecnosc), 1) AS frekwencja_proc
FROM Zawodnik z
JOIN Grupa g    ON g.id_grupy = z.id_grupy
JOIN Obecnosc o ON o.id_zawodnika = z.id_zawodnika
JOIN Trening t  ON t.id_treningu = o.id_treningu
WHERE t.data_treningu < CURDATE()
GROUP BY z.id_zawodnika, z.imie, z.nazwisko, g.nazwa;


CREATE OR REPLACE VIEW v_zgloszenia_nieobecnosci AS
SELECT o.id_treningu,
       t.id_grupy,
       t.data_treningu, t.godzina_start,
       z.id_zawodnika, z.imie, z.nazwisko,
       o.data_zgloszenia, o.uwagi_rodzica
FROM Obecnosc o
JOIN Trening t  ON t.id_treningu = o.id_treningu
JOIN Zawodnik z ON z.id_zawodnika = o.id_zawodnika
WHERE o.data_zgloszenia IS NOT NULL;


CREATE OR REPLACE VIEW v_obsadzenie_grup AS
SELECT g.id_grupy, g.nazwa, g.limit_miejsc,
       COUNT(z.id_zawodnika) AS zajete_miejsca,
       g.limit_miejsc - COUNT(z.id_zawodnika) AS wolne_miejsca
FROM Grupa g
LEFT JOIN Zawodnik z ON z.id_grupy = g.id_grupy
GROUP BY g.id_grupy, g.nazwa, g.limit_miejsc;



DELIMITER $$


DROP TRIGGER IF EXISTS trg_zawodnik_limit_ins$$
CREATE TRIGGER trg_zawodnik_limit_ins
BEFORE INSERT ON Zawodnik
FOR EACH ROW
BEGIN
    IF (SELECT COUNT(*) FROM Zawodnik WHERE id_grupy = NEW.id_grupy)
       >= (SELECT limit_miejsc FROM Grupa WHERE id_grupy = NEW.id_grupy) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Przekroczony limit miejsc w grupie';
    END IF;
END$$


DROP TRIGGER IF EXISTS trg_zawodnik_limit_upd$$
CREATE TRIGGER trg_zawodnik_limit_upd
BEFORE UPDATE ON Zawodnik
FOR EACH ROW
BEGIN
    IF NEW.id_grupy <> OLD.id_grupy
       AND (SELECT COUNT(*) FROM Zawodnik WHERE id_grupy = NEW.id_grupy)
           >= (SELECT limit_miejsc FROM Grupa WHERE id_grupy = NEW.id_grupy) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Przekroczony limit miejsc w grupie';
    END IF;
END$$



DROP TRIGGER IF EXISTS trg_grupa_limit_upd$$
CREATE TRIGGER trg_grupa_limit_upd
BEFORE UPDATE ON Grupa
FOR EACH ROW
BEGIN
    IF NEW.limit_miejsc < (SELECT COUNT(*) FROM Zawodnik WHERE id_grupy = NEW.id_grupy) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Nowy limit jest mniejszy niz liczba zawodnikow w grupie';
    END IF;
END$$



DROP TRIGGER IF EXISTS trg_obecnosc_zgloszenie$$
CREATE TRIGGER trg_obecnosc_zgloszenie
BEFORE INSERT ON Obecnosc
FOR EACH ROW
BEGIN
    DECLARE v_start DATETIME;
    DECLARE v_grupa_treningu INT;
    DECLARE v_grupa_zawodnika INT;

    SELECT TIMESTAMP(data_treningu, godzina_start), id_grupy
      INTO v_start, v_grupa_treningu
      FROM Trening WHERE id_treningu = NEW.id_treningu;
    SELECT id_grupy INTO v_grupa_zawodnika
      FROM Zawodnik WHERE id_zawodnika = NEW.id_zawodnika;

    IF v_grupa_treningu <> v_grupa_zawodnika THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Zawodnik nie nalezy do grupy tego treningu';
    END IF;

    IF NEW.data_zgloszenia IS NOT NULL AND NEW.data_zgloszenia >= v_start THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Trening juz sie rozpoczal lub odbyl';
    END IF;
END$$

DELIMITER ;


CREATE USER IF NOT EXISTS 'szkolka_app'@'localhost' IDENTIFIED BY 'App1!';
CREATE USER IF NOT EXISTS 'szkolka_readonly'@'localhost' IDENTIFIED BY 'ReadOnly1!';


GRANT SELECT ON szkolka.* TO 'szkolka_app'@'localhost';
GRANT INSERT, UPDATE ON szkolka.Uzytkownik TO 'szkolka_app'@'localhost';
GRANT INSERT, UPDATE ON szkolka.Rodzic TO 'szkolka_app'@'localhost';
GRANT INSERT, UPDATE ON szkolka.Trener TO 'szkolka_app'@'localhost';
GRANT INSERT, UPDATE ON szkolka.Grupa TO 'szkolka_app'@'localhost';
GRANT INSERT, UPDATE, DELETE ON szkolka.Zawodnik TO 'szkolka_app'@'localhost';
GRANT INSERT, UPDATE ON szkolka.Trening TO 'szkolka_app'@'localhost';
GRANT INSERT, UPDATE ON szkolka.Obecnosc TO 'szkolka_app'@'localhost';
GRANT INSERT, UPDATE ON szkolka.Skladka TO 'szkolka_app'@'localhost';


GRANT SELECT ON szkolka.v_zaleglosci TO 'szkolka_readonly'@'localhost';
GRANT SELECT ON szkolka.v_frekwencja TO 'szkolka_readonly'@'localhost';
GRANT SELECT ON szkolka.v_zgloszenia_nieobecnosci TO 'szkolka_readonly'@'localhost';
GRANT SELECT ON szkolka.v_obsadzenie_grup TO 'szkolka_readonly'@'localhost';

FLUSH PRIVILEGES;

SHOW GRANTS FOR 'szkolka_app'@'localhost';
