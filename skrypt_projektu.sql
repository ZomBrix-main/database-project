CREATE DATABASE sklep_alchemiczny
COLLATE Polish_CI_AS;

USE sklep_alchemiczny;

CREATE TABLE typ_mikstura(
    id_typm INT IDENTITY (1, 1) PRIMARY KEY,
    nazwa VARCHAR(20) UNIQUE NOT NULL CHECK(LEN(nazwa)>2),
    opis VARCHAR(100)
);

CREATE TABLE typ_skladnik(
    id_typs INT IDENTITY (1, 1) PRIMARY KEY,
    nazwa VARCHAR(20) UNIQUE NOT NULL CHECK(LEN(nazwa)>2),
    opis VARCHAR(100)
);

CREATE TABLE rola(
    id_rola INT IDENTITY (1, 1) PRIMARY KEY,
    nazwa VARCHAR(20) UNIQUE NOT NULL CHECK(LEN(nazwa)>2),
    zarobek MONEY NOT NULL DEFAULT 100 CHECK(zarobek>=0)
);

CREATE TABLE kraina(
    id_kraina INT IDENTITY (1, 1) PRIMARY KEY,
    nazwa VARCHAR(30) UNIQUE NOT NULL CHECK(LEN(nazwa)>2)
);

INSERT INTO typ_mikstura (nazwa, opis) VALUES 
('Nieznany', 'Nieznany typ mikstury'),
('Wspomagający', 'Typ mikstury wspomagającej umiejętności lub działania'),
('Wzmacniający', 'Typ mikstury wzmacniającej umiejętności lub działania'),
('Trujący', 'Typ mikstury trującej bezpośrednio lub pośrednio'),
('Leczący', 'Typ mikstury leczącej choroby lub obrażenia'),
('Magiczny', 'Typ mikstury o magicznych właściwościach'),
('Demoniczny', 'Typ mikstury związany z demonicznymi sztukami');

INSERT INTO typ_skladnik (nazwa, opis) VALUES
('Nieznany', 'Nieznany typ składnika'),
('Wodny', 'Typ składników znajdowanych w obecności wody'),
('Roślinny', 'Typ składników występujących jako rośliny bądź ich części'),
('Zwierzęcy', 'Typ składników pozyskiwanych od zwierząt'),
('Mineralny', 'Typ składników wydobywanych w jaskoniach czy też kopalniach'),
('Sytetyczny', 'Typ składników wytworzonych sztucznie'),
('Magiczny', 'Typ sładników pozyskanych w wyniku działania magii');

INSERT INTO rola (nazwa, zarobek) VALUES 
('Brak roli', 0),
('Subiekt', 200),
('Alchemik', 500),
('Badacz', 300),
('Kwestor', 300),
(N'Strażnik', 400);

INSERT INTO kraina (nazwa) VALUES 
('Nieznana'),
('Morska Fortuna'),
('Dolina Forfer'),
(N'Kwitnące Wzniesienia'),
('Matczyne Ziemie'),
('Skrawek Nieba'),
(N'Górska Granica'),
(N'Płaskowyż Śniegów'),
(N'Święty Kanion'),
('Mroki Bestii');

CREATE TABLE aglomeracja(
    id_aglomeracja INT IDENTITY (1, 1) PRIMARY KEY,
    nazwa VARCHAR(30) UNIQUE NOT NULL CHECK(LEN(nazwa)>2),
--     kraina INT NULL REFERENCES kraina(id_kraina) DEFAULT 1
    id_kraina INT NULL REFERENCES kraina(id_kraina) DEFAULT 1 ON DELETE SET 1,

);

INSERT INTO aglomeracja (nazwa, kraina) VALUES 
('Nieznana', 1),
('Port Fenfua', 2),
(N'Leśny Gród', 3),
('Aksamitny Las', 4),
('Syjon', 5),
('Pola Elizejskie', 6),
(N'Brama Wieków', 7),
(N'Mglista Grań', 7),
(N'Królestwo Zimy', 8),
('Tateb', 9),
(N'Cienisty przylądek', 10);

