# Wallet Watch: Najczęstsze pytania

## Podstawy

### Czym jest Wallet Watch?
Wallet Watch to prywatny pulpit wydatków. Importujesz wyciągi bankowe, a aplikacja pokazuje, na co idą Twoje pieniądze: wydatki według kategorii, miesiąc po miesiącu i tydzień po tygodniu, w zestawieniu z dochodem. Możesz też śledzić budżety i cele oszczędnościowe.

### Czy potrzebuję konta lub subskrypcji?
Nie. Nie ma rejestracji, konta ani subskrypcji. Wallet Watch jest bezpłatny i działa w całości na Twoim telefonie.

### Czy łączy się z moim bankiem?
Nie. Wallet Watch nigdy nie łączy się z Twoim bankiem ani z niczym innym. Wyciągi pobierasz z banku samodzielnie i sam wybierasz, które zaimportować.

### Na jakich telefonach działa?
Na Androidzie 11 lub nowszym. Instaluje się go z pliku APK na stronie wydań projektu w serwisie GitHub, a kolejne wersje instalują się jako aktualizacje bez utraty danych.

### Co pokazują przykładowe dane?
Dopóki nie zaimportujesz własnych wyciągów, pulpit pokazuje zmyślone liczby, abyś zobaczył, jak wszystko działa. Przypomina o tym plakietka „Przykładowe dane” przy nagłówku każdej sekcji. Po zaimportowaniu własnych wyciągów Twoje dane zastępują przykładowe.

---

## Importowanie wyciągów

### Jakie pliki mogę zaimportować?
- **Wyciągi bankowe w PDF**, także chronione hasłem.
- **Pliki CSV** pobrane z banku.
- **Pliki Excel** (.xlsx) pobrane z banku. Starszy plik .xls trzeba najpierw zapisać jako .xlsx lub CSV.
- **Pliki OFX, QFX i QBO**, czyli pliki, które wiele banków udostępnia dla programów Quicken, QuickBooks lub Microsoft Money. Daty, kwoty oraz to, czy pieniądze wpłynęły, czy wypłynęły, są odczytywane z nich dokładnie.
- **Pliki QIF**, starszy format programu Quicken, który wiele banków wciąż udostępnia.

Jednorazowo możesz wybrać do 12 plików. Każdy plik może mieć do 20 MB.

### Jak zaimportować?
Stuknij **Importuj** u góry pulpitu i wybierz pliki. Na komputerze możesz też upuścić pliki w dowolnym miejscu strony. Dane CSV, OFX lub QIF możesz też wkleić do pola pod **Użyj własnych danych** i stuknąć **Wczytaj wklejone dane**.

### Czy mogę zobaczyć, co jest importowane, zanim zostanie zapisane?
Tak. Każdy import otwiera ekran przeglądu z listą znalezionych transakcji i nic nie jest zapisywane, dopóki tego nie potwierdzisz. Na tym ekranie możesz:
- odznaczyć każdą transakcję, której nie chcesz;
- poprawić źle odgadniętą kategorię;
- wybrać konto, do którego trafią transakcje;
- wybrać **Dodaj do moich danych** lub **Zastąp moje dane**.

### Co się dzieje z plikiem PDF chronionym hasłem?
Wallet Watch prosi o hasło. Wybierz **Otwórz**, aby odczytać plik, albo **Pomiń ten plik**, aby go pominąć i kontynuować z pozostałymi. Hasło służy wyłącznie do otwarcia pliku. Nigdy nie jest zapisywane.

### Czy mogę przerwać import w trakcie?
Tak. Zamknij okno „Odczytywanie wyciągów” albo użyj gestu wstecz na telefonie. Odczyt natychmiast się zatrzymuje i nic z tego importu nie zostaje zapisane.

### Co jeśli zaimportuję ten sam wyciąg dwa razy?
Wallet Watch rozpoznaje transakcje, które już są w Twoich danych, także te, którym zmieniłeś nazwę. Na ekranie przeglądu są one oznaczone i odznaczone, więc nic nie zostanie dodane dwukrotnie.

### Dlaczego niektórych plików PDF nie da się odczytać?
Wyciągi będące zeskanowanymi obrazami stron nie zawierają tekstu, który Wallet Watch mógłby odczytać. Zamiast tego pobierz wyciąg z banku jako plik PDF, CSV, Excel, OFX lub QIF.

