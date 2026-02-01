CREATE OR REPLACE FUNCTION sprawdz_mikstura() 
RETURNS TRIGGER AS $$
BEGIN
    DECLARE id INTEGER;
    SELECT NEW.id_mikstura INTO id;
    UPDATE mikstura_20195
    SET nazwa = 
        CASE 
            WHEN POSITION(' ' IN LOWER(nazwa)) > 0 THEN
                OVERLAY(UPPER(nazwa), POSITION(' ' IN LOWER(nazwa))+1, 1, UPPER(SUBSTRING(LOWER(nazwa), POSITION(' ' IN LOWER(nazwa))+1, 1)))
            WHEN POSITION('-' IN LOWER(nazwa)) > 0 THEN
                OVERLAY(UPPER(nazwa), POSITION('-' IN LOWER(nazwa))+1, 1, UPPER(SUBSTRING(LOWER(nazwa), POSITION('-' IN LOWER(nazwa))+1, 1)))
            ELSE UPPER(SUBSTRING(LOWER(nazwa), 1, 1)) || SUBSTRING(nazwa, 2, LENGTH(nazwa)-1)
        END,
        rzadkosc = 
        CASE 
            WHEN rzadkosc = '1' THEN 'pospolita'
            WHEN rzadkosc = '2' THEN 'średnia'
            WHEN rzadkosc = '3' THEN 'rzadka'
            WHEN rzadkosc = '4' THEN 'bardzo rzadka'
            WHEN rzadkosc = '5' THEN 'legendarna'
            ELSE rzadkosc
        END
    WHERE id_mikstura = id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER popraw_mikstura
BEFORE INSERT ON mikstura_20195
FOR EACH ROW EXECUTE FUNCTION sprawdz_mikstura();