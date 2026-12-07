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
-- ZADANIE 14
SELECT id_produktu, nazwa,
REPLACE(LOWER(nazwa), ' ', '-') AS slug
FROM produkty
ORDER BY id_produktu
LIMIT 10;

-- ZADANIE 15
SELECT id_zamowienia, data_zamowienia, uwagi
FROM zamowienia
WHERE uwagi LIKE '%faktur%';

-- ZADANIE 16
SELECT LPAD(id_klienta, 6, '0') AS numer_klienta,
imie, nazwisko
FROM klienci
WHERE id_klienta BETWEEN 1 AND 12;

-- ZADANIE 17
SELECT id_klienta,
CONCAT(UPPER(LEFT(imie, 1)), '.', UPPER(LEFT(nazwisko, 1)), '.') AS inicjaly,
UPPER(LEFT(miasto, 3)) AS miasto
FROM klienci
WHERE id_klienta BETWEEN 1 AND 10;

-- ZADANIE 18
SELECT imie, nazwisko,
CONCAT_WS(', ', kod_pocztowy, miasto) AS adres
FROM klienci
WHERE nazwisko LIKE '%ska'
AND miasto = 'Warszawa';

-- ZADANIE 19
SELECT nazwa, cena_netto,
ROUND(cena_netto * 1.23, 2) AS cena_brutto,
ROUND(cena_netto * 0.23, 2) AS VAT
FROM produkty
ORDER BY cena_netto
LIMIT 15;

-- ZADANIE 20
SELECT nazwa,
CEIL(cena_netto * 1.23) AS cena_brutto_ceil,
FLOOR(cena_netto * 1.23) AS cena_brutto_floor
FROM produkty
ORDER BY cena_netto DESC
LIMIT 15;

-- ZADANIE 21
SELECT id_pozycji, id_zamowienia, ilosc,
cena_jednostkowa, rabat_proc,
ROUND(ilosc * cena_jednostkowa * (1 - rabat_proc / 100), 2) AS wartosc_po_rabacie
FROM pozycje_zamowien
WHERE id_zamowienia = 100;

-- ZADANIE 22
SELECT pz.id_pozycji, p.nazwa,
pz.cena_jednostkowa, p.cena_netto,
ABS(pz.cena_jednostkowa - p.cena_netto) AS roznica
FROM pozycje_zamowien pz
JOIN produkty p ON p.id_produktu = pz.id_produktu
ORDER BY roznica DESC
LIMIT 10;

-- ZADANIE 23
SELECT nazwa,
ROUND(cena_netto * 1.23 / 12, 2) AS rata_miesieczna
FROM produkty
WHERE cena_netto > 1000
ORDER BY rata_miesieczna DESC;

-- ZADANIE 24
SELECT imie, nazwisko, pensja,
pensja * 12 AS pensja_roczna,
ROUND(pensja * 1.07) AS pensja_po_podwyzce,
MOD(pensja, 1000) AS reszta
FROM pracownicy;

-- ZADANIE 25
SELECT nazwa,
ROUND(SQRT(cena_netto), 2) AS pierwiastek,
POWER(cena_netto, 2) AS cena_do_kwadratu
FROM produkty
WHERE id_kategorii = 15;

-- ZADANIE 26
SELECT id_pozycji, id_zamowienia, ilosc,
cena_jednostkowa, rabat_proc,
ROUND(ilosc * cena_jednostkowa * rabat_proc / 100, 2) AS kwota_rabatu
FROM pozycje_zamowien
WHERE id_zamowienia BETWEEN 1 AND 200
AND rabat_proc > 0
ORDER BY kwota_rabatu DESC
LIMIT 15;

-- ZADANIE 27
SELECT YEAR(data_zamowienia) AS rok,
COUNT(*) AS liczba_zamowien
FROM zamowienia
GROUP BY YEAR(data_zamowienia)
ORDER BY rok;

-- ZADANIE 28
SELECT imie, nazwisko, data_urodzenia,
TIMESTAMPDIFF(YEAR, data_urodzenia, '2026-11-23') AS wiek
FROM klienci
WHERE TIMESTAMPDIFF(YEAR, data_urodzenia, '2026-11-23') > 65
ORDER BY wiek DESC;

-- ZADANIE 29
SELECT metoda_platnosci,
ROUND(AVG(DATEDIFF(data_wysylki, data_zamowienia)), 2) AS sredni_czas_wysylki
FROM zamowienia
WHERE data_wysylki IS NOT NULL
GROUP BY metoda_platnosci;