CREATE TABLE zrodlo(
    id_zrodlo INT IDENTITY (1, 1) PRIMARY KEY,
    nazwa VARCHAR(30) UNIQUE NOT NULL CHECK(LEN(nazwa)>2),
    miejsce INT NULL REFERENCES kraina(id_kraina)
);

CREATE TABLE klient(
    id_klient INT IDENTITY (1, 1) PRIMARY KEY,
    imie VARCHAR(30) NOT NULL CHECK(LEN(imie)>2),
    pochodzenie INT NULL REFERENCES aglomeracja(id_aglomeracja) DEFAULT 1
);

CREATE TABLE pracownik(
    id_pracownik INT IDENTITY (1, 1) PRIMARY KEY,
    imie VARCHAR(30) NOT NULL CHECK(LEN(imie)>2),
    pochodzenie INT NULL REFERENCES aglomeracja(id_aglomeracja) DEFAULT 1,
    rola INT NULL REFERENCES rola(id_rola) DEFAULT 1,
);

CREATE TABLE skladnik(
    id_skladnik INT IDENTITY (1, 1) PRIMARY KEY,
    nazwa VARCHAR(30) UNIQUE NOT NULL CHECK(LEN(nazwa)>2),
    wartosc MONEY NOT NULL DEFAULT 5 CHECK(wartosc>=0),
    typ INT NULL REFERENCES typ_skladnik(id_typs) DEFAULT 1,
    zrodlo INT NULL REFERENCES zrodlo(id_zrodlo)
);

CREATE TABLE mikstura(
    id_mikstura INT IDENTITY (1, 1) PRIMARY KEY,
    nazwa VARCHAR(30) NOT NULL CHECK(LEN(nazwa)>2),
    wartosc MONEY NOT NULL DEFAULT 10 CHECK(wartosc>=0),
    typ INT NULL REFERENCES typ_mikstura(id_typm) DEFAULT 1,
    opis VARCHAR(100) NOT NULL
);

CREATE TABLE receptura(
    id_mikstura INT NOT NULL PRIMARY KEY FOREIGN KEY REFERENCES mikstura(id_mikstura)
);

CREATE TABLE receptura_skladnik(
    id_receptura INT NOT NULL REFERENCES receptura(id_mikstura),
    id_skladnik INT NOT NULL REFERENCES skladnik(id_skladnik),
    ilosc INT NOT NULL CHECK(ilosc>0),
    PRIMARY KEY (id_receptura, id_skladnik)
);

INSERT INTO zrodlo (nazwa, miejsce) VALUES
('Opuszczona Kopalnia', 3),
('Wieczny Zagajnik', 3),
(N'Granatowa Toń', 2),
(N'Rafa Perłowa', 2),
(N'Kwitnąca Wiśnia', 4),
('Chata Przybytku', 5),
(N'Wiszące Ogrody', 6),
(N'Otchłań Klifu', 7),
('Lordowe Jaskinie', 8),
(N'Kryształowa Studnia', 8),
('Pierwotna Kapliczka', 9),
(N'Sektor Polowań', 10),
('Krwawa Jaskinia', 10);

INSERT INTO klient (imie, pochodzenie) VALUES
('Farev', 7),
('Zanq Cichy', 11),
('Dan', 3),
('Kapitan Arfret', 2),
('Nimm', 2),
('Lana', 4),
('Banvo', 8),
('Hervar Srogi', 9);

INSERT INTO pracownik (imie, pochodzenie, rola) VALUES
('Dren', 2, 3),
(N'Kaven Śmiały', 5, 6),
('Bisuna', 10, 4),
('Fran', 3, 4),
(N'Evegar Łagodny', 9, 6),
(N'Mały Tim', 3, 2),
('Dufang Oczytany', 4, 5);

INSERT INTO skladnik (nazwa, wartosc, typ, zrodlo) VALUES
(N'Zwyczajne Zioła', 5, 3, 5),
(N'Liście Afranu', 15, 3, 5),
('Niebieska Alga', 20, 2, 3),
(N'Kruszona Perła', 30, 2, 4),
(N'Włosie Fengo', 25, 4, 12),
(N'Pióro Feniksa', 30, 4, 12),
(N'Szafirowy Pył', 30, 5, 9),
(N'Miętowy Kamień', 15, 5, 1),
(N'Mieszanka Ziołowa', 5, 6, 6),
(N'Mętny Płyn', 10, 6, 6),
(N'Płatek Blasku', 50, 7, 11),
(N'Płynna Błyskawica', 50, 7, 8),
(N'Kość Smoka', 100, 4, 13),
('Smocze Oko', 200, 4, 13);

