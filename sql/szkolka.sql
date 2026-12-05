
CREATE DATABASE szkolka CHARACTER SET utf8mb4 COLLATE utf8mb4_polish_ci;
USE szkolka;


CREATE TABLE Rola (
    id_rola int NOT NULL AUTO_INCREMENT,
    nazwa varchar(20) NOT NULL UNIQUE,
    PRIMARY KEY (id_rola)
) CHARACTER SET utf8mb4;

CREATE TABLE Uzytkownik (
    id_uzytkownika int NOT NULL AUTO_INCREMENT,
    id_rola int NOT NULL,
    email varchar(100) NOT NULL UNIQUE,
    haslo_hash varchar(255) NOT NULL,
    aktywny tinyint(1) DEFAULT 1 NOT NULL,
    data_utworzenia datetime DEFAULT CURRENT_TIMESTAMP NOT NULL,
    PRIMARY KEY (id_uzytkownika)
) CHARACTER SET utf8mb4;

CREATE TABLE Rodzic (
    id_rodzica int NOT NULL AUTO_INCREMENT,
    id_uzytkownika int NOT NULL UNIQUE,
    imie varchar(50) NOT NULL,
    nazwisko varchar(50) NOT NULL,
    telefon varchar(15) NOT NULL,
    PRIMARY KEY (id_rodzica)
) CHARACTER SET utf8mb4;

CREATE TABLE Trener (
    id_trenera int NOT NULL AUTO_INCREMENT,
    id_uzytkownika int NOT NULL UNIQUE,
    imie varchar(50) NOT NULL,
    nazwisko varchar(50) NOT NULL,
    telefon varchar(15) NOT NULL,
    licencja_trenerska varchar(30),
    PRIMARY KEY (id_trenera)
) CHARACTER SET utf8mb4;

CREATE TABLE Grupa (
    id_grupy int NOT NULL AUTO_INCREMENT,
    id_trenera int NOT NULL,
    nazwa varchar(50) NOT NULL,
    rocznik_od int NOT NULL,
    rocznik_do int NOT NULL,
    miesieczna_skladka decimal(8, 2) NOT NULL,
    limit_miejsc int NOT NULL DEFAULT 15,
    PRIMARY KEY (id_grupy)
) CHARACTER SET utf8mb4;

CREATE TABLE Zawodnik (
    id_zawodnika int NOT NULL AUTO_INCREMENT,
    id_rodzica int NOT NULL,
    id_grupy int NOT NULL,
    imie varchar(50) NOT NULL,
    nazwisko varchar(50) NOT NULL,
    data_urodzenia date NOT NULL,
    pozycja varchar(30),
    PRIMARY KEY (id_zawodnika)
) CHARACTER SET utf8mb4;

CREATE TABLE Trening (
    id_treningu int NOT NULL AUTO_INCREMENT,
    id_grupy int NOT NULL,
    data_treningu date NOT NULL,
    godzina_start time NOT NULL,
    godzina_koniec time NOT NULL,
    boisko varchar(100) NOT NULL,
    PRIMARY KEY (id_treningu)
) CHARACTER SET utf8mb4;

CREATE TABLE Obecnosc (
    id_obecnosc int NOT NULL AUTO_INCREMENT,
    id_treningu int NOT NULL,
    id_zawodnika int NOT NULL,
    status_obecnosci varchar(20) NOT NULL,
    uwagi_rodzica varchar(255),
    data_zgloszenia datetime,
    PRIMARY KEY (id_obecnosc)
) CHARACTER SET utf8mb4;

CREATE TABLE Skladka (
    id_skladki int NOT NULL AUTO_INCREMENT,
    id_zawodnika int NOT NULL,
    okres_miesiac date NOT NULL,
    kwota decimal(8, 2) NOT NULL,
    termin_platnosci date NOT NULL,
    status_skladki varchar(20) NOT NULL,
    data_wplaty date,
    PRIMARY KEY (id_skladki)
) CHARACTER SET utf8mb4;



ALTER TABLE Uzytkownik ADD CONSTRAINT FKUzytkownik568909 FOREIGN KEY (id_rola) REFERENCES Rola (id_rola);
ALTER TABLE Rodzic ADD CONSTRAINT FKRodzic220688 FOREIGN KEY (id_uzytkownika) REFERENCES Uzytkownik (id_uzytkownika);
ALTER TABLE Trener ADD CONSTRAINT FKTrener267763 FOREIGN KEY (id_uzytkownika) REFERENCES Uzytkownik (id_uzytkownika);
ALTER TABLE Grupa ADD CONSTRAINT FKGrupa253238 FOREIGN KEY (id_trenera) REFERENCES Trener (id_trenera);
ALTER TABLE Zawodnik ADD CONSTRAINT FKZawodnik673782 FOREIGN KEY (id_rodzica) REFERENCES Rodzic (id_rodzica);
ALTER TABLE Zawodnik ADD CONSTRAINT FKZawodnik103645 FOREIGN KEY (id_grupy) REFERENCES Grupa (id_grupy);
ALTER TABLE Trening ADD CONSTRAINT FKTrening261438 FOREIGN KEY (id_grupy) REFERENCES Grupa (id_grupy);
ALTER TABLE Obecnosc ADD CONSTRAINT FKObecnosc623969 FOREIGN KEY (id_treningu) REFERENCES Trening (id_treningu);
ALTER TABLE Obecnosc ADD CONSTRAINT FKObecnosc524469 FOREIGN KEY (id_zawodnika) REFERENCES Zawodnik (id_zawodnika);
ALTER TABLE Skladka ADD CONSTRAINT FKSkladka503850 FOREIGN KEY (id_zawodnika) REFERENCES Zawodnik (id_zawodnika);


ALTER TABLE Obecnosc ADD CONSTRAINT uq_obecnosc UNIQUE (id_treningu, id_zawodnika);
ALTER TABLE Skladka ADD CONSTRAINT uq_skladka UNIQUE (id_zawodnika, okres_miesiac);


ALTER TABLE Grupa ADD CONSTRAINT chk_grupa_rocznik CHECK (rocznik_od <= rocznik_do);
ALTER TABLE Grupa ADD CONSTRAINT chk_grupa_limit CHECK (limit_miejsc > 0);

ALTER TABLE Obecnosc ADD CONSTRAINT chk_obecnosc_status
    CHECK (status_obecnosci IN ('OBECNY', 'NIEOBECNY', 'USPRAWIEDLIWIONY'));

ALTER TABLE Skladka ADD CONSTRAINT chk_skladka_status
    CHECK (status_skladki IN ('OCZEKUJACA', 'OPLACONA', 'ZALEGLA'));
ALTER TABLE Skladka ADD CONSTRAINT chk_skladka_okres CHECK (DAY(okres_miesiac) = 1);
ALTER TABLE Skladka ADD CONSTRAINT chk_skladka_kwota CHECK (kwota > 0);


CREATE INDEX idx_trening_data ON Trening (data_treningu);
CREATE INDEX idx_skladka_status ON Skladka (status_skladki);