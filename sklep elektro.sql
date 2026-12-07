-- ZADANIE 1 
SELECT nazwa, cena_netto 
from produkty 
WHERE aktywny = 1 
AND cena_netto > 1000 
GROUP BY id_produktu ORDER BY cena_netto DESC;

-- ZADANIE 2 
SELECT nazwa, marka, cena_netto 
FROM produkty 
GROUP BY id_produktu ORDER BY cena_netto DESC LIMIT 10;

-- ZADANIE 3 
SELECT imie, nazwisko, miasto, data_urodzenia 
FROM klienci 
WHERE miasto = "Lublin" OR miasto = "Kraków" AND data_urodzenia > "1990-01-01" 
ORDER BY nazwisko ASC , imie ASC;

-- ZADANIE 4 
SELECT imie, nazwisko, miasto, email 
FROM klienci 
WHERE telefon IS NULL ORDER BY miasto ASC, nazwisko ASC;

-- ZADANIE 5 
SELECT marka 
FROM produkty 
WHERE marka = "Sony" OR marka = "JBL" OR marka = "Bose" AND cena_netto 
BETWEEN 299 AND 1501 ORDER BY marka ASC, cena_netto DESC;

-- ZADANIE 6 
SELECT id_zamowienia, data_zamowienia, metoda_platnosci 
FROM zamowienia 
WHERE status = "Anulowane" AND data_zamowienia > "2025-01-01" ORDER BY data_zamowienia DESC;

-- ZADANIE 7 
SELECT DISTINCT miasto FROM klienci ORDER BY miasto ASC;

-- ZADANIE 8 
SELECT kod_produktu, nazwa, data_dodania 
FROM produkty 
WHERE stan_magazynowy = 0 AND aktywny = 1;

-- ZADANIE 9 
SELECT imie, UPPER(NAZWISKO) 
FROM klienci ORDER BY id_klienta ASC LIMIT 20;

-- ZADANIE 10 
SELECT nazwa 
FROM produkty 
WHERE CHAR_LENGTH(nazwa) > 25;

-- ZADANIE 11 
SELECT imie,nazwisko,LOWER(CONCAT(LEFT(imie, 1), nazwisko)) AS login 
FROM klienci 
ORDER BY id_klienta ASC LIMIT 15;

-- ZADANIE 12 
SELECT id_klienta, SUBSTRING_INDEX(email, "@", -1) as email , COUNT(*) 
FROM klienci GROUP by SUBSTRING_INDEX(email, "@", -1);

-- ZADANIE 13 
SELECT id_produktu, kod_produktu , SUBSTRING_INDEX(kod_produktu, "-", 1)FROM produkty;
