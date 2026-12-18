# Wallet Watch: Časté dotazy

## Základy

### Co je Wallet Watch?
Wallet Watch je soukromý přehled výdajů. Importujete bankovní výpisy a aplikace vám ukáže, kam jdou vaše peníze: výdaje podle kategorií, měsíc po měsíci a týden po týdnu, ve srovnání s vaším příjmem. Můžete také sledovat rozpočty a cíle spoření.

### Potřebuji účet nebo předplatné?
Ne. Není žádná registrace, uživatelský účet ani předplatné. Wallet Watch je zdarma a běží celý ve vašem telefonu.

### Připojuje se k mé bance?
Ne. Wallet Watch se nikdy nepřipojuje k vaší bance ani k ničemu jinému. Výpisy si z banky stahujete sami a sami vybíráte, které importujete.

### Na jakých telefonech funguje?
Na Androidu 11 nebo novějším. Instaluje se ze souboru APK na stránce vydání projektu na GitHubu a další verze se instalují jako aktualizace bez ztráty dat.

### Co ukazují ukázková data?
Dokud neimportujete vlastní výpisy, přehled zobrazuje smyšlená čísla, abyste viděli, jak vše funguje. Připomíná to štítek „Ukázková data“ u nadpisu každé sekce. Jakmile importujete vlastní výpisy, vaše data ukázková data nahradí.

---

## Import výpisů

### Jaké soubory mohu importovat?
- **Bankovní výpisy v PDF**, i ty chráněné heslem.
- **Soubory CSV** stažené z banky.
- **Soubory Excel** (.xlsx) stažené z banky. Starší soubor .xls je třeba nejprve uložit jako .xlsx nebo CSV.
- **Soubory OFX, QFX a QBO**, tedy soubory, které mnoho bank nabízí pro Quicken, QuickBooks nebo Microsoft Money. Data, částky a to, zda peníze přišly, nebo odešly, se z nich čtou přesně.
- **Soubory QIF**, starší formát Quickenu, který mnoho bank stále nabízí.

Najednou můžete vybrat až 12 souborů. Každý soubor může mít až 20 MB.

### Jak importovat?
Klepněte na **Importovat** v horní části přehledu a vyberte soubory. Na počítači můžete soubory také přetáhnout kamkoli na stránku. Data CSV, OFX nebo QIF můžete také vložit do pole pod **Použít vlastní data** a klepnout na **Načíst vložená data**.

### Mohu vidět, co se importuje, než se to uloží?
Ano. Každý import otevře kontrolní obrazovku se seznamem nalezených transakcí a nic se neuloží, dokud to nepotvrdíte. Na této obrazovce můžete:
- zrušit výběr kterékoli transakce, kterou nechcete;
- opravit špatně odhadnutou kategorii;
- vybrat účet, na který transakce půjdou;
- zvolit **Přidat k mým datům** nebo **Nahradit moje data**.

### Co se stane s PDF chráněným heslem?
Wallet Watch se zeptá na heslo. Zvolte **Otevřít** pro načtení souboru, nebo **Přeskočit soubor** pro jeho přeskočení a pokračování s ostatními. Heslo slouží jen k otevření souboru. Nikdy se neukládá.

### Mohu import zastavit v průběhu?
Ano. Zavřete okno „Čtení výpisů“ nebo použijte gesto zpět na telefonu. Čtení se okamžitě zastaví a nic z tohoto importu se neuloží.

### Co když importuji stejný výpis dvakrát?
Wallet Watch rozpozná transakce, které už ve vašich datech jsou, i ty, které jste přejmenovali. Na kontrolní obrazovce jsou označené a nevybrané, takže se nic nepřidá dvakrát.

### Proč nejdou některá PDF přečíst?
Výpisy, které jsou naskenovanými obrázky stránek, neobsahují text, který by Wallet Watch mohl přečíst. Místo toho si výpis z banky stáhněte jako soubor PDF, CSV, Excel, OFX nebo QIF.