### Co musi zawierać plik CSV lub Excel?
Każda transakcja potrzebuje daty, opisu i kwoty:
- kolumna sprzedawcy lub odbiorcy może zastąpić opis;
- kolumna obciążeń może zastąpić kwotę;
- jeśli plik ma kolumnę kategorii, Wallet Watch z niej korzysta; w przeciwnym razie odgaduje każdą kategorię z opisu;
- w pliku Excel odczytywany jest każdy arkusz z tymi kolumnami, a wiersze nad nazwami kolumn są pomijane.

### Jak liczony jest dochód?
Wpływy są dzielone na **Pensja** i **Dorywcze** albo na utworzone przez Ciebie kategorie dochodu. Niektóre wpływy nie są liczone jako dochód:
- **Przelewy i spłaty kart** są wyłączone z dochodu.
- **Zwroty** także nie są dochodem. Każdy zwrot zmniejsza wydatki w kategorii kupionej rzeczy.
- **Odsetki od oszczędności** są pomijane. Każdy import informuje, ile wypłat odsetek pominięto, abyś mógł dodać je samodzielnie, jeśli chcesz je liczyć.

### Czy mogę dodawać transakcje ręcznie?
Tak. W sekcji **Użyj własnych danych** opcja **Dodaj wydatek lub dochód** pozwala wpisać wydatek, dochód lub zwrot. Wybierasz datę, opis, kategorię i kwotę, a jeśli masz więcej niż jedno konto, także konto.

---

## Korzystanie z pulpitu

### Jak wybrać, które daty są pokazywane?
Użyj przycisków u góry: **30 dni**, **3 miesiące**, **6 miesięcy**, **12 miesięcy**, **Ten rok** lub **Wszystko**. Możesz też wpisać własną datę początkową i końcową. Każda sekcja pulpitu odpowiednio się zaktualizuje.

### Jak ukryć lub pokazać kategorie?
Stuknij przyciski kategorii u góry pulpitu. Ukryta kategoria jest pomijana na każdym wykresie i w każdej sumie, dopóki nie stukniesz jej ponownie.

### Co pokazuje każda sekcja?

**Największe wydatki**
Cztery kategorie, na które wydajesz najwięcej w wybranym okresie, każda z udziałem w wydatkach i kwotą tygodniową. Łączne wydatki, średnia miesięczna i tygodniowa oraz Twoja największa kategoria są przy sekcji **Miesięczne wydatki według kategorii**.

**Cele**
Twoje budżety wydatków i cele oszczędnościowe, każdy z postępem. Zobacz „Cele i budżety” poniżej.

**Miesięczne wydatki według kategorii**
Skumulowany wykres słupkowy dla każdego miesiąca:
- Najedź na miesiąc lub go stuknij, aby zobaczyć szczegóły.
- Stuknij kategorię nad wykresem, aby ją ukryć lub pokazać.
- Czerwona przerywana linia to Twój dochód. Przełącznik obok „Dochód” włącza lub wyłącza tę linię.

**Dochód**
Wpływy w zestawieniu ze wszystkimi wydatkami:
- cztery pola: dochód, wydano, zostaje oraz część dochodu, którą udało się zachować;
- wykres kołowy udziału każdego rodzaju dochodu (stuknij lub najedź na wycinek albo wiersz, aby go wyróżnić);
- **Pokaż wykres**: wykres dochodu miesiąc po miesiącu;
- **Pokaż transakcje**: Twoje wpływy, w których możesz zmienić kategorię każdej płatności albo utworzyć nową kategorię dochodu.

**Na co poszły pieniądze**
Udział każdej kategorii w wydatkach. Przełączaj widoki **Koło**, **Słupki** i **Mapa drzewa**, a stuknij kategorię, aby zobaczyć jej transakcje.

**Podsumowanie tygodniowe**
Wydatki tydzień po tygodniu z zaznaczonym przeciętnym tygodniem i dochodem. Pokazuje też średnie wydatki w każdym dniu tygodnia i to, ile zostaje co tydzień. Tygodnie trwają od poniedziałku do niedzieli.