INSERT INTO mikstura (nazwa, wartosc, typ, opis) VALUES 
('Mikstura Wigoru', 25, 2, N'Daje krótkotrwały zastrzyk energii'),
('Mikstura Leczenia', 70, 5, 'Leczy choroby i goi rany'),
(N'Gęsta Czerń', 70, 4, N'Atakuje układ nerwowy unieruchamiając ofiarę'),
('Optyczna Mieszanka', 25, 3, N'Wzmacnia i wytęża wzrok'),
(N'Purpurowa Toń', 100, 6, N'Wzmacnia nieznacznie zaklęcia i odporności magiczne'),
('Smoczy Wywar', 1000, 7, N'Pozwala widzieć dusze zmarłych');

INSERT INTO receptura (id_mikstura) VALUES
(1),
(2),
(3),
(4),
(5),
(6);

INSERT INTO receptura_skladnik (id_receptura, id_skladnik, ilosc) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 2, 2),
(2, 6, 1),
(3, 10, 1),
(3, 12, 1),
(4, 10, 1),
(4, 9, 2),
(5, 11, 1),
(5, 4, 1),
(6, 14, 1),
(6, 13, 2),
(6, 6, 5);

CREATE TABLE zamowienie(
    id_zamowienie INT IDENTITY(1, 1) PRIMARY KEY,
    id_pracownik INT NOT NULL REFERENCES pracownik(id_pracownik),
    id_klient INT NOT NULL REFERENCES klient(id_klient)
);

CREATE TABLE zamowienie_mikstura(
    id_zamowienie INT NOT NULL REFERENCES zamowienie(id_zamowienie),
    id_mikstura INT NOT NULL REFERENCES mikstura(id_mikstura),
    ilosc INT NOT NULL CHECK(ilosc > 0),
    PRIMARY KEY (id_zamowienie, id_mikstura)
);

CREATE TABLE zamowienie_skladnik(
    id_zamowienie INT NOT NULL REFERENCES zamowienie(id_zamowienie),
    id_skladnik INT NOT NULL REFERENCES skladnik(id_skladnik),
    ilosc INT NOT NULL CHECK(ilosc > 0),
    PRIMARY KEY (id_zamowienie, id_skladnik)
);

INSERT INTO zamowienie (id_pracownik, id_klient) VALUES
(6, 1),
(6, 2),
(6, 3),
(6, 4),
(6, 5),
(6, 6),
(6, 7),
(6, 8);

INSERT INTO zamowienie_mikstura (id_zamowienie, id_mikstura, ilosc) VALUES
(1, 4, 2),
(1, 2, 2),
(3, 1, 1),
(3, 2, 2),
(4, 3, 1),
(6, 5, 2);

INSERT INTO zamowienie_skladnik (id_zamowienie, id_skladnik, ilosc) VALUES
(2, 13, 3),
(2, 14, 2),
(5, 10, 2),
(5, 12, 2),
(7, 14, 1),
(8, 12, 2);

SELECT p.imie AS 'Pracownik', r.nazwa AS 'Rola', a.nazwa AS 'Pochodzenie', k.nazwa AS 'Kraina'
FROM pracownik p JOIN rola r
ON p.rola = r.id_rola JOIN aglomeracja a
ON p.pochodzenie = a.id_aglomeracja JOIN kraina k
ON a.kraina = k.id_kraina;

SELECT kl.imie AS 'Klient', a.nazwa AS 'Pochodzenie', kr.nazwa AS 'Kraina'
FROM klient kl JOIN aglomeracja a
ON kl.pochodzenie = a.id_aglomeracja JOIN kraina kr
ON a.kraina = kr.id_kraina;

SELECT m.nazwa AS 'Mikstura', zm.ilosc AS N'Ilość', p.imie AS 'Pracownik', k.imie AS 'Klient'
FROM zamowienie_mikstura zm LEFT JOIN zamowienie z
ON zm.id_zamowienie = z.id_zamowienie JOIN mikstura m
ON zm.id_mikstura = m.id_mikstura JOIN pracownik p
ON z.id_pracownik = p.id_pracownik JOIN klient k
ON z.id_klient = k.id_klient;