### Co musí obsahovat soubor CSV nebo Excel?
Každá transakce potřebuje datum, popis a částku:
- sloupec obchodníka nebo příjemce může nahradit popis;
- sloupec debetů může nahradit částku;
- pokud má soubor sloupec kategorie, Wallet Watch ho použije; jinak odhadne každou kategorii z popisu;
- v souboru Excel se čte každý list s těmito sloupci a řádky nad názvy sloupců se přeskakují.

### Jak se počítá příjem?
Příchozí peníze se dělí na **Mzda** a **Vedlejší příjem**, nebo do kategorií příjmu, které jste vytvořili. Některé příchozí peníze se jako příjem nepočítají:
- **Převody a splátky karet** jsou z příjmu vyloučeny.
- **Vrácení peněz** také není příjem. Každé vrácení snižuje výdaje v kategorii toho, co jste koupili.
- **Úroky z úspor** se vynechávají. Každý import vám řekne, kolik výplat úroků vynechal, abyste je mohli přidat sami, pokud je chcete započítat.

### Mohu přidávat transakce ručně?
Ano. V části **Použít vlastní data** vám **Přidat výdaj nebo příjem** umožní zapsat výdaj, příjem nebo vrácení peněz. Vyberete datum, popis, kategorii a částku, a pokud máte více účtů, také účet.

---

## Používání přehledu

### Jak vyberu, které datumy se zobrazí?
Použijte tlačítka nahoře: **30 dní**, **3 měsíce**, **6 měsíců**, **12 měsíců**, **Letos** nebo **Vše**. Můžete také zadat vlastní počáteční a koncové datum. Každá sekce přehledu se podle toho aktualizuje.

### Jak skrýt nebo zobrazit kategorie?
Klepněte na tlačítka kategorií v horní části přehledu. Skrytá kategorie je vynechána z každého grafu a součtu, dokud na ni znovu neklepnete.

### Co ukazuje každá sekce?

**Největší výdaje**
Čtyři kategorie, za které ve zvoleném období utrácíte nejvíce, každá se svým podílem na výdajích a týdenní částkou. Celkové výdaje, měsíční a týdenní průměr a vaše největší kategorie jsou u sekce **Měsíční výdaje podle kategorií**.

**Cíle**
Vaše rozpočty výdajů a cíle spoření, každý s vlastním pokrokem. Viz „Cíle a rozpočty“ níže.

**Měsíční výdaje podle kategorií**
Skládaný sloupcový graf pro každý měsíc:
- Najeďte na měsíc nebo na něj klepněte pro podrobnosti.
- Klepněte na kategorii nad grafem pro její skrytí nebo zobrazení.
- Červená přerušovaná čára je váš příjem. Přepínač vedle „Příjem“ tuto čáru zapíná nebo vypíná.

**Příjem**
Příchozí peníze ve srovnání se všemi výdaji:
- čtyři pole: příjem, utraceno, zbývá a část příjmu, kterou jste si ponechali;
- koláčový graf podílu každého druhu příjmu (klepněte nebo najeďte na výsek či řádek pro jeho zvýraznění);
- **Zobrazit graf**: graf příjmu měsíc po měsíci;
- **Zobrazit transakce**: vaše příjmy, kde můžete změnit kategorii každé platby nebo vytvořit novou kategorii příjmu.

**Kam šly peníze**
Podíl každé kategorie na výdajích. Přepínejte mezi zobrazeními **Koláč**, **Sloupce** a **Stromová mapa** a klepněte na kategorii pro zobrazení jejích transakcí.

**Týdenní přehled**
Výdaje týden po týdnu s vyznačeným průměrným týdnem a příjmem. Ukazuje také průměrné výdaje v každý den v týdnu a kolik každý týden zbývá. Týdny trvají od pondělí do neděle.