**Tydzień po tygodniu**
Ostatnie pełne tygodnie (do ośmiu), każdy podzielony na kategorie i porównany z przeciętnym tygodniem:
- tygodnie powyżej średniej są pokazane na czerwono wraz z kwotą, o ile wydałeś więcej;
- tygodnie poniżej średniej są pokazane na zielono wraz z kwotą, o ile wydałeś mniej.

**Transakcje**
Każda transakcja z wybranego okresu. Możesz:
- szukać w opisach;
- filtrować według kategorii;
- zmienić kategorię dowolnej transakcji;
- zmienić nazwę transakcji (zobacz niżej).

### Czy mogę zmienić nazwę transakcji?
Tak. Zmień nazwę jednej transakcji albo zaznacz **Zmień też nazwę podobnych transakcji**, aby zmienić nazwę każdej transakcji, której opis zawiera wybrany tekst. Na przykład możesz jednym krokiem zmienić nazwę wszystkich doładowań karty miejskiej.

---

## Kategorie

### Jakie kategorie są dostępne od początku?
**Wydatki:** Jedzenie, Transport, Rozrywka, Subskrypcje, Zakupy, Rachunki, Zdrowie, Mieszkanie, Oszczędności, Inwestycje, Pożyczki, Karty kredytowe i Inne.
**Dochód:** Pensja i Dorywcze.

### Czy mogę tworzyć własne kategorie?
Tak. Możesz utworzyć do 30 kategorii, każdą z własną nazwą, ikoną i kolorem. Przy tworzeniu wybierasz, czy dotyczy **wydatków**, czy **dochodu**. Kategorię możesz dodać w każdym z tych miejsc:
- **Ustawienia → Twoje kategorie → Dodaj kategorię**;
- link **Dodaj własną kategorię** pod sekcją Na co poszły pieniądze;
- link **Dodaj kategorię dochodu** nad listą wpływów;
- **Nowa kategoria dochodu…** na końcu listy kategorii wpływu. Przenosi ona ten wpływ do nowej kategorii.

Twoje kategorie pojawiają się na każdym wykresie, liście i w każdym eksporcie tak samo jak wbudowane.

### Co się stanie, jeśli usunę jedną z moich kategorii?
- Jej wydatki trafią do **Inne**.
- Jej wpływy trafią do **Dorywcze**.

Przed usunięciem zobaczysz, ile transakcji zostanie przeniesionych.

---

## Cele i budżety

### Jakie cele mogę ustawić?
Stuknij **Ustaw cel**, aby dodać jeden z rodzajów:
- **Budżet wydatków:** limit tygodniowy, miesięczny lub roczny dla kategorii, jeden budżet na kategorię. Jest sprawdzany względem tygodnia, miesiąca lub roku, w którym wypada koniec wybranego okresu.
- **Cel oszczędnościowy:** nazwana kwota docelowa z datą początkową i opcjonalną datą końcową. Możesz mieć do trzech takich celów. Liczą się do nich pieniądze odłożone na oszczędności między tymi datami. Jeśli masz więcej niż jeden cel oszczędnościowy, najstarszy wypełnia się jako pierwszy.

Cienka linia na pasku postępu każdego celu pokazuje, gdzie byłbyś przy równym tempie. Cel możesz w każdej chwili edytować lub usunąć.

---

## Konta

### Czy mogę oddzielić różne konta bankowe?
Tak. Możesz mieć do 12 kont:
- dodaj konto przyciskiem **+** u góry;
- przy imporcie wybierz konto, aby jego wyciągi pozostały przy nim;
- nadaj każdemu kontu nazwę w Ustawieniach.

### Czy mogę zobaczyć wszystkie konta razem?
Tak. **Połącz konta** pokazuje je jako jedno, a **Rozdziel konta** ponownie je rozdziela. Możesz też pokazać lub ukryć każde konto. Jeśli konta są w różnych walutach, przy łączeniu pojawi się prośba o kurs wymiany dla każdego z nich, a wszystko zostanie pokazane w jednej walucie według tych kursów. To, co zapisano na każdym koncie, się nie zmienia, a **Zmień kursy** pozwala zaktualizować kursy. Aby zobaczyć konto w innej walucie, użyj przycisku z dwiema monetami i strzałkami obok jego nazwy (**Kopia w innej walucie**): wybierz walutę, wpisz kurs, a powstanie kopia konta z przeliczonymi wszystkimi kwotami. Oryginalne konto pozostaje bez zmian.

