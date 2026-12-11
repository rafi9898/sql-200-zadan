# SQL. 200 zadań z rozwiązaniami – baza ćwiczeniowa

To repozytorium zawiera bazę danych do książki **„SQL. 200 zadań z rozwiązaniami”** (autor: Rafał Podraza). Wszystkie zadania z książki rozwiązujesz na tej jednej bazie: to mały sklep internetowy z klientami, produktami, zamówieniami, płatnościami i pracownikami.

Dane są fikcyjne. Część z nich jest celowo „nieidealna”, tak jak w prawdziwych systemach: są klienci bez zamówień, anulowane zamówienia i brakujące wartości (NULL). To nie błąd, tylko materiał do ćwiczeń.

## Co jest w repozytorium

| Plik | Do czego służy |
|---|---|
| `sklep.sql` | skrypt, który tworzy tabele i wypełnia je danymi |
| `kontrola.sql` | zapytanie, którym sprawdzisz, czy baza wczytała się poprawnie |
| `erd.pdf`, `erd.png` | diagram bazy (tabele i powiązania między nimi) |

## Czego potrzebujesz

- **PostgreSQL 16 lub nowszy** ([postgresql.org/download](https://www.postgresql.org/download/))
- program do pisania zapytań: **pgAdmin** (instaluje się razem z PostgreSQL w wersji dla Windows) albo **DBeaver**

Jak zainstalować PostgreSQL i pgAdmin krok po kroku, opisuję w rozdziale 1 książki.

## Wczytanie bazy krok po kroku (pgAdmin)

1. Pobierz plik `sklep.sql` z tego repozytorium (przycisk **Code → Download ZIP** albo otwórz plik i kliknij **Download raw file**).
2. Uruchom pgAdmin i połącz się z serwerem PostgreSQL.
3. Kliknij prawym przyciskiem **Databases → Create → Database…**, wpisz nazwę `sklep` i zapisz.
4. Zaznacz nową bazę `sklep` i otwórz **Query Tool** (Tools → Query Tool).
5. Otwórz w nim plik `sklep.sql` (ikona folderu) i uruchom cały skrypt klawiszem **F5**.
6. Po kilku sekundach na dole pojawi się komunikat o poprawnym wykonaniu zapytania.

W DBeaverze robisz to samo: tworzysz bazę `sklep`, otwierasz w niej edytor SQL, wklejasz zawartość pliku i uruchamiasz cały skrypt (**Alt+X**).

Jeśli wolisz wiersz poleceń:

```
createdb -U postgres sklep
psql -U postgres -d sklep -f sklep.sql
```

## Sprawdzenie, czy wszystko działa

Uruchom w bazie `sklep` zapytanie z pliku `kontrola.sql`. Powinieneś zobaczyć dokładnie takie liczby:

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

Jeśli któraś liczba się nie zgadza, uruchom `sklep.sql` jeszcze raz.

## Jak przywrócić bazę do stanu początkowego

W rozdziałach o modyfikowaniu danych (INSERT, UPDATE, DELETE) i o zmianach struktury tabel będziesz zmieniać bazę. Żeby wrócić do punktu wyjścia, po prostu uruchom `sklep.sql` ponownie. Skrypt najpierw usuwa swoje tabele, a potem tworzy je od nowa z oryginalnymi danymi.

Uwaga: razem z tabelami znikną widoki, które na nich zbudujesz. Tabele, które utworzysz sam i które nie zależą od tabel bazy, zostaną.

## Tabele w bazie

| Tabela | Co przechowuje |
|---|---|
| `kategorie` | kategorie produktów, ułożone w drzewko (kategoria może mieć kategorię nadrzędną) |
| `dostawcy` | firmy, od których sklep kupuje towar |
| `produkty` | oferta sklepu: cena, cena zakupu, stan magazynowy, czy produkt jest aktywny |
| `klienci` | klienci sklepu z danymi kontaktowymi i datą rejestracji |
| `pracownicy` | pracownicy sklepu wraz z przełożonymi |
| `zamowienia` | zamówienia klientów: data, status, sposób i koszt dostawy |
| `pozycje_zamowien` | produkty w poszczególnych zamówieniach: ilość, cena, rabat |
| `platnosci` | płatności za zamówienia (karta, BLIK, przelew, pobranie) |
| `zwroty` | zwroty produktów z zamówień |
| `opinie` | oceny produktów wystawione przez klientów (1–5) |

Jak tabele łączą się ze sobą, zobaczysz na diagramie w pliku `erd.pdf`.

## Dla zaawansowanych: Docker

Jeśli masz Dockera i nie chcesz instalować PostgreSQL w systemie, możesz uruchomić serwer w kontenerze:

```
docker run --name sklep-db -e POSTGRES_PASSWORD=haslo -p 5432:5432 -d postgres:16
docker cp sklep.sql sklep-db:/sklep.sql
docker exec sklep-db createdb -U postgres sklep
docker exec sklep-db psql -U postgres -d sklep -f /sklep.sql
```

Potem łączysz się z pgAdmina lub DBeavera z serwerem `localhost`, port `5432`, użytkownik `postgres`, hasło `haslo`.

## Rozwiązania zadań

Treści zadań i rozwiązania znajdziesz w książce. To repozytorium zawiera tylko bazę danych.