**Týden po týdnu**
Poslední celé týdny (až osm), každý rozdělený podle kategorií a porovnaný s průměrným týdnem:
- týdny nad průměrem se zobrazují červeně spolu s tím, o kolik více jste utratili;
- týdny pod průměrem se zobrazují zeleně spolu s tím, o kolik méně jste utratili.

**Transakce**
Každá transakce ze zvoleného období. Můžete:
- hledat v popisech;
- filtrovat podle kategorie;
- změnit kategorii kterékoli transakce;
- přejmenovat transakci (viz níže).

### Mohu přejmenovat transakci?
Ano. Přejmenujte jednu transakci, nebo zaškrtněte **Přejmenovat i podobné transakce** a přejmenujte každou transakci, jejíž popis obsahuje zvolený text. Můžete tak například jedním krokem přejmenovat všechna dobití dopravní karty.

---

## Kategorie

### Jaké kategorie jsou k dispozici od začátku?
**Výdaje:** Jídlo, Doprava, Zábava, Předplatné, Nákupy, Účty za služby, Zdraví, Bydlení, Úspory, Investice, Půjčky, Kreditní karty a Ostatní.
**Příjem:** Mzda a Vedlejší příjem.

### Mohu si vytvořit vlastní kategorie?
Ano. Můžete jich vytvořit až 30, každou s vlastním názvem, ikonou a barvou. Při vytváření zvolíte, zda je pro **výdaje**, nebo pro **příjem**. Kategorii můžete přidat na kterémkoli z těchto míst:
- **Nastavení → Vaše kategorie → Přidat kategorii**;
- odkaz **Přidat vlastní kategorii** pod sekcí Kam šly peníze;
- odkaz **Přidat kategorii příjmu** nad seznamem příjmů;
- **Nová kategorie příjmu…** na konci seznamu kategorií u příjmu. Ten příjem přesune do nové kategorie.

Vaše kategorie se zobrazují v každém grafu, seznamu a exportu stejně jako vestavěné.

### Co se stane, když smažu jednu ze svých kategorií?
- Její výdaje se přesunou do **Ostatní**.
- Její příjmy se přesunou do **Vedlejší příjem**.

Před smazáním se dozvíte, kolik transakcí bude přesunuto.

---

## Cíle a rozpočty

### Jaké cíle mohu nastavit?
Klepněte na **Nastavit cíl** a přidejte kterýkoli druh:
- **Rozpočet výdajů:** týdenní, měsíční nebo roční limit pro kategorii, jeden rozpočet na kategorii. Porovnává se s týdnem, měsícem nebo rokem, do kterého spadá konec zvoleného období.
- **Cíl spoření:** pojmenovaná cílová částka s počátečním a volitelným koncovým datem. Můžete jich mít až tři. Započítávají se do nich peníze uložené do úspor mezi těmito daty. Máte-li více cílů spoření, jako první se plní ten nejstarší.

Tenká čára na ukazateli pokroku každého cíle ukazuje, kde byste byli při rovnoměrném tempu. Cíl můžete kdykoli upravit nebo smazat.

---

## Účty

### Mohu mít různé bankovní účty odděleně?
Ano. Můžete mít až 12 účtů:
- přidejte účet tlačítkem **+** nahoře;
- při importu vyberte účet, aby jeho výpisy zůstaly u něj;
- pojmenujte každý účet v Nastavení.

### Mohu vidět všechny účty dohromady?
Ano. **Sloučit účty** je zobrazí jako jeden a **Oddělit účty** je znovu rozdělí. Každý účet můžete také zobrazit nebo skrýt. Pokud jsou vaše účty v různých měnách, při slučování budete požádáni o směnný kurz pro každý z nich a vše se zobrazí v jedné měně podle těchto kurzů. To, co je uloženo na jednotlivých účtech, se nemění, a **Změnit kurzy** vám umožní kurzy aktualizovat. Chcete-li vidět účet v jiné měně, použijte tlačítko se dvěma mincemi a šipkami vedle jeho názvu (**Kopie v jiné měně**): vyberte měnu, zadejte kurz a vytvoří se kopie účtu se všemi částkami převedenými. Původní účet zůstane beze změny.