SELECT s.nazwa AS N'Składnik', zs.ilosc AS N'Ilość', p.imie AS 'Pracownik', k.imie AS 'Klient'
FROM zamowienie_skladnik zs LEFT JOIN zamowienie z
ON zs.id_zamowienie = z.id_zamowienie JOIN skladnik s
ON zs.id_skladnik = s.id_skladnik JOIN pracownik p
ON z.id_pracownik = p.id_pracownik JOIN klient k
ON z.id_klient = k.id_klient;

INSERT INTO zamowienie (id_pracownik, id_klient) 
VALUES (6, 6);

INSERT INTO zamowienie_mikstura (id_zamowienie, id_mikstura, ilosc)
VALUES (9, 5, 2);

INSERT INTO zamowienie_skladnik (id_zamowienie, id_skladnik, ilosc)
VALUES (9, 12, 2);

SELECT *
FROM zamowienie z LEFT JOIN zamowienie_skladnik zs
ON zs.id_zamowienie = z.id_zamowienie LEFT JOIN zamowienie_mikstura zm
ON z.id_zamowienie = zm.id_zamowienie;

SELECT z.id_zamowienie AS 'ID', p.imie AS 'Pracownik', k.imie AS 'Klient', s.nazwa AS N'Składnik', zs.ilosc AS N'Ilość s', m.nazwa AS 'Mikstura', zm.ilosc AS N'Ilość m'
FROM zamowienie z LEFT JOIN zamowienie_skladnik zs
ON zs.id_zamowienie=z.id_zamowienie LEFT JOIN zamowienie_mikstura zm
ON z.id_zamowienie = zm.id_zamowienie JOIN pracownik p
ON z.id_pracownik = p.id_pracownik JOIN klient k
ON z.id_klient = k.id_klient LEFT JOIN skladnik s
ON zs.id_skladnik = s.id_skladnik LEFT JOIN mikstura m
ON zm.id_mikstura = m.id_mikstura;

SELECT z.id_zamowienie AS 'ID', p.imie AS 'Pracownik', k.imie AS 'Klient',
s.nazwa AS N'Składnik', zs.ilosc AS N'Ilość s',
m.nazwa AS 'Mikstura', zm.ilosc AS N'Ilość m',
SUM(COALESCE((s.wartosc * zs.ilosc),0) + COALESCE((m.wartosc * zm.ilosc),0)) AS 'Cena'
FROM zamowienie z LEFT JOIN zamowienie_skladnik zs
ON zs.id_zamowienie = z.id_zamowienie LEFT JOIN zamowienie_mikstura zm
ON z.id_zamowienie = zm.id_zamowienie JOIN pracownik p
ON z.id_pracownik = p.id_pracownik JOIN klient k
ON z.id_klient = k.id_klient LEFT JOIN skladnik s
ON zs.id_skladnik = s.id_skladnik LEFT JOIN mikstura m
ON zm.id_mikstura = m.id_mikstura
GROUP BY z.id_zamowienie, p.imie, k.imie, s.nazwa, zs.ilosc, m.nazwa, zm.ilosc;

SELECT m.id_mikstura AS 'ID', m.nazwa AS 'Nazwa', m.wartosc AS N'Wartość',
t.nazwa AS 'Typ', m.opis AS 'Opis', s.nazwa AS N'Składnik', rs.ilosc AS N'Ilość'
FROM mikstura m LEFT JOIN typ_mikstura t
ON m.typ = t.id_typm LEFT JOIN receptura r
ON m.id_mikstura = r.id_mikstura LEFT JOIN receptura_skladnik rs
ON r.id_mikstura = rs.id_receptura LEFT JOIN skladnik s
ON rs.id_skladnik = s.id_skladnik;

