# Baza ćwiczeniowa „sklep” – notatki dla autora

Plik do pobrania przez kursanta: `sklep.sql` (ok. 155 KB, PostgreSQL 16, sprawdzony dwukrotnym uruchomieniem pod rząd).
Skrypt działa w jednej transakcji: usuwa 10 tabel bazy (jeśli istnieją) i tworzy je od nowa. Ponowne uruchomienie przywraca bazę do stanu wyjściowego. Tabele i widoki, które kursant założy sam, zostają, chyba że zależą od tabel bazy (te znikną razem z nimi przez CASCADE).

Nazwy tabel i kolumn: polskie bez ogonków. Wartości tekstowe w danych (statusy, nazwy, miasta) są z polskimi znakami, np. `'wysłane'`, `'opłacone'`, `'odbiór osobisty'`.

## Zapytanie kontrolne (do rozdziału 1)

Treść w pliku `kontrola.sql`. Oczekiwany wynik:

| tabela | liczba_wierszy |
|---|---|
| kategorie | 16 |
| dostawcy | 9 |
| produkty | 60 |
| klienci | 120 |
| pracownicy | 15 |
| zamowienia | 520 |
| pozycje_zamowien | 1091 |
| platnosci | 520 |
| zwroty | 30 |
| opinie | 150 |

## Tabele w skrócie

- **kategorie** – drzewko w 3 poziomach (np. Elektronika > Akcesoria komputerowe > Słuchawki), kolumna `id_kategorii_nadrzednej`.
- **dostawcy** – 8 polskich i zagranicznych, plus jeden bez produktów.
- **produkty** – `cena` (sprzedaży) i `cena_zakupu` (marża), `stan_magazynowy`, `data_dodania`, `aktywny`.
- **klienci** – dane kontaktowe, miasto, kod pocztowy, data urodzenia, data rejestracji.
- **pracownicy** – 5 poziomów hierarchii (`id_przelozonego`), jeden zwolniony (`data_zwolnienia`), jeden bez pensji (stażystka).
- **zamowienia** – `data_zamowienia` to TIMESTAMP (są godziny), `status`: nowe, opłacone, wysłane, dostarczone, anulowane; `sposob_dostawy`: kurier, paczkomat, poczta, odbiór osobisty. Dostawa darmowa od 300 zł.
- **pozycje_zamowien** – klucz złożony (zamówienie + produkt), `cena_jednostkowa` z chwili zakupu (w 2023 część jest niższa o 5% niż obecna cena), `rabat` w procentach. Wartość pozycji: `ilosc * cena_jednostkowa * (1 - rabat / 100)`, zaokrąglone do groszy.
- **platnosci** – metody: karta, BLIK, przelew, pobranie; statusy: zrealizowana, odrzucona, zwrócona. Kwota płatności = wartość pozycji + koszt dostawy.
- **zwroty** – klucz obcy złożony do `pozycje_zamowien`.
- **opinie** – ocena 1–5, jeden klient ocenia produkt najwyżej raz, opinie tylko do faktycznie kupionych produktów.

Zamówienia od 6.01.2023 do 30.12.2025: 117 w 2023, 169 w 2024, 234 w 2025, wyraźnie więcej w listopadzie i grudniu.

## Celowo „brudne” dane (pod konkretne zadania)

- 14 klientów bez żadnego zamówienia (LEFT JOIN, NOT EXISTS).
- 6 produktów nigdy nie kupionych: id 9, 25, 37, 46, 58, 60. 11 produktów bez opinii.
- Kategoria bez produktów: „Książki dla dzieci”. Dostawca bez produktów: Baltic Trade (id 9). 4 produkty bez dostawcy (id 15, 25, 32, 58) – razem dają ładny przykład FULL OUTER JOIN.
- 3 produkty nieaktywne (id 5, 8, 15), 10 produktów ze stanem 0.
- 41 zamówień anulowanych; część z płatnością zwróconą, część odrzuconą, część bez płatności.
- 21 zamówień bez płatności (nowe, część anulowanych, pobranie jeszcze nie odebrane) i 21 zamówień z więcej niż jedną płatnością (pierwsza odrzucona, druga zrealizowana).
- 95 zamówień bez przypisanego pracownika (`id_pracownika` NULL).
- NULL-e: telefon (19 klientów), data urodzenia (20), miasto i kod pocztowy (klient 102), e-mail i telefon dostawców, komentarz w opinii (43), powód zwrotu (4), pensja (1), data wysyłki.
- E-maile do czyszczenia funkcjami tekstowymi: klient 23 (wielkie litery), 56 (spacje na początku i końcu), 71 (wielka pierwsza litera). Klient 95 ma miasto „warszawa” małą literą (pułapka przy GROUP BY miasto).
- Imiennicy: 6 par klientów o tym samym imieniu i nazwisku (m.in. dwóch Janów Kowalskich) – do zadań z GROUP BY … HAVING i do pokazania, że nie wolno łączyć po nazwisku.
- Niespójności do zadań przekrojowych: zamówienia 105 i 106 mają status „dostarczone”, ale brak daty wysyłki; zamówienia 353 i 387 wiszą w statusie „nowe” od miesięcy; zamówienie 180 jest opłacone kwotą o 50 zł niższą niż jego wartość.

## Pliki

- `sklep.sql` – skrypt dla kursanta
- `kontrola.sql` – zapytanie kontrolne
- `erd.png` (300 dpi, skala szarości), `erd.pdf` i `erd.svg` (wektorowo, dla wydawnictwa) – diagram do rozdziału 1
- `zrodla/` – generator danych i diagramu (gdyby trzeba było coś zmienić i wygenerować bazę od nowa)