### Co się stanie, jeśli usunę konto?
Jego transakcje zostaną usunięte razem z nim. Najpierw zostaniesz poproszony o potwierdzenie.

---

## Dostosuj aplikację (Ustawienia)

### Co mogę zmienić w Ustawieniach?
Otwórz Ustawienia przyciskiem z kołem zębatym w menu (trzy kropki) u góry pulpitu.

| Ustawienie | Co możesz zmienić |
|---|---|
| **Język** | Dowolny język aplikacji, każdy pokazany we własnym języku z flagą, albo **Automatycznie**, aby był zgodny z telefonem. Języki pisane od prawej do lewej, takie jak arabski, mają układ od prawej do lewej. Daty i kwoty są zgodne z językiem. |
| **Motyw kolorów** | **Noc** (ciemne śliwkowe tło z jaskrawymi kolorami) lub **Dzień** (łagodne jasne tło, czytelne w świetle dziennym). |
| **Rozmiar interfejsu** | Tekst, wykresy i przyciski w rozmiarze Mały, Domyślny, Duży lub Bardzo duży. |
| **Układ pulpitu** | Przesuwaj sekcje w górę lub w dół, ukrywaj nieużywane albo wybierz **Przywróć kolejność**. Sekcje możesz też porządkować bezpośrednio na pulpicie przyciskiem **Uporządkuj sekcje**. |
| **Znaczniki kategorii** | Pokazuj kategorie jako kolory, ikony lub jedno i drugie na przyciskach, w legendach, podpowiedziach i na liście transakcji. Wykresy zawsze używają kolorów. |
| **Twoje kategorie** | Dodawaj, edytuj lub usuwaj własne kategorie. |
| **Kolory kategorii** | Nadaj dowolnej kategorii nowy kolor z próbek, koła kolorów lub kodu koloru. Zmiana obowiązuje wszędzie, w obu motywach. Otrzymasz ostrzeżenie, jeśli dwie kategorie staną się trudne do odróżnienia. **Przywróć wszystkie kolory** przywraca kolory domyślne. |
| **Konta** | Zmieniaj nazwy kont lub je usuwaj. |
| **Logo aplikacji** | Cztery loga: Czujny portfel, Pokrętło pieniędzy, Puls WW i Soczewka wydatków. Na telefonie wybrane logo jest też ikoną na ekranie głównym. Każde jest dostępne w kolorze i w wersji monochromatycznej. Ikona na ekranie głównym zmienia się, gdy wyjdziesz z aplikacji. |
| **Blokada aplikacji** | Sposób odblokowywania aplikacji (zobacz „Bezpieczeństwo” poniżej). |
| **Twoje dane** | **Usuń wszystkie moje dane** (zobacz niżej). |
| **Zresetuj aplikację** | Przywraca domyślne ustawienia i usuwa dodane przez Ciebie kategorie (ich zawartość trafia do kategorii wbudowanych). Transakcje, konta i cele zostają. |

Można używać dowolnej waluty świata. Import ustawia ją, gdy plik wskazuje swoją walutę (plik OFX, kolumna waluty, waluta w nazwie kolumny lub formacie liczb albo symbole takie jak € czy ₹ obok kwot). Możesz też wybrać **Waluta** w sekcji **Użyj własnych danych** na pulpicie. Jeśli import zawiera wyciągi w więcej niż jednej walucie albo w walucie innej niż Twoje dane, ekran przeglądu zaproponuje przeliczenie: wybierz walutę docelową i wpisz kurs dla każdej pozostałej, na przykład kurs zastosowany przez bank. Kursy nie są wyszukiwane w internecie. Przeliczenie danych na nową walutę przelicza też budżety i cele, a ostatnio użyty kurs zostanie zaproponowany następnym razem. Jeśli wybierzesz **Nie przeliczaj**, kwoty w każdej innej walucie trafią na osobne konto w tej walucie, więc różne waluty nigdy nie są sumowane razem. Budżety i cele pozostają w Twojej walucie głównej.