SELECT kl.imie AS 'Klient', a.nazwa AS 'Pochodzenie', kr.nazwa AS 'Kraina',
COUNT(z.id_klient) AS N'Ilość zamówień'
FROM klient kl JOIN aglomeracja a
ON kl.pochodzenie = a.id_aglomeracja JOIN kraina kr
ON a.kraina = kr.id_kraina JOIN zamowienie z
ON kl.id_klient = z.id_klient
GROUP BY kl.imie, a.nazwa, kr.nazwa;

SELECT m.id_mikstura AS 'ID', m.nazwa AS 'Nazwa', m.wartosc AS N'Wartość',
t.nazwa AS 'Typ'
FROM mikstura m LEFT JOIN typ_mikstura t
ON m.typ = t.id_typm;

SELECT m.id_mikstura AS 'ID', m.nazwa AS 'Nazwa', m.wartosc AS N'Wartość',
t.nazwa AS 'Typ'
FROM mikstura m LEFT JOIN typ_mikstura t
ON m.typ = t.id_typm
WHERE m.wartosc >= ALL(
    SELECT wartosc FROM mikstura
    );

CREATE VIEW pracownicy
AS
SELECT p.imie AS 'Pracownik', r.nazwa AS 'Rola', a.nazwa AS 'Pochodzenie', k.nazwa AS 'Kraina',
COUNT(z.id_pracownik) AS N'Ilość sprzedaży'
FROM pracownik p JOIN rola r
ON p.rola = r.id_rola JOIN aglomeracja a
ON p.pochodzenie = a.id_aglomeracja JOIN kraina k
ON a.kraina = k.id_kraina FULL JOIN zamowienie z
ON p.id_pracownik = z.id_pracownik
GROUP BY p.imie, r.nazwa, a.nazwa, k.nazwa;

CREATE VIEW klienci
AS
SELECT kl.imie AS 'Klient', a.nazwa AS 'Pochodzenie', kr.nazwa AS 'Kraina',
COUNT(z.id_klient) AS N'Ilość zamówień'
FROM klient kl JOIN aglomeracja a
ON kl.pochodzenie = a.id_aglomeracja JOIN kraina kr
ON a.kraina = kr.id_kraina JOIN zamowienie z
ON kl.id_klient = z.id_klient
GROUP BY kl.imie, a.nazwa, kr.nazwa;

CREATE VIEW zamowienia
AS
SELECT z.id_zamowienie AS 'ID', p.imie AS 'Pracownik', k.imie AS 'Klient',
s.nazwa AS N'Składnik', zs.ilosc AS N'Ilość s',
m.nazwa AS 'Mikstura', zm.ilosc AS N'Ilość m',
SUM(COALESCE((s.wartosc * zs.ilosc),0) + COALESCE((m.wartosc * zm.ilosc),0)) AS 'Cena'
FROM zamowienie z LEFT JOIN zamowienie_skladnik zs
ON zs.id_zamowienie = z.id_zamowienie LEFT JOIN zamowienie_mikstura zm
ON z.id_zamowienie = zm.id_zamowienie JOIN pracownik p
ON z.id_pracownik = p.id_pracownik JOIN klient k
ON z.id_klient = k.id_klient LEFT JOIN skladnik s
ON zs.id_skladnik = s.id_skladnik LEFT JOIN mikstura m
ON zm.id_mikstura = m.id_mikstura
GROUP BY z.id_zamowienie, p.imie, k.imie, s.nazwa, zs.ilosc, m.nazwa, zm.ilosc;

CREATE VIEW receptury
AS
SELECT m.id_mikstura AS 'ID', m.nazwa AS 'Nazwa', m.wartosc AS N'Wartość',
t.nazwa AS 'Typ', m.opis AS 'Opis', s.nazwa AS N'Składnik', rs.ilosc AS N'Ilość'
FROM mikstura m LEFT JOIN typ_mikstura t
ON m.typ = t.id_typm LEFT JOIN receptura r
ON m.id_mikstura = r.id_mikstura LEFT JOIN receptura_skladnik rs
ON r.id_mikstura = rs.id_receptura LEFT JOIN skladnik s
ON rs.id_skladnik = s.id_skladnik;

CREATE VIEW mikstury
AS
SELECT m.id_mikstura AS 'ID', m.nazwa AS 'Nazwa', m.wartosc AS N'Wartość',
t.nazwa AS 'Typ'
FROM mikstura m LEFT JOIN typ_mikstura t
ON m.typ = t.id_typm;

