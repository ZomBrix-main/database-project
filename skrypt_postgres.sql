CREATE TABLE typ_mikstura(
    id_typm SERIAL PRIMARY KEY,
    nazwa VARCHAR(20) UNIQUE NOT NULL CHECK(LENGTH(nazwa)>2),
    opis VARCHAR(100)
);

CREATE TABLE typ_skladnik(
    id_typs SERIAL PRIMARY KEY,
    nazwa VARCHAR(20) UNIQUE NOT NULL CHECK(LENGTH(nazwa)>2),
    opis VARCHAR(100)
);

CREATE TABLE rola(
    id_rola SERIAL PRIMARY KEY,
    nazwa VARCHAR(20) UNIQUE NOT NULL CHECK(LENGTH(nazwa)>2),
    zarobek INT NOT NULL DEFAULT 100 CHECK(zarobek>=0)
);

CREATE TABLE kraina(
    id_kraina SERIAL PRIMARY KEY,
    nazwa VARCHAR(30) UNIQUE NOT NULL CHECK(LENGTH(nazwa)>2)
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
('Bojownik', 400);

INSERT INTO kraina (nazwa) VALUES 
('Nieznana'),
('Morska Fortuna'),
('Dolina Forfer'),
('Kwitnące Wzniesienia'),
('Matczyne Ziemie'),
('Skrawek Nieba'),
('Górska Granica'),
('Płaskowyż Śniegów'),
('Święty Kanion'),
('Mroki Bestii');

CREATE TABLE aglomeracja(
    id_aglomeracja SERIAL PRIMARY KEY,
    nazwa VARCHAR(30) UNIQUE NOT NULL CHECK(LENGTH(nazwa)>2),
    kraina INT NOT NULL REFERENCES kraina(id_kraina) DEFAULT 1
);

INSERT INTO aglomeracja (nazwa, kraina) VALUES 
('Nieznana', 1),
('Port Fenfua', 2),
('Leśny Gród', 3),
('Aksamitny Las', 4),
('Syjon', 5),
('Pola Elizejskie', 6),
('Brama Wieków', 7),
('Mglista Grań', 7),
('Królestwo Zimy', 8),
('Tateb', 9),
('Ćienisty przylądek', 10);

CREATE TABLE zrodlo(
    id_zrodlo SERIAL PRIMARY KEY,
    nazwa VARCHAR(30) UNIQUE NOT NULL CHECK(LENGTH(nazwa)>2),
    miejsce INT NOT NULL REFERENCES kraina(id_kraina)
);

CREATE TABLE klient(
    id_klient SERIAL PRIMARY KEY,
    imie VARCHAR(30) NOT NULL CHECK(LENGTH(imie)>2),
    pochodzenie INT NOT NULL REFERENCES aglomeracja(id_aglomeracja) DEFAULT 1
);

CREATE TABLE pracownik(
    id_pracownik SERIAL PRIMARY KEY,
    imie VARCHAR(30) NOT NULL CHECK(LENGTH(imie)>2),
    pochodzenie INT NOT NULL REFERENCES aglomeracja(id_aglomeracja) DEFAULT 1,
    rola INT NOT NULL REFERENCES rola(id_rola) DEFAULT 1
);

CREATE TABLE skladnik(
    id_skladnik SERIAL PRIMARY KEY,
    nazwa VARCHAR(30) UNIQUE NOT NULL CHECK(LENGTH(nazwa)>2),
    wartosc INT NOT NULL DEFAULT 5 CHECK(wartosc>=0),
    typ INT NOT NULL REFERENCES typ_skladnik(id_typs) DEFAULT 1,
    zrodlo INT NOT NULL REFERENCES zrodlo(id_zrodlo)
);

CREATE TABLE mikstura(
    id_mikstura SERIAL PRIMARY KEY,
    nazwa VARCHAR(30) NOT NULL CHECK(LENGTH(nazwa)>2),
    wartosc INT NOT NULL DEFAULT 10 CHECK(wartosc>=0),
    typ INT NOT NULL REFERENCES typ_mikstura(id_typm) DEFAULT 1,
    opis VARCHAR(100) NOT NULL
);

CREATE TABLE receptura(
    id_mikstura INT NOT NULL PRIMARY KEY REFERENCES mikstura(id_mikstura)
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
('Granatowa Toń', 2),
('Rafa Perłowa', 2),
('Kwitnąca Wiśnia', 4),
('Chata Przybytku', 5),
('Wiszące Ogrody', 6),
('Otchłań Klifu', 7),
('Lordowe Jaskinie', 8),
('Kryształowa Studnia', 8),
('Pierwotna Kapliczka', 9),
('Sektor Polowań', 10),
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
('Kaven Śmiały', 5, 6),
('Bisuna', 10, 4),
('Fran', 3, 4),
('Evegar Łagodny', 9, 6),
('Mały Tim', 3, 2),
('Dufang Oczytany', 4, 5);

INSERT INTO skladnik (nazwa, wartosc, typ, zrodlo) VALUES
('Zwyczajne Zioła', 5, 3, 5),
('Liście Afranu', 15, 3, 5),
('Niebieska Alga', 20, 2, 3),
('Kruszona Perła', 30, 2, 4),
('Włosie Fengo', 25, 4, 12),
('Pióro Feniksa', 30, 4, 12),
('Szafirowy Pył', 30, 5, 9),
('Miętowy Kamień', 15, 5, 1),
('Mieszanka Ziołowa', 5, 6, 6),
('Mętny Płyn', 10, 6, 6),
('Płatek Blasku', 50, 7, 11),
('Płynna Błyskawica', 50, 7, 8),
('Kość Smoka', 100, 4, 13),
('Smocze Oko', 200, 4, 13);

INSERT INTO mikstura (nazwa, wartosc, typ, opis) VALUES 
('Mikstura Wigoru', 25, 2, 'Daje krótkotrwały zastrzyk energii'),
('Mikstura Leczenia', 70, 5, 'Leczy choroby i goi rany'),
('Gęsta Czerń', 70, 4, 'Atakuje układ nerwowy unieruchamiając ofiarę'),
('Optyczna Mieszanka', 25, 3, 'Wzmacnia i wytęża wzrok'),
('Purpurowa Toń', 100, 6, 'Wzmacnia nieznacznie zaklęcia i odporności magiczne'),
('Smoczy Wywar', 1000, 7, 'Pozwala widzieć dusze innych');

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
    id_zamowienie SERIAL PRIMARY KEY,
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

SELECT p.imie AS "Pracownik", r.nazwa AS "Rola", a.nazwa AS "Pochodzenie", k.nazwa AS "Kraina"
FROM pracownik p JOIN rola r
ON p.rola = r.id_rola JOIN aglomeracja a
ON p.pochodzenie = a.id_aglomeracja JOIN kraina k
ON a.kraina = k.id_kraina;

SELECT kl.imie AS "Klient", a.nazwa AS "Pochodzenie", kr.nazwa AS "Kraina"
FROM klient kl JOIN aglomeracja a
ON kl.pochodzenie = a.id_aglomeracja JOIN kraina kr
ON a.kraina = kr.id_kraina;

SELECT m.nazwa AS "Mikstura", zm.ilosc AS "Ilość", p.imie AS "Pracownik", k.imie AS "Klient"
FROM zamowienie_mikstura zm LEFT JOIN zamowienie z
ON zm.id_zamowienie = z.id_zamowienie JOIN mikstura m
ON zm.id_mikstura = m.id_mikstura JOIN pracownik p
ON z.id_pracownik = p.id_pracownik JOIN klient k
ON z.id_klient = k.id_klient;

SELECT s.nazwa AS "Składnik", zs.ilosc AS "Ilość", p.imie AS "Pracownik", k.imie AS "Klient"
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

SELECT z.id_zamowienie AS "ID", p.imie AS "Pracownik", k.imie AS "Klient", s.nazwa AS "Składnik", zs.ilosc AS "Ilość s", m.nazwa AS "Mikstura", zm.ilosc AS "Ilość m"
FROM zamowienie z LEFT JOIN zamowienie_skladnik zs
ON zs.id_zamowienie=z.id_zamowienie LEFT JOIN zamowienie_mikstura zm
ON z.id_zamowienie = zm.id_zamowienie JOIN pracownik p
ON z.id_pracownik = p.id_pracownik JOIN klient k
ON z.id_klient = k.id_klient LEFT JOIN skladnik s
ON zs.id_skladnik = s.id_skladnik LEFT JOIN mikstura m
ON zm.id_mikstura = m.id_mikstura;

SELECT z.id_zamowienie AS "ID", p.imie AS "Pracownik", k.imie AS "Klient",
s.nazwa AS "Składnik", zs.ilosc AS "Ilość s",
m.nazwa AS "Mikstura", zm.ilosc AS "Ilość m",
SUM(COALESCE((s.wartosc * zs.ilosc),0) + COALESCE((m.wartosc * zm.ilosc),0)) AS "Cena"
FROM zamowienie z LEFT JOIN zamowienie_skladnik zs
ON zs.id_zamowienie = z.id_zamowienie LEFT JOIN zamowienie_mikstura zm
ON z.id_zamowienie = zm.id_zamowienie JOIN pracownik p
ON z.id_pracownik = p.id_pracownik JOIN klient k
ON z.id_klient = k.id_klient LEFT JOIN skladnik s
ON zs.id_skladnik = s.id_skladnik LEFT JOIN mikstura m
ON zm.id_mikstura = m.id_mikstura
GROUP BY z.id_zamowienie, p.imie, k.imie, s.nazwa, zs.ilosc, m.nazwa, zm.ilosc;

SELECT m.id_mikstura AS "ID", m.nazwa AS "Nazwa", m.wartosc AS "Wartość",
t.nazwa AS "Typ", m.opis AS "Opis", s.nazwa AS "Składnik", rs.ilosc AS "Ilość"
FROM mikstura m LEFT JOIN typ_mikstura t
ON m.typ = t.id_typm LEFT JOIN receptura r
ON m.id_mikstura = r.id_mikstura LEFT JOIN receptura_skladnik rs
ON r.id_mikstura = rs.id_receptura LEFT JOIN skladnik s
ON rs.id_skladnik = s.id_skladnik;

SELECT kl.imie AS "Klient", a.nazwa AS "Pochodzenie", kr.nazwa AS "Kraina",
COUNT(z.id_klient) AS "Ilość zamówień"
FROM klient kl JOIN aglomeracja a
ON kl.pochodzenie = a.id_aglomeracja JOIN kraina kr
ON a.kraina = kr.id_kraina JOIN zamowienie z
ON kl.id_klient = z.id_klient
GROUP BY kl.imie, a.nazwa, kr.nazwa;

SELECT m.id_mikstura AS "ID", m.nazwa AS "Nazwa", m.wartosc AS "Wartość",
t.nazwa AS "Typ"
FROM mikstura m LEFT JOIN typ_mikstura t
ON m.typ = t.id_typm;

SELECT m.id_mikstura AS "ID", m.nazwa AS "Nazwa", m.wartosc AS "Wartość",
t.nazwa AS "Typ"
FROM mikstura m LEFT JOIN typ_mikstura t
ON m.typ = t.id_typm
WHERE m.wartosc >= ALL(
    SELECT wartosc FROM mikstura
    );

CREATE VIEW pracownicy
AS
SELECT p.imie AS "Pracownik", r.nazwa AS "Rola", a.nazwa AS "Pochodzenie", k.nazwa AS "Kraina",
COUNT(z.id_pracownik) AS "Ilość sprzedaży"
FROM pracownik p JOIN rola r
ON p.rola = r.id_rola JOIN aglomeracja a
ON p.pochodzenie = a.id_aglomeracja JOIN kraina k
ON a.kraina = k.id_kraina FULL JOIN zamowienie z
ON p.id_pracownik = z.id_pracownik
GROUP BY p.imie, r.nazwa, a.nazwa, k.nazwa;

CREATE VIEW klienci
AS
SELECT kl.imie AS "Klient", a.nazwa AS "Pochodzenie", kr.nazwa AS "Kraina",
COUNT(z.id_klient) AS "Ilość zamówień"
FROM klient kl JOIN aglomeracja a
ON kl.pochodzenie = a.id_aglomeracja JOIN kraina kr
ON a.kraina = kr.id_kraina JOIN zamowienie z
ON kl.id_klient = z.id_klient
GROUP BY kl.imie, a.nazwa, kr.nazwa;

CREATE VIEW zamowienia
AS
SELECT z.id_zamowienie AS "ID", p.imie AS "Pracownik", k.imie AS "Klient",
s.nazwa AS "Składnik", zs.ilosc AS "Ilość s",
m.nazwa AS "Mikstura", zm.ilosc AS "Ilość m",
SUM(COALESCE((s.wartosc * zs.ilosc),0) + COALESCE((m.wartosc * zm.ilosc),0)) AS "Cena"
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
SELECT m.id_mikstura AS "ID", m.nazwa AS "Nazwa", m.wartosc AS "Wartość",
t.nazwa AS "Typ", m.opis AS "Opis", s.nazwa AS "Składnik", rs.ilosc AS "Ilość"
FROM mikstura m LEFT JOIN typ_mikstura t
ON m.typ = t.id_typm LEFT JOIN receptura r
ON m.id_mikstura = r.id_mikstura LEFT JOIN receptura_skladnik rs
ON r.id_mikstura = rs.id_receptura LEFT JOIN skladnik s
ON rs.id_skladnik = s.id_skladnik;

CREATE VIEW mikstury
AS
SELECT m.id_mikstura AS "ID", m.nazwa AS "Nazwa", m.wartosc AS "Wartość",
t.nazwa AS "Typ"
FROM mikstura m LEFT JOIN typ_mikstura t
ON m.typ = t.id_typm;

CREATE VIEW skladniki
AS
SELECT s.id_skladnik AS "ID", s.nazwa AS "Nazwa", s.wartosc AS "Wartość",
t.nazwa AS "Typ"
FROM skladnik s LEFT JOIN typ_skladnik t
ON s.typ = t.id_typs;

CREATE VIEW najcenniejsza
AS
SELECT m.id_mikstura AS "ID", m.nazwa AS "Nazwa", m.wartosc AS "Wartość",
t.nazwa AS "Typ"
FROM mikstura m LEFT JOIN typ_mikstura t
ON m.typ = t.id_typm
WHERE m.wartosc >= ALL(
    SELECT wartosc FROM mikstura
    );

CREATE FUNCTION asortyment()
RETURNS integer AS $$
    DECLARE
    m integer;
    s integer;
    BEGIN
    m = (SELECT COUNT(*) FROM mikstury);
    s = (SELECT COUNT(*) FROM skladniki);
    RETURN m + s;
    END;
$$ LANGUAGE plpgsql;

CREATE FUNCTION zamowien()
RETURNS integer AS $$
    DECLARE 
    z integer;
    BEGIN
    z = (SELECT COUNT(*) FROM zamowienie);
    RETURN z;
    END;
$$ LANGUAGE plpgsql;

CREATE FUNCTION sprzedany_towar()
RETURNS integer AS $$
DECLARE
    m integer;
    s integer;
BEGIN
    m = (SELECT SUM(ilosc) FROM zamowienie_mikstura);
    s = (SELECT SUM(ilosc) FROM zamowienie_skladnik);
    RETURN m + s;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION obroty()
RETURNS integer AS $$
DECLARE
    suma integer;
BEGIN
    suma = (SELECT SUM("Cena") FROM zamowienia);
    RETURN suma;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION cena_zamowienia(id_zamowienie INTEGER)
RETURNS integer AS $$
DECLARE
    suma integer;
BEGIN
    SELECT SUM("Cena") INTO suma FROM zamowienia WHERE "ID" = id_zamowienie;
    RETURN suma;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION nie_subiekt()
RETURNS TRIGGER AS $$
BEGIN
    IF (NEW.id_pracownik IS NOT NULL) THEN
        IF (NOT EXISTS (SELECT 1 FROM rola WHERE id_rola = NEW.id_pracownik AND nazwa = 'Subiekt')) THEN
            RAISE EXCEPTION 'Pracownik o id % nie jest subiektem i nie może obsługiwać zamówień', NEW.id_pracownik;
        END IF;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER zamowienie_nie_subiekt
BEFORE INSERT ON zamowienie
FOR EACH ROW EXECUTE FUNCTION nie_subiekt();

CREATE TABLE logi(
    id_logi SERIAL PRIMARY KEY,
    id_zamowienie INT,
    operacja CHAR(6),
    czas DATE
);

CREATE OR REPLACE FUNCTION logi_zamowienia() RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'INSERT') THEN
        INSERT INTO logi (id_zamowienie, operacja, czas) 
        VALUES (NEW.id, 'INSERT', NOW());
    ELSIF (TG_OP = 'UPDATE') THEN
        INSERT INTO logi (id_zamowienie, operacja, czas) 
        VALUES (NEW.id, 'UPDATE', NOW());
    ELSIF (TG_OP = 'DELETE') THEN
        INSERT INTO logi (id_zamowienie, operacja, czas) 
        VALUES (OLD.id, 'DELETE', NOW());
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER logi_zamowienia
AFTER INSERT OR UPDATE OR DELETE ON zamowienie
FOR EACH ROW EXECUTE FUNCTION logi_zamowienia();