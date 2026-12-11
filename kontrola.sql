-- Zapytanie kontrolne: liczba wierszy w tabelach bazy „sklep”
SELECT 'kategorie' AS tabela, COUNT(*) AS liczba_wierszy FROM kategorie
UNION ALL SELECT 'dostawcy', COUNT(*) FROM dostawcy
UNION ALL SELECT 'produkty', COUNT(*) FROM produkty
UNION ALL SELECT 'klienci', COUNT(*) FROM klienci
UNION ALL SELECT 'pracownicy', COUNT(*) FROM pracownicy
UNION ALL SELECT 'zamowienia', COUNT(*) FROM zamowienia
UNION ALL SELECT 'pozycje_zamowien', COUNT(*) FROM pozycje_zamowien
UNION ALL SELECT 'platnosci', COUNT(*) FROM platnosci
UNION ALL SELECT 'zwroty', COUNT(*) FROM zwroty
UNION ALL SELECT 'opinie', COUNT(*) FROM opinie;