### Co se stane, když účet odstraním?
Jeho transakce se smažou spolu s ním. Nejprve budete požádáni o potvrzení.

---

## Přizpůsobení (Nastavení)

### Co mohu změnit v Nastavení?
Nastavení otevřete tlačítkem s ozubeným kolem v nabídce (tři tečky) v horní části přehledu.

| Nastavení | Co můžete změnit |
|---|---|
| **Jazyk** | Kterýkoli jazyk aplikace, každý zobrazený ve vlastním jazyce s vlajkou, nebo **Automaticky**, aby odpovídal telefonu. Jazyky psané zprava doleva, jako je arabština, mají rozvržení zprava doleva. Data a částky se řídí jazykem. |
| **Barevné schéma** | **Noc** (tmavé švestkové pozadí s živými barvami) nebo **Den** (jemné světlé pozadí, dobře čitelné za denního světla). |
| **Velikost rozhraní** | Text, grafy a tlačítka ve velikosti Malá, Výchozí, Velká nebo Velmi velká. |
| **Rozvržení přehledu** | Posouvejte sekce nahoru nebo dolů, skryjte ty, které nepoužíváte, nebo zvolte **Obnovit pořadí**. Tlačítkem **Uspořádat sekce** můžete sekce přeuspořádat také přímo v přehledu. |
| **Značky kategorií** | Zobrazujte kategorie jako barvy, ikony nebo obojí na tlačítkách, v legendách, popiscích a v seznamu transakcí. Grafy vždy používají barvy. |
| **Vaše kategorie** | Přidávejte, upravujte nebo mažte vlastní kategorie. |
| **Barvy kategorií** | Dejte kterékoli kategorii novou barvu ze vzorků, barevného kola nebo kódu barvy. Změna platí všude, v obou schématech. Dostanete varování, pokud by dvě kategorie byly těžko rozlišitelné. **Obnovit všechny barvy** vrátí výchozí barvy. |
| **Účty** | Přejmenujte nebo odstraňte účty. |
| **Logo aplikace** | Čtyři loga: Bdělá peněženka, Peněžní ciferník, Puls WW a Čočka výdajů. V telefonu je zvolené logo také ikonou na domovské obrazovce. Každé je barevné i jednobarevné. Ikona na domovské obrazovce se změní, jakmile aplikaci opustíte. |
| **Zámek aplikace** | Jak aplikaci odemykáte (viz „Zabezpečení“ níže). |
| **Vaše data** | **Smazat všechna moje data** (viz níže). |
| **Obnovit aplikaci** | Vrátí všechna nastavení na výchozí a odebere přidané kategorie (jejich obsah se přesune do vestavěných kategorií). Transakce, účty a cíle zůstanou. |

Lze použít jakoukoli měnu světa. Import ji nastaví, když soubor ukazuje, v jaké měně je (soubor OFX, sloupec měny, měna v názvu sloupce nebo ve formátu čísel, případně symboly jako € nebo ₹ u částek). V přehledu můžete také zvolit **Měna** v části **Použít vlastní data**. Pokud import obsahuje výpisy ve více měnách nebo v jiné měně než vaše data, kontrolní obrazovka nabídne jejich převod: zvolte měnu, kterou chcete použít, a zadejte kurz pro každou z ostatních, například ten, který použila vaše banka. Kurzy se nevyhledávají online. Převod vašich dat do nové měny převede také vaše rozpočty a cíle a naposledy použitý kurz bude příště nabídnut. Pokud zvolíte **Nepřevádět**, částky v každé jiné měně půjdou na vlastní účet v této měně, takže se různé měny nikdy nesčítají dohromady. Rozpočty a cíle zůstávají ve vaší hlavní měně.