### Dlaczego kolory kategorii są takie, a nie inne?
Kolory domyślne wybrano za pomocą wyszukiwania komputerowego tak, aby każda kategoria wyglądała możliwie odmiennie od pozostałych, w obu motywach. Uwzględniono przy tym osoby z daltonizmem czerwono-zielonym. Kategorie mają też ikony i nazwy, więc nigdy nie musisz polegać wyłącznie na kolorze.

---

## Eksport

### Czy mogę wyeksportować dane z Wallet Watch?
Tak. Stuknij **Udostępnij lub eksportuj** i wybierz:
- **Co uwzględnić:** transakcje, wykresy i cele;
- **Format:** raport PDF, obraz (PNG), plik CSV, skoroszyt Excel lub arkusz OpenDocument.

Na telefonie Android zapyta, gdzie zapisać plik. Aby od razu wysłać go do innej aplikacji, np. poczty lub komunikatora, stuknij **Udostępnij w aplikacji**.

### Czy wyeksportowane pliki są chronione?
**Nie.** Wyeksportowany plik jest zwykłym plikiem, gdziekolwiek go zapiszesz. Nie jest zaszyfrowany i nie obejmuje go blokada aplikacji. Traktuj go jak papierowy wyciąg bankowy: przechowuj w bezpiecznym miejscu i usuń, gdy nie będzie już potrzebny. To samo dotyczy udostępnionego pliku: aplikacja, której go udostępnisz, dostaje zwykłą kopię.

---

## Przechowywanie danych i prywatność

### Gdzie przechowywane są moje dane?
Wyłącznie na Twoim telefonie, w prywatnej pamięci Wallet Watch, której inne aplikacje nie mogą odczytać. Wallet Watch nie ma serwerów i nic nigdy nie jest przesyłane.

### Czy Wallet Watch może gdzieś wysłać moje dane?
Nie. Aplikacja nie ma uprawnienia Androida do internetu, więc sam Android blokuje każde połączenie, które aplikacja próbowałaby nawiązać. Dodatkowo polityka bezpieczeństwa strony wewnątrz aplikacji również blokuje żądania sieciowe. Aplikacja używa czcionki telefonu, a czytnik PDF i flagi języków są w nią wbudowane, więc podczas korzystania nic nie jest pobierane.

### Czy moje dane trafiają do kopii zapasowych telefonu?
Nie. Kopia zapasowa w chmurze i przenoszenie danych między telefonami są dla Wallet Watch wyłączone, więc Twoje dane nie mogą opuścić telefonu w kopii zapasowej.

**Pamiętaj:** ponieważ nie ma kopii zapasowej, Twoje dane nie są nigdzie kopiowane. Jeśli zgubisz telefon lub go zresetujesz, dane przepadną. Jeśli chcesz mieć kopię, wyeksportuj je i przechowuj w bezpiecznym miejscu (zobacz „Czy wyeksportowane pliki są chronione?”).

### Jakie dane przechowuje Wallet Watch?
- **Zaimportowane dane:** Twoje transakcje, konta, kategorie, budżety i cele.
- **Ustawienia wyglądu:** język, motyw, rozmiar, układ, znaczniki i kolory.

Jedne i drugie są przechowywane w postaci zaszyfrowanej (zobacz następną sekcję).

Same pliki wyciągów nie są przechowywane. Wallet Watch odczytuje z nich transakcje, a oryginalne pliki pozostają tam, skąd je wybrałeś.

### Czy Wallet Watch zbiera dane analityczne lub wyświetla reklamy?
Nie. Nie ma śledzenia, analityki, reklam ani raportowania awarii.

---

## Szyfrowanie

### Czy moje dane są szyfrowane?
Tak. Wszystko, co zapisuje Wallet Watch, jest szyfrowane przed zapisaniem w pamięci: Twoje transakcje, konta, kategorie, budżety, cele i ustawienia.