CREATE VIEW najcenniejsza
AS
SELECT m.id_mikstura AS 'ID', m.nazwa AS 'Nazwa', m.wartosc AS N'Wartość',
t.nazwa AS 'Typ'
FROM mikstura m LEFT JOIN typ_mikstura t
ON m.typ = t.id_typm
WHERE m.wartosc >= ALL(
    SELECT wartosc FROM mikstura
    );

CREATE FUNCTION asortyment()
RETURNS INT
BEGIN
    DECLARE @m INT
    SET @m = (SELECT COUNT(*) FROM mikstury)
    DECLARE @s INT
    SET @s = (SELECT COUNT(*) FROM skladniki)
    RETURN @m + @s
END

SELECT dbo.asortyment();

CREATE FUNCTION zamowien()
RETURNS INT
BEGIN
    DECLARE @z INT
    SET @z = (SELECT COUNT(*) FROM zamowienie)
    RETURN @z
END

SELECT dbo.zamowien();

CREATE FUNCTION sprzedany_towar()
RETURNS INT
BEGIN
    DECLARE @m INT
    SET @m = (SELECT SUM(ilosc) FROM zamowienie_mikstura)
    DECLARE @s INT
    SET @s = (SELECT SUM(ilosc) FROM zamowienie_skladnik)
    RETURN @m + @s
END

SELECT dbo.sprzedany_towar();

CREATE FUNCTION obroty()
RETURNS MONEY
BEGIN
    DECLARE @suma MONEY
    SET @suma = (SELECT SUM(Cena) FROM zamowienia)
    RETURN @suma
END

SELECT dbo.obroty();

CREATE FUNCTION cena_zamowienia(@id_zamowienie INT)
RETURNS MONEY
BEGIN
    DECLARE @suma MONEY
    SET @suma = (SELECT SUM(Cena) FROM zamowienia 
    WHERE ID = @id_zamowienie)
    RETURN @suma
END

SELECT dbo.cena_zamowienia(1);

CREATE PROC dodaj_pochodzenie
    @nazwa VARCHAR(30), @kraina INT
AS
    INSERT INTO aglomeracja(nazwa, kraina)
    VALUES (@nazwa, @kraina)
GO

EXEC dodaj_pochodzenie 'Tyrania', 11

CREATE TRIGGER nie_subiekt ON zamowienie
AFTER INSERT, UPDATE
AS
BEGIN
	DECLARE kursor_zamowienie CURSOR
	FOR SELECT id_rola FROM INSERTED;
	DECLARE @id INT
	OPEN kursor_zamowienie
	FETCH NEXT FROM kursor_zamowienie INTO @id
	WHILE @@FETCH_STATUS = 0
	BEGIN
		IF (@id NOT IN (SELECT 1 FROM rola WHERE id_rola = @id AND nazwa = 'Subiekt'))
        BEGIN
            RAISERROR(N'Pracownik o id ' + CAST(@id AS VARCHAR) + ' nie jest subiektem i nie może obsługiwać zamówień', 1, 2)
			ROLLBACK
        END
		FETCH NEXT FROM kursor_zamowienie INTO @id
	END
	CLOSE kursor_zamowienie
	DEALLOCATE kursor_zamowienie
END

DROP TRIGGER nie_subiekt;

CREATE TRIGGER nie_subiekt ON zamowienie
AFTER INSERT, UPDATE
AS
BEGIN
	DECLARE kursor_zamowienie CURSOR
	FOR SELECT id_pracownik FROM INSERTED;
	DECLARE @id INT
	OPEN kursor_zamowienie
	FETCH NEXT FROM kursor_zamowienie INTO @id
	WHILE @@FETCH_STATUS = 0
	BEGIN
		IF (@id NOT IN (SELECT 1 FROM rola WHERE id_rola = @id AND nazwa = 'Subiekt'))
        BEGIN
            RAISERROR(N'Pracownik nie jest subiektem i nie może obsługiwać zamówień', 1, 2)
			ROLLBACK
        END
		FETCH NEXT FROM kursor_zamowienie INTO @id
	END
	CLOSE kursor_zamowienie
	DEALLOCATE kursor_zamowienie
END