### Proč mají kategorie právě takové barvy?
Výchozí barvy byly vybrány počítačovým vyhledáváním tak, aby každá kategorie vypadala co nejodlišněji od ostatních, v obou schématech. Zahrnuje to i lidi s červeno-zelenou barvoslepostí. Kategorie mají také ikony a názvy, takže se nikdy nemusíte spoléhat jen na barvu.

---

## Export

### Mohu svá data z Wallet Watch dostat ven?
Ano. Klepněte na **Sdílet nebo exportovat** a zvolte:
- **Co zahrnout:** transakce, grafy a cíle;
- **Formát:** zprávu PDF, obrázek (PNG), soubor CSV, sešit Excel nebo tabulku OpenDocument.

V telefonu se Android zeptá, kam soubor uložit. Chcete-li ho rovnou poslat do jiné aplikace, třeba do e-mailu nebo komunikátoru, klepněte na **Sdílet do aplikace**.

### Jsou exportované soubory chráněné?
**Ne.** Exportovaný soubor je obyčejný soubor, ať ho uložíte kamkoli. Není zašifrovaný a nevztahuje se na něj zámek aplikace. Zacházejte s ním jako s papírovým bankovním výpisem: uchovávejte ho na bezpečném místě a smažte ho, až ho nebudete potřebovat. Totéž platí pro sdílený soubor: aplikace, do které ho sdílíte, dostane obyčejnou kopii.

---

## Ukládání dat a soukromí

### Kde jsou moje data uložena?
Pouze ve vašem telefonu, v soukromém úložišti Wallet Watch, které ostatní aplikace nemohou číst. Wallet Watch nemá žádné servery a nic se nikdy nenahrává.

### Může Wallet Watch moje data někam odeslat?
Ne. Aplikace nemá oprávnění Androidu k internetu, takže samotný Android zablokuje každé připojení, o které by se aplikace pokusila. Jako druhá ochrana blokuje síťové požadavky také bezpečnostní zásada stránky uvnitř aplikace. Aplikace používá písmo vašeho telefonu a čtečka PDF i vlajky jazyků jsou její součástí, takže se během používání nic nestahuje.

### Jsou moje data součástí záloh telefonu?
Ne. Zálohování do cloudu a přenos z telefonu do telefonu jsou pro Wallet Watch vypnuté, takže vaše data nemohou telefon opustit v záloze.

**Pamatujte:** protože neexistuje záloha, vaše data se nikam jinam nekopírují. Pokud telefon ztratíte nebo resetujete, data jsou pryč. Pokud chcete kopii, exportujte je a uchovejte export v bezpečí (viz „Jsou exportované soubory chráněné?“).

### Jaká data Wallet Watch uchovává?
- **Importovaná data:** vaše transakce, účty, kategorie, rozpočty a cíle.
- **Nastavení zobrazení:** jazyk, schéma, velikost, rozvržení, značky a barvy.

Obojí se ukládá zašifrovaně (viz další sekce).

Samotné soubory výpisů se neuchovávají. Wallet Watch z nich načte transakce a původní soubory zůstanou tam, odkud jste je vybrali.

### Shromažďuje Wallet Watch analytická data nebo zobrazuje reklamy?
Ne. Žádné sledování, analytika, reklamy ani hlášení pádů.

---

## Šifrování

### Jsou moje data šifrovaná?
Ano. Vše, co Wallet Watch ukládá, je před zápisem do úložiště zašifrováno: vaše transakce, účty, kategorie, rozpočty, cíle a nastavení.