### Jak są szyfrowane?
- **Szyfr:** AES-256-GCM, powszechnie stosowany standard. AES-256 zachowuje dane w tajemnicy. GCM wykrywa też, czy zapisany plik został zmodyfikowany, więc zmienione dane są odrzucane zamiast wczytywane.
- **Klucz:** losowy 256-bitowy klucz danych, tworzony na Twoim telefonie podczas konfigurowania blokady aplikacji.
  - Nigdy nie jest zapisywany w czystej postaci. Pozostaje zamknięty Twoim kodem lub wzorem oraz blokadą ekranu telefonu i jest w pamięci tylko wtedy, gdy aplikacja jest odblokowana.
  - Te zabezpieczenia korzystają z kluczy przechowywanych w magazynie kluczy Androida (Android Keystore), który w większości telefonów działa na bezpiecznym sprzęcie, oddzielonym od reszty systemu.
  - Blokada kodem działa tylko wtedy, gdy telefon jest odblokowany. Gdy telefon jest zablokowany, danych nie da się odszyfrować, nawet Wallet Watch.
- **Nowa losowość przy każdym zapisie:** każdy zapis jest szyfrowany z nową wartością losową, więc dwukrotne zapisanie tych samych danych nigdy nie daje tego samego zaszyfrowanego pliku.

### Jeśli ktoś skopiuje pliki z mojego telefonu, czy odczyta moje dane?
Nie. Zdobyłaby tylko zaszyfrowane dane. Bez Twojego kodu, wzoru lub blokady ekranu i bez kluczy, których nie da się wyjąć z magazynu kluczy telefonu, nie da się ich odszyfrować.

### Czy mój kod lub wzór do aplikacji jest przechowywany?
Nigdy. Zamiast tego to on zamyka klucz danych:
- kod lub wzór najpierw przechodzi przez PBKDF2-SHA256 z losową solą, dostrojone tak, by każda próba trwała na Twoim telefonie około 0,7 sekundy, co spowalnia zgadywanie;
- następnie wynik jest pieczętowany za pomocą HMAC-SHA256 drugim kluczem, który znajduje się w Android Keystore i nie może zostać wyeksportowany.

Klucz danych jest zamykany tym wynikiem. Zgadywać można więc tylko na Twoim telefonie, jedną powolną próbą naraz, a bez właściwego kodu lub wzoru klucza danych nie da się odzyskać, nawet mając pełną kontrolę nad telefonem.

### Jak zabezpieczone jest odblokowywanie odciskiem palca lub twarzą?
Bezpieczny sprzęt telefonu sam sprawdza odcisk palca, twarz lub blokadę ekranu i dopiero wtedy wydaje klucz, który otwiera Twoje dane, więc podrobienie komunikatu „sukces” na zmodyfikowanym telefonie nie wystarczy. Telefon ogranicza też powtarzane błędne próby. Jeśli odblokowujesz odciskiem palca i usuniesz blokadę ekranu telefonu, Android usunie ten klucz i danych nie da się już otworzyć.

### Co dzieje się z szyfrowaniem, gdy usuwam dane?
Usuwanie danych ma dwa etapy:
1. Każda kopia zaszyfrowanych plików jest nadpisywana losowymi bajtami, a następnie usuwana.
2. Klucz danych zostaje zastąpiony nowym.

Pamięć telefonu czasem zachowuje stare fragmenty nawet po nadpisaniu pliku. Jednak gdy klucza już nie ma, żadnego pozostałego fragmentu nie da się nigdy odszyfrować. Jeśli zdecydujesz się zachować ustawienia, zostaną zapisane ponownie pod zupełnie nowym kluczem.

---

## Bezpieczeństwo

### Jak zablokować aplikację?
Wallet Watch zawsze uruchamia się zablokowany. Przy pierwszym użyciu wybierasz sposób odblokowywania:
- **odcisk palca lub twarz**, z blokadą ekranu telefonu jako zapasem;
- **kod** tylko dla Wallet Watch, od 6 do 8 cyfr (proste kody, takie jak 123456, nie są akceptowane);
- **wzór** tylko dla Wallet Watch, łączący co najmniej 6 punktów.

Możesz to później zmienić w **Ustawienia → Blokada aplikacji**. Najpierw zostaniesz poproszony o potwierdzenie tożsamości.

### Kiedy aplikacja ponownie się blokuje?
Gdy tylko ją opuścisz: przełączysz aplikację, przejdziesz do ekranu głównego lub wyłączysz ekran. Pozostaje odblokowana przez krótką chwilę, gdy wybierasz pliki do importu lub miejsce zapisu eksportu. To samo dotyczy czasu, gdy lista udostępniania jest otwarta. Gdy użyjesz przycisku wstecz na pulpicie, zostaniesz zapytany, czy chcesz **Wyjdź** z aplikacji, czy **Zablokuj**, co pozostawia ją otwartą za blokadą.

