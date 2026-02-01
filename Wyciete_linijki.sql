SELECT z.id_zamowienie AS 'ID', p.imie AS 'Pracownik', k.imie AS 'Klient', 
s.nazwa AS N'Składnik', zs.ilosc AS N'Ilość s', 
m.nazwa AS 'Mikstura', zm.ilosc AS N'Ilość m', 
(SELECT SUM(SELECT SUM(s.wartosc * zs.ilosc)
FROM zamowienie_skladnik zs LEFT JOIN skladnik s
ON zs.id_skladnik=s.id_skladnik) + SUM(SELECT SUM(m.wartosc * zm.ilosc)
FROM zamowienie_mikstura zm LEFT JOIN mikstura m
ON zm.id_mikstura=m.id_mikstura) AS 'Cena'
FROM zamowienie z LEFT JOIN zamowienie_skladnik zs
ON zs.id_zamowienie = z.id_zamowienie LEFT JOIN zamowienie_mikstura zm
ON z.id_zamowienie = zm.id_zamowienie JOIN pracownik p
ON z.id_pracownik = p.id_pracownik JOIN klient k
ON z.id_klient = k.id_klient LEFT JOIN skladnik s
ON zs.id_skladnik = s.id_skladnik LEFT JOIN mikstura m 
ON zm.id_mikstura = m.id_mikstura
GROUP BY z.id_zamowienie, p.imie, k.imie, s.nazwa, zs.ilosc, m.nazwa, zm.ilosc;

SELECT z.id_zamowienie AS 'ID', p.imie AS 'Pracownik', k.imie AS 'Klient', 
       SUM(s.cena * zs.ilosc) AS 'Cena składników', SUM(m.cena * zm.ilosc) AS 'Cena mikstur', 
       SUM(s.cena * zs.ilosc + m.cena * zm.ilosc) AS 'Cena całkowita'
FROM zamowienie z 
LEFT JOIN zamowienie_skladnik zs ON zs.id_zamowienie = z.id_zamowienie 
LEFT JOIN zamowienie_mikstura zm ON z.id_zamowienie = zm.id_zamowienie 
JOIN pracownik p ON z.id_pracownik = p.id_pracownik 
JOIN klient k ON z.id_klient = k.id_klient 
LEFT JOIN skladnik s ON zs.id_sk

SELECT z.id_zamowienie AS 'ID', p.imie AS 'Pracownik', k.imie AS 'Klient', 
SUM(s.cena * zs.ilosc) AS 'Cena składników', SUM(m.cena * zm.ilosc) AS 'Cena mikstur', 
SUM(s.cena * zs.ilosc + m.cena * zm.ilosc) AS 'Całkowita cena'
FROM zamowienie z LEFT JOIN zamowienie_skladnik zs
ON zs.id_zamowienie = z.id_zamowienie LEFT JOIN zamowienie_mikstura zm
ON z.id_zamowienie = zm.id_zamowienie JOIN pracownik p
ON z.id_pracownik = p.id_pracownik JOIN klient k
ON z.id_klient = k.id_klient LEFT JOIN

SELECT z.id_zamowienie AS 'ID', p.imie AS 'Pracownik', k.imie AS 'Klient', 
s.nazwa AS N'Składnik', zs.ilosc AS N'Ilość s', 
m.nazwa AS 'Mikstura', zm.ilosc AS N'Ilość m', 
SUM(s.wartosc * zs.ilosc + m.wartosc * zm.ilosc) AS 'Cena'
FROM zamowienie z LEFT JOIN zamowienie_skladnik zs
ON zs.id_zamowienie = z.id_zamowienie LEFT JOIN zamowienie_mikstura zm
ON z.id_zamowienie = zm.id_zamowienie JOIN pracownik p
ON z.id_pracownik = p.id_pracownik JOIN klient k
ON z.id_klient = k.id_klient LEFT JOIN skladnik s
ON zs.id_skladnik = s.id_skladnik LEFT JOIN mikstura m 
ON zm.id_mikstura = m.id_mikstura
GROUP BY z.id_zamowienie, p.imie, k.imie, s.nazwa, zs.ilosc, m.nazwa, zm.ilosc;

CREATE FUNCTION cena_zamowienia(@id_zamowienie INT)
RETURNS MONEY
BEGIN
    DECLARE @sum1 MONEY
    DECLARE @sum2 MONEY
    SELECT @sum1 = COALESCE((s.wartosc * zs.ilosc),0), @sum2 = COALESCE((m.wartosc * zm.ilosc),0)
    FROM zamowienie z LEFT JOIN zamowienie_skladnik zs
    ON zs.id_zamowienie = z.id_zamowienie LEFT JOIN zamowienie_mikstura zm
    ON z.id_zamowienie = zm.id_zamowienie LEFT JOIN skladnik s
    ON zs.id_skladnik = s.id_skladnik LEFT JOIN mikstura m
    ON zm.id_mikstura = m.id_mikstura
    WHERE z.id_zamowienie = @id_zamowienie
    RETURN @sum1 + @sum2;
END;
GO

SELECT dbo.cena_zamowienia(1);

DROP FUNCTION dbo.cena_zamowienia;
_______________________________________
CREATE OR REPLACE FUNCTION log_order_changes() RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'INSERT') THEN
        INSERT INTO order_logs (order_id, operation, date_time) 
        VALUES (NEW.id, 'INSERT', NOW());
    ELSIF (TG_OP = 'UPDATE') THEN
        INSERT INTO order_logs (order_id, operation, date_time) 
        VALUES (NEW.id, 'UPDATE', NOW());
    ELSIF (TG_OP = 'DELETE') THEN
        INSERT INTO order_logs (order_id, operation, date_time) 
        VALUES (OLD.id, 'DELETE', NOW());
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER log_order_changes
AFTER INSERT OR UPDATE OR DELETE ON orders
FOR EACH ROW EXECUTE FUNCTION log_order_changes();

CREATE OR REPLACE FUNCTION block_non_seller_orders()
RETURNS TRIGGER AS $$
BEGIN
    IF (NEW.id_employee IS NOT NULL) THEN
        IF (NOT EXISTS (SELECT 1 FROM employee WHERE id = NEW.id_employee AND position = 'seller')) THEN
            RAISE EXCEPTION 'Employee with id % is not a seller and cannot place orders', NEW.id_employee;
        END IF;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER block_non_seller_orders
BEFORE INSERT ON orders
FOR EACH ROW EXECUTE FUNCTION block_non_seller_orders();