### Jak se šifrují?
- **Šifra:** AES-256-GCM, široce používaný standard. AES-256 udržuje data v tajnosti. GCM navíc odhalí, zda byl uložený soubor pozměněn, takže pozměněná data jsou odmítnuta místo načtení.
- **Klíč:** náhodný 256bitový datový klíč, vytvořený v telefonu při nastavení zámku aplikace.
  - Nikdy se neukládá tak, jak je. Zůstává zamčený vaším kódem nebo gestem a zámkem obrazovky telefonu a je v paměti jen po dobu, kdy je aplikace odemčená.
  - Tyto zámky používají klíče uložené v úložišti klíčů Androidu (Android Keystore), které má ve většině telefonů oporu v zabezpečeném hardwaru odděleném od zbytku systému.
  - Zámek kódem funguje jen při odemčeném telefonu. Při zamčeném telefonu nelze data dešifrovat, ani samotnou aplikací Wallet Watch.
- **Nová náhodnost při každém uložení:** každé uložení se šifruje s novou náhodnou hodnotou, takže dvojí uložení stejných dat nikdy nevytvoří stejný zašifrovaný soubor.

### Když někdo zkopíruje soubory z mého telefonu, může si přečíst moje data?
Ne. Získal by jen zašifrovaná data. Bez vašeho kódu, gesta nebo zámku obrazovky a bez klíčů, které nejde z úložiště klíčů telefonu vyjmout, je nelze dešifrovat.

### Ukládá se kód nebo gesto aplikace?
Nikdy. Naopak právě on zamyká datový klíč:
- kód nebo gesto nejprve projde funkcí PBKDF2-SHA256 s náhodnou solí, nastavenou tak, aby každý pokus trval ve vašem telefonu asi 0,7 sekundy, což hádání zpomaluje;
- výsledek se pak zapečetí pomocí HMAC-SHA256 druhým klíčem, který je uložen v Android Keystore a nelze ho exportovat.

Tímto výsledkem se zamyká datový klíč. Hádat lze proto jen ve vašem telefonu, jeden pomalý pokus po druhém, a bez správného kódu nebo gesta nelze datový klíč obnovit, ani s plnou kontrolou nad telefonem.

### Jak je chráněno odemykání otiskem prstu nebo obličejem?
Zabezpečený hardware telefonu sám ověří otisk prstu, obličej nebo zámek obrazovky a teprve potom uvolní klíč, který otevírá vaše data, takže podvržená zpráva o „úspěchu“ na upraveném telefonu nestačí. Telefon také omezuje opakované chybné pokusy. Pokud odemykáte otiskem prstu a odeberete zámek obrazovky telefonu, Android tento klíč smaže a data už nepůjde otevřít.

### Co se stane se šifrováním, když svá data smažu?
Smazání dat má dva kroky:
1. Každá kopie zašifrovaných souborů se přepíše náhodnými bajty a poté smaže.
2. Datový klíč se nahradí novým.

Úložiště telefonu může někdy uchovat staré fragmenty i po přepsání souboru. Jakmile je ale klíč pryč, žádný zbylý fragment už nikdy nelze dešifrovat. Pokud jste se rozhodli ponechat si nastavení, uloží se znovu pod zcela novým klíčem.

---

## Zabezpečení

### Jak aplikaci zamknu?
Wallet Watch se vždy otevírá zamčený. Při prvním použití zvolíte, jak ho budete odemykat:
- **otiskem prstu nebo obličejem**, se zámkem obrazovky telefonu jako zálohou;
- **kódem** jen pro Wallet Watch, o 6 až 8 číslicích (jednoduché kódy jako 123456 nejsou přijímány);
- **gestem** jen pro Wallet Watch, které spojuje alespoň 6 bodů.

Později to můžete změnit v **Nastavení → Zámek aplikace**. Nejprve budete požádáni o potvrzení, že jste to vy.

### Kdy se znovu zamkne?
Jakmile aplikaci opustíte: přepnete do jiné aplikace, přejdete na domovskou obrazovku nebo vypnete obrazovku. Krátce zůstane odemčená, zatímco vybíráte soubory k importu nebo místo pro uložení exportu. Totéž platí, dokud je otevřený seznam pro sdílení. Když v přehledu použijete zpět, zobrazí se dotaz, zda chcete aplikaci **Ukončit**, nebo **Zamknout**, což ji ponechá otevřenou za zámkem.