### Co jeśli ktoś będzie zgadywał mój kod lub wzór?
Po 5 błędnych próbach każda kolejna błędna próba wymusza odczekanie. Pierwsze oczekiwanie trwa 30 sekund, a każde następne jest dwa razy dłuższe, do około 32 minut. Zmiana zegara telefonu nie skraca oczekiwania. Każda próba wymaga też celowo dodatkowej pracy, więc zgadywanie pozostaje powolne nawet dla kogoś, kto obejdzie oczekiwanie.

### Zapomniałem kodu lub wzoru. Co teraz?
Stuknij **Nie pamiętasz kodu?** lub **Nie pamiętasz wzoru?** na ekranie blokady:
- **Jeśli telefon ma blokadę ekranu:** potwierdź tożsamość za jej pomocą, a następnie wybierz nowy sposób odblokowywania. Twoje dane pozostają.
- **Jeśli telefon nie ma blokady ekranu:** jedynym sposobem na ponowne wejście jest wymazanie danych o wydatkach i rozpoczęcie od nowa. Tego nie można cofnąć.

### Czy ktoś może zrobić zrzut ekranu moich finansów?
Nie. Zrzuty i nagrywanie ekranu są w Wallet Watch zablokowane, a w widoku ostatnich aplikacji aplikacja wygląda na pustą. Gdy Wallet Watch jest otwarty, ukrywa też pływające okna innych aplikacji, więc nie da się ich narysować na nim, aby nakłonić Cię do stuknięcia czegoś.

### Czy inne aplikacje lub strony internetowe mogą dostać się do Wallet Watch?
Nie. Wewnątrz aplikacji może działać tylko wbudowana strona Wallet Watch. Linki do innych stron i dostęp do innych plików są zablokowane. Pliki wybrane do importu odczytuje wyłącznie kod samej aplikacji.

### Jak usunąć wszystko?
Przejdź do **Ustawienia → Twoje dane → Usuń wszystkie moje dane**. To trwale i bezpiecznie usuwa Twoje transakcje, konta, kategorie i cele, jak opisano w „Co dzieje się z szyfrowaniem, gdy usuwam dane?”. Możesz też zaznaczyć **Przywróć też moje ustawienia**, aby wyczyścić również motyw, rozmiar, układ, znaczniki i kolory kategorii. Tego nie można cofnąć.

Odinstalowanie Wallet Watch również usuwa wszystkie jego dane i klucze.

---

## Wersja internetowa

### Czy jest wersja działająca w przeglądarce?
Wallet Watch powstał jako strona internetowa i ta wersja nadal działa w przeglądarce. Nie obowiązują w niej jednak zabezpieczenia aplikacji na telefon:
- brak blokady aplikacji;
- brak szyfrowania Keystore;
- brak blokady zrzutów ekranu.

W przeglądarce Twoje dane pozostają we własnej pamięci tej przeglądarki na komputerze i nigdzie nie są wysyłane, ale nie są zaszyfrowane. Do prawdziwych danych finansowych używaj aplikacji na Androida.

---

## Pomoc

### Gdzie zobaczę, co zmieniło się w każdej wersji?
Numer wersji znajduje się na dole Ustawień. Dziennik zmian (changelog) na stronie projektu w serwisie GitHub zawiera każdą zmianę w każdej wersji.

### Czy kod źródłowy Wallet Watch jest publiczny?
Tak. Pełny kod źródłowy jest dostępny w serwisie GitHub na licencji PolyForm Noncommercial License 1.0.0. Możesz go swobodnie używać, modyfikować i udostępniać do użytku osobistego, badań i innych celów niekomercyjnych, ale nie wolno go sprzedawać ani w żaden inny sposób na nim zarabiać. Aplikacja korzysta z dwóch bibliotek zewnętrznych, obie są w nią wbudowane i zachowują własne licencje: pdf.js od Mozilli do odczytu plików PDF (Apache License 2.0) oraz flag-icons do flag języków (MIT License).