-- ZADANIE 30
SELECT id_zamowienia,
DATE_FORMAT(data_zamowienia, '%d.%m.%Y %H:%i') AS data_sformatowana,
status
FROM zamowienia
WHERE data_zamowienia >= '2026-11-01'
AND data_zamowienia < '2026-12-01'
ORDER BY data_zamowienia;

-- ZADANIE 31
SELECT
ELT(WEEKDAY(data_zamowienia) + 1,
'Poniedziałek', 'Wtorek', 'Środa', 'Czwartek',
'Piątek', 'Sobota', 'Niedziela') AS dzien_tygodnia,
COUNT(*) AS liczba_zamowien
FROM zamowienia
GROUP BY WEEKDAY(data_zamowienia)
ORDER BY WEEKDAY(data_zamowienia);

-- ZADANIE 32
SELECT COUNT(*) AS liczba_zamowien
FROM zamowienia
WHERE WEEKDAY(data_zamowienia) IN (5, 6)
AND TIME(data_zamowienia) > '20:00:00';

-- ZADANIE 33
SELECT id_zamowienia, data_dostarczenia,
DATE_ADD(data_dostarczenia, INTERVAL 14 DAY) AS termin_zwrotu
FROM zamowienia
WHERE data_dostarczenia >= '2026-10-01'
AND data_dostarczenia < '2026-11-01';

-- ZADANIE 34
SELECT YEAR(data_zamowienia) AS rok,
QUARTER(data_zamowienia) AS kwartal,
COUNT(*) AS liczba_zamowien
FROM zamowienia
GROUP BY YEAR(data_zamowienia), QUARTER(data_zamowienia)
ORDER BY rok, kwartal;

-- ZADANIE 35
SELECT id_klienta, imie, nazwisko, data_rejestracji
FROM klienci
WHERE DAY(data_rejestracji) = DAY(LAST_DAY(data_rejestracji));

-- ZADANIE 36
SELECT id_zamowienia, status, data_zamowienia,
TIMESTAMPDIFF(HOUR, data_zamowienia, '2026-11-23 12:00:00') AS godziny_oczekiwania
FROM zamowienia
WHERE status IN ('nowe', 'oplacone')
AND data_zamowienia < '2026-11-22 12:00:00'
ORDER BY godziny_oczekiwania DESC;

-- ZADANIE 37
SELECT id_pracownika, imie, nazwisko,
TIMESTAMPDIFF(YEAR, data_zatrudnienia, '2026-11-23') AS lata,
MOD(TIMESTAMPDIFF(MONTH, data_zatrudnienia, '2026-11-23'), 12) AS dodatkowe_miesiace
FROM pracownicy
ORDER BY TIMESTAMPDIFF(MONTH, data_zatrudnienia, '2026-11-23') DESC;

-- ZADANIE 38
SELECT imie, nazwisko,
DAY(data_urodzenia) AS dzien_urodzin,
YEAR(data_urodzenia) AS rok_urodzenia
FROM klienci
WHERE MONTH(data_urodzenia) = 11
ORDER BY dzien_urodzin;

-- ZADANIE 39
SELECT MONTH(data_zamowienia) AS miesiac, 
COUNT(*) AS liczba_zamowien 
FROM zamowienia 
WHERE data_zamowienia >= '2025-01-01' AND data_zamowienia < '2026-01-01' 
GROUP BY MONTH(data_zamowienia) ORDER BY data_zamowienia ASC;

-- ZADANIE 40
SELECT COUNT(*) AS liczba_produktow,
MIN(cena_netto) AS najnizsza_cena,
MAX(cena_netto) AS najwyzsza_cena,
ROUND(AVG(cena_netto), 2) AS srednia_cena,
SUM(stan_magazynowy) AS laczny_stan_magazynowy
FROM produkty;

-- ZADANIE 41
SELECT miasto, COUNT(*) AS liczba_klientow
FROM klienci
GROUP BY miasto
HAVING COUNT(*) >= 20
ORDER BY liczba_klientow DESC;

-- ZADANIE 42
SELECT z.status,
COUNT(DISTINCT z.id_zamowienia) AS liczba_zamowien,
ROUND(SUM(pz.ilosc * pz.cena_jednostkowa *
(1 - pz.rabat_proc / 100)), 2) AS wartosc_pozycji
FROM zamowienia z
JOIN pozycje_zamowien pz ON pz.id_zamowienia = z.id_zamowienia
GROUP BY z.status;

-- ZADANIE 43
SELECT COUNT(DISTINCT id_klienta) AS liczba_klientow
FROM zamowienia
WHERE data_zamowienia >= '2025-01-01'
AND data_zamowienia < '2026-01-01';

-- ZADANIE 44
SELECT d.id_dostawcy,
GROUP_CONCAT(DISTINCT p.marka ORDER BY p.marka SEPARATOR ', ') AS marki,
COUNT(p.id_produktu) AS liczba_produktow
FROM dostawcy d
LEFT JOIN produkty p ON p.id_dostawcy = d.id_dostawcy
GROUP BY d.id_dostawcy;

-- ZADANIE 45
SELECT id_klienta, COUNT(*) AS liczba_zamowien
FROM zamowienia
GROUP BY id_klienta
HAVING COUNT(*) >= 25
ORDER BY liczba_zamowien DESC;

-- ZADANIE 46
SELECT MONTH(z.data_zamowienia) AS miesiac,
ROUND(SUM(pz.ilosc * pz.cena_jednostkowa *
(1 - pz.rabat_proc / 100)), 2) AS sprzedaz
FROM zamowienia z
JOIN pozycje_zamowien pz ON pz.id_zamowienia = z.id_zamowienia
WHERE z.data_zamowienia >= '2026-01-01'
AND z.data_zamowienia < '2027-01-01'
AND z.status <> 'anulowane'
GROUP BY MONTH(z.data_zamowienia)
ORDER BY miesiac;

-- ZADANIE 47
SELECT COUNT(*) AS wszystkie_zamowienia,
COUNT(id_pracownika) AS zamowienia_z_pracownikiem,
COUNT(*) - COUNT(id_pracownika) AS zamowienia_online
FROM zamowienia;

-- ZADANIE 48
SELECT YEAR(data_zamowienia) AS rok,
status,
COUNT(*) AS liczba
FROM zamowienia
GROUP BY YEAR(data_zamowienia), status WITH ROLLUP;

-- ZADANIE 49
SELECT metoda_platnosci,
COUNT(*) AS liczba_zamowien,
ROUND(AVG(koszt_dostawy), 2) AS sredni_koszt_dostawy,
MAX(koszt_dostawy) AS maksymalny_koszt_dostawy
FROM zamowienia
GROUP BY metoda_platnosci
ORDER BY liczba_zamowien DESC;

-- ZADANIE 50
SELECT stanowisko,
COUNT(*) AS liczba_pracownikow,
ROUND(AVG(pensja), 2) AS srednia_pensja,
MIN(pensja) AS minimalna_pensja,
MAX(pensja) AS maksymalna_pensja
FROM pracownicy
GROUP BY stanowisko
HAVING COUNT(*) > 1;

-- ZADANIE 51
SELECT id_produktu, SUM(ilosc) AS sprzedane_sztuki
FROM pozycje_zamowien
GROUP BY id_produktu
ORDER BY sprzedane_sztuki DESC
LIMIT 10;

-- ZADANIE 52
SELECT p.nazwa AS produkt,
k.nazwa AS kategoria,
d.nazwa AS dostawca,
p.cena_netto
FROM produkty p
JOIN kategorie k ON k.id_kategorii = p.id_kategorii
JOIN dostawcy d ON d.id_dostawcy = p.id_dostawcy
ORDER BY k.nazwa, p.cena_netto DESC;

-- ZADANIE 53
SELECT k.id_klienta, k.imie, k.nazwisko, k.data_rejestracji
FROM klienci k
LEFT JOIN zamowienia z ON z.id_klienta = k.id_klienta
WHERE z.id_zamowienia IS NULL;

-- ZADANIE 54
SELECT p.kod_produktu, p.nazwa, p.data_dodania
FROM produkty p
LEFT JOIN pozycje_zamowien pz ON pz.id_produktu = p.id_produktu
WHERE pz.id_produktu IS NULL;

-- ZADANIE 55
SELECT p.id_pracownika, p.imie, p.nazwisko,
COALESCE(CONCAT(pr.imie, ' ', pr.nazwisko), 'brak') AS przelozony
FROM pracownicy p
LEFT JOIN pracownicy pr ON pr.id_pracownika = p.id_przelozonego;