### Co když někdo opakovaně hádá můj kód nebo gesto?
Po 5 chybných pokusech následuje po každém dalším chybném pokusu čekání. První čekání trvá 30 sekund a každé další se zdvojnásobí, až na přibližně 32 minut. Změna hodin v telefonu čekání nezkrátí. Každý pokus navíc vyžaduje záměrnou práci navíc, takže hádání zůstává pomalé i pro toho, kdo obejde čekání.

### Zapomněl(a) jsem kód nebo gesto. Co teď?
Klepněte na **Zapomněli jste kód?** nebo **Zapomněli jste gesto?** na zamykací obrazovce:
- **Pokud má telefon zámek obrazovky:** potvrďte jím, že jste to vy, a poté zvolte nový způsob odemykání. Vaše data zůstanou.
- **Pokud telefon zámek obrazovky nemá:** jediný způsob, jak se dostat zpět, je smazat data o výdajích a začít znovu. To nelze vrátit zpět.

### Může někdo pořídit snímek obrazovky s mými financemi?
Ne. Snímky a nahrávání obrazovky jsou ve Wallet Watch blokovány a v přehledu nedávných aplikací se aplikace zobrazuje prázdná. Když je Wallet Watch otevřený, skrývá také plovoucí okna ostatních aplikací, takže je nelze vykreslit nad ním, aby vás přiměla na něco klepnout.

### Mohou se do Wallet Watch dostat jiné aplikace nebo webové stránky?
Ne. Uvnitř aplikace může běžet jen vestavěná stránka Wallet Watch. Odkazy na jiné stránky a přístup k jiným souborům jsou blokovány. Soubory vybrané k importu čte pouze vlastní kód aplikace.

### Jak smažu vše?
Přejděte do **Nastavení → Vaše data → Smazat všechna moje data**. Tím trvale a bezpečně smažete své transakce, účty, kategorie a cíle, jak je popsáno v části „Co se stane se šifrováním, když svá data smažu?“. Můžete také zaškrtnout **Obnovit také moje nastavení** a vymazat i schéma, velikost, rozvržení, značky a barvy kategorií. To nelze vrátit zpět.

Odinstalováním Wallet Watch se také smažou všechna jeho data a klíče.

---

## Webová verze

### Existuje verze, která běží v prohlížeči?
Wallet Watch vznikl jako webová stránka a tato verze v prohlížeči stále funguje. Ochrany aplikace pro telefon tam ale neplatí:
- žádný zámek aplikace;
- žádné šifrování Keystore;
- žádné blokování snímků obrazovky.

V prohlížeči zůstávají vaše data ve vlastním úložišti tohoto prohlížeče na vašem počítači a nikam se neodesílají, ale nejsou šifrovaná. Pro skutečná finanční data používejte aplikaci pro Android.

---

## Nápověda

### Kde zjistím, co se v jednotlivých verzích změnilo?
Číslo verze je ve spodní části Nastavení. Seznam změn (changelog) na stránce projektu na GitHubu uvádí každou změnu v každé verzi.

### Je zdrojový kód Wallet Watch veřejný?
Ano. Úplný zdrojový kód je k dispozici na GitHubu pod licencí PolyForm Noncommercial License 1.0.0. Můžete ho volně používat, upravovat a sdílet pro osobní použití, výzkum a další nekomerční účely, ale nesmíte ho prodávat ani na něm jinak vydělávat. Používá dvě knihovny třetích stran, obě jsou součástí aplikace a obě si ponechávají vlastní licence: pdf.js od Mozilly pro čtení PDF (Apache License 2.0) a flag-icons pro vlajky jazyků (MIT License).