-- ZADANIE 56
SELECT pod.nazwa AS podkategoria,
nadrz.nazwa AS kategoria_nadrzedna
FROM kategorie pod
JOIN kategorie nadrz ON nadrz.id_kategorii = pod.id_kategorii_nadrzednej
ORDER BY nadrz.nazwa, pod.nazwa;

-- ZADANIE 57
SELECT z.id_zamowienia, z.data_zamowienia,
CONCAT(k.imie, ' ', k.nazwisko) AS klient,
COALESCE(CONCAT(p.imie, ' ', p.nazwisko), 'sklep online') AS pracownik,
ROUND(SUM(pz.ilosc * pz.cena_jednostkowa *
(1 - pz.rabat_proc / 100)), 2) AS wartosc_zamowienia
FROM zamowienia z
JOIN klienci k ON k.id_klienta = z.id_klienta
LEFT JOIN pracownicy p ON p.id_pracownika = z.id_pracownika
JOIN pozycje_zamowien pz ON pz.id_zamowienia = z.id_zamowienia
WHERE z.id_zamowienia BETWEEN 1 AND 20
GROUP BY z.id_zamowienia, z.data_zamowienia,
k.imie, k.nazwisko, p.imie, p.nazwisko;

-- ZADANIE 58
SELECT k.imie, k.nazwisko, k.miasto,
ROUND(SUM(pz.ilosc * pz.cena_jednostkowa *
(1 - pz.rabat_proc / 100)), 2) AS suma_wydatkow
FROM klienci k
JOIN zamowienia z ON z.id_klienta = k.id_klienta
JOIN pozycje_zamowien pz ON pz.id_zamowienia = z.id_zamowienia
WHERE z.status <> 'anulowane'
GROUP BY k.id_klienta, k.imie, k.nazwisko, k.miasto
ORDER BY suma_wydatkow DESC
LIMIT 5;

-- ZADANIE 59
SELECT kn.nazwa AS kategoria_nadrzedna,
ROUND(SUM(pz.ilosc * pz.cena_jednostkowa *
(1 - pz.rabat_proc / 100)), 2) AS sprzedaz
FROM pozycje_zamowien pz
JOIN zamowienia z ON z.id_zamowienia = pz.id_zamowienia
JOIN produkty p ON p.id_produktu = pz.id_produktu
JOIN kategorie kp ON kp.id_kategorii = p.id_kategorii
JOIN kategorie kn ON kn.id_kategorii = kp.id_kategorii_nadrzednej
WHERE z.status <> 'anulowane'
GROUP BY kn.id_kategorii, kn.nazwa
ORDER BY sprzedaz DESC;

-- ZADANIE 60
SELECT p.imie, p.nazwisko, p.stanowisko
FROM pracownicy p
LEFT JOIN zamowienia z ON z.id_pracownika = p.id_pracownika
WHERE z.id_zamowienia IS NULL;

-- ZADANIE 61
SELECT p.imie, p.nazwisko,
COUNT(*) AS liczba_zamowien
FROM pracownicy p
JOIN zamowienia z ON z.id_pracownika = p.id_pracownika
WHERE z.status <> 'anulowane'
GROUP BY p.id_pracownika, p.imie, p.nazwisko
ORDER BY liczba_zamowien DESC;

-- ZADANIE 62
SELECT d.nazwa, d.kraj,
COALESCE(SUM(pz.ilosc), 0) AS sprzedane_sztuki
FROM dostawcy d
LEFT JOIN produkty p ON p.id_dostawcy = d.id_dostawcy
LEFT JOIN pozycje_zamowien pz ON pz.id_produktu = p.id_produktu
GROUP BY d.id_dostawcy, d.nazwa, d.kraj
ORDER BY sprzedane_sztuki DESC;

-- ZADANIE 63
SELECT z.id_zamowienia, z.data_zamowienia,
k.imie, k.nazwisko,
pz.ilosc, pz.cena_jednostkowa
FROM zamowienia z
JOIN klienci k ON k.id_klienta = z.id_klienta
JOIN pozycje_zamowien pz ON pz.id_zamowienia = z.id_zamowienia
JOIN produkty p ON p.id_produktu = pz.id_produktu
WHERE p.nazwa = 'Sony PlayStation 5'
ORDER BY z.data_zamowienia DESC
LIMIT 10;-- ZADANIE 1 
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
