# Wallet Watch: Veelgestelde vragen

## De basis

### Wat is Wallet Watch?
Wallet Watch is een privédashboard voor je uitgaven. Je importeert je bankafschriften en het laat zien waar je geld heen gaat: uitgaven per categorie, maand na maand en week na week, afgezet tegen je inkomsten. Je kunt ook budgetten en spaardoelen bijhouden.

### Heb ik een account of abonnement nodig?
Nee. Er is geen aanmelding, geen account en geen abonnement. Wallet Watch is gratis en werkt helemaal op je telefoon.

### Maakt het verbinding met mijn bank?
Nee. Wallet Watch maakt nooit verbinding met je bank of met iets anders. Je downloadt zelf je afschriften bij je bank en kiest welke je importeert.

### Op welke telefoons werkt het?
Op Android 11 of nieuwer. Je installeert het met het APK-bestand van de releasepagina van het project op GitHub, en latere versies worden als update geïnstalleerd zonder dat je gegevens verloren gaan.

### Wat laten de voorbeeldgegevens zien?
Tot je je eigen afschriften importeert, toont het dashboard verzonnen bedragen, zodat je ziet hoe alles werkt. Een label ‘Voorbeeldgegevens’ naast de kop van elk onderdeel herinnert je daaraan. Als je je eigen afschriften importeert, vervangen die de voorbeeldgegevens.

---

## Je afschriften importeren

### Welke bestanden kan ik importeren?
- **PDF-bankafschriften**, ook als ze met een wachtwoord zijn beveiligd.
- **CSV-bestanden** die je bij je bank hebt gedownload.
- **Excel-bestanden** (.xlsx) die je bij je bank hebt gedownload. Een oud .xls-bestand moet je eerst opslaan als .xlsx of CSV.
- **OFX-, QFX- en QBO-bestanden**, de download die veel banken aanbieden voor Quicken, QuickBooks of Microsoft Money. Datums, bedragen en of geld binnenkomt of uitgaat worden precies uit deze bestanden gelezen.
- **QIF-bestanden**, het oudere Quicken-formaat dat veel banken nog aanbieden.

Je kunt tot 12 bestanden tegelijk kiezen. Elk bestand mag tot 20 MB groot zijn.

### Hoe importeer ik?
Tik bovenaan het dashboard op **Importeren** en kies je bestanden. Op een computer kun je bestanden ook ergens op de pagina neerzetten. CSV-, OFX- of QIF-gegevens kun je ook plakken in het vak onder **Je eigen gegevens gebruiken** en daarna op **Geplakte gegevens laden** tikken.

### Kan ik controleren wat er wordt geïmporteerd voordat het wordt opgeslagen?
Ja. Elke import opent een controlescherm met de gevonden transacties, en er wordt niets opgeslagen tot je bevestigt. Op dat scherm kun je:
- transacties die je niet wilt uitvinken;
- een verkeerd geraden categorie verbeteren;
- kiezen in welke rekening de transacties komen;
- kiezen voor **Toevoegen aan mijn gegevens** of **Mijn gegevens vervangen**.

### Wat gebeurt er met een PDF met een wachtwoord?
Wallet Watch vraagt om het wachtwoord. Kies **Openen** om het bestand te lezen, of **Dit bestand overslaan** om het weg te laten en verder te gaan met de andere. Het wachtwoord wordt alleen gebruikt om het bestand te openen. Het wordt nooit opgeslagen.

### Kan ik een import halverwege stoppen?
Ja. Sluit het venster ‘Afschriften lezen’ of gebruik het terug-gebaar van je telefoon. Het lezen stopt meteen en er wordt niets van die import opgeslagen.

### Wat als ik hetzelfde afschrift twee keer importeer?
Wallet Watch herkent transacties die al in je gegevens staan, ook als je ze hebt hernoemd. Ze zijn gemarkeerd op het controlescherm en staan uitgevinkt, dus er komt niets dubbel bij.

### Waarom kan het sommige PDF’s niet lezen?
Gescande afschriften, dus afbeeldingen van pagina’s, bevatten geen tekst die Wallet Watch kan lezen. Download het afschrift in plaats daarvan als PDF-, CSV-, Excel-, OFX- of QIF-bestand bij je bank.

### Wat moet er in een CSV- of Excel-bestand staan?
Elke transactie heeft een datum, een omschrijving en een bedrag nodig:
- een kolom met winkel of begunstigde kan als omschrijving dienen;
- een kolom met afschrijvingen kan als bedrag dienen;
- als het bestand een categoriekolom heeft, gebruikt Wallet Watch die; anders raadt het elke categorie aan de hand van de omschrijving;
- in een Excel-bestand wordt elk werkblad met deze kolommen gelezen, en rijen boven de kolomnamen worden overgeslagen.

### Hoe worden inkomsten bepaald?
Binnenkomend geld wordt ingedeeld bij **Salaris** en **Bijbaan**, of bij inkomstencategorieën die je zelf maakt. Niet al het binnenkomende geld telt als inkomsten:
- **Overboekingen en creditcardbetalingen** tellen niet mee als inkomsten.
- **Terugbetalingen** zijn ook geen inkomsten. Elke terugbetaling verlaagt de uitgaven in de categorie van wat er is gekocht.
- **Spaarrente** telt niet mee. Elke import vertelt je hoeveel rentebetalingen zijn overgeslagen, zodat je ze zelf kunt toevoegen als je wilt dat ze meetellen.

### Kan ik transacties met de hand toevoegen?
Ja. Onder **Je eigen gegevens gebruiken** kun je met **Uitgave of inkomsten toevoegen** een uitgave, inkomsten of een terugbetaling invoeren. Je kiest de datum, omschrijving, categorie en het bedrag, en de rekening als je er meer dan één hebt.

---

## Het dashboard gebruiken

### Hoe kies ik welke datums worden getoond?
Gebruik de knoppen bovenaan: **30 dagen**, **3 maanden**, **6 maanden**, **12 maanden**, **Dit jaar** of **Alles**. Je kunt ook zelf een begin- en einddatum invullen. Alle onderdelen van het dashboard passen zich aan.

### Hoe verberg of toon ik categorieën?
Tik op de categorielabels bovenaan het dashboard. Een verborgen categorie wordt weggelaten uit alle grafieken en totalen tot je er weer op tikt.

### Wat laat elk onderdeel zien?

**Grootste uitgaven**
Je vier grootste uitgavencategorieën in de gekozen periode, elk met hun aandeel in je uitgaven en hun bedrag per week. Je totale uitgaven, je gemiddelden per maand en per week en je grootste categorie staan bij **Maandelijkse uitgaven per categorie**.

**Doelen**
Je uitgavenbudgetten en spaardoelen, elk met hun voortgang. Zie ‘Doelen en budgetten’ hieronder.

**Maandelijkse uitgaven per categorie**
Een gestapelde staafgrafiek voor elke maand:
- Beweeg over een maand of tik erop om de verdeling te zien.
- Tik boven de grafiek op een categorie om die te verbergen of te tonen.
- De rode stippellijn zijn je inkomsten. Met een schakelaar naast ‘Inkomsten’ zet je de lijn aan of uit.

**Inkomsten**
Binnenkomend geld tegenover alles wat je hebt uitgegeven:
- vier vakken: Inkomsten, Uitgegeven, Over en het deel van je inkomsten dat je hebt overgehouden;
- een cirkeldiagram met het aandeel van elk soort inkomsten (tik op een segment of rij, of beweeg erover, om die uit te lichten);
- **Grafiek tonen**: een inkomstengrafiek per maand;
- **Transacties tonen**: je ontvangen betalingen, waar je de categorie van elke betaling kunt wijzigen of een nieuwe inkomstencategorie kunt maken.

**Waar het heen ging**
Het aandeel van elke categorie in je uitgaven. Wissel tussen de weergaven **Cirkel**, **Balk** en **Treemap**, en tik op een categorie om de transacties te zien.

**Weekoverzicht**
Je uitgaven week na week, met je gemiddelde week en je inkomsten aangegeven. Het toont ook de gemiddelde uitgaven per weekdag en hoeveel er per week overblijft. Weken lopen van maandag tot zondag.

**Week na week**
Je meest recente volledige weken (tot acht), elk verdeeld per categorie en vergeleken met je gemiddelde week:
- weken boven het gemiddelde zijn rood, met hoeveel je meer hebt uitgegeven;
- weken onder het gemiddelde zijn groen, met hoeveel je minder hebt uitgegeven.

**Transacties**
Alle transacties in de gekozen periode. Je kunt:
- de omschrijvingen doorzoeken;
- op categorie filteren;
- de categorie van elke transactie wijzigen;
- een transactie hernoemen (zie hieronder).

### Kan ik een transactie hernoemen?
Ja. Hernoem één transactie, of vink **Ook vergelijkbare transacties hernoemen** aan om alle transacties te hernoemen waarvan de omschrijving de tekst bevat die je kiest. Zo kun je bijvoorbeeld alle opwaarderingen van een ov-kaart in één keer hernoemen.

---

## Categorieën

### Welke categorieën zijn er al?
**Uitgaven:** Eten, Vervoer, Uitgaan, Abonnementen, Winkelen, Rekeningen, Gezondheid, Wonen, Sparen, Beleggingen, Leningen, Creditcards en Overig.
**Inkomsten:** Salaris en Bijbaan.

### Kan ik eigen categorieën maken?
Ja. Je kunt er tot 30 maken, elk met een eigen naam, pictogram en kleur. Als je er een maakt, kies je of die voor **Uitgaven** of **Inkomsten** is. Je kunt een categorie toevoegen vanaf elk van deze plekken:
- **Instellingen → Je categorieën → Categorie toevoegen**;
- de link **Eigen categorie toevoegen** onder Waar het heen ging;
- de link **Inkomstencategorie toevoegen** boven je ontvangen betalingen;
- **Nieuwe inkomstencategorie…** onderaan de categorielijst van een betaling. Die betaling wordt dan naar de nieuwe categorie verplaatst.

Je eigen categorieën verschijnen in elke grafiek, lijst en export, net als de vaste categorieën.

### Wat gebeurt er als ik een van mijn categorieën verwijder?
- De uitgaven ervan gaan naar **Overig**.
- De ontvangen betalingen ervan gaan naar **Bijbaan**.

Voordat er iets wordt verwijderd, krijg je te zien hoeveel transacties worden verplaatst.

---

## Doelen en budgetten

### Welke soorten doelen kan ik instellen?
Tik op **Doel instellen** om een van beide soorten toe te voegen:
- **Uitgavenbudget:** een limiet voor een categorie per week, maand of jaar, één budget per categorie. Het wordt vergeleken met de week, maand of het jaar waarin het einde van je gekozen periode valt.
- **Spaardoel:** een doelbedrag met een naam, een begindatum en een optionele einddatum. Je kunt er tot drie hebben. Geld dat tussen die datums in Sparen komt, telt ervoor mee. Heb je meer dan één spaardoel, dan wordt het oudste eerst gevuld.

Een dunne lijn op de voortgangsbalk van elk doel laat zien waar je bij een gelijkmatig tempo zou zijn. Je kunt een doel altijd bewerken of verwijderen.

---

## Rekeningen

### Kan ik verschillende bankrekeningen gescheiden houden?
Ja. Je kunt tot 12 rekeningen hebben:
- voeg er een toe met de knop **+** bovenaan;
- kies een rekening als je importeert, zodat de afschriften daar blijven;
- geef elke rekening een naam in Instellingen.

### Kan ik al mijn rekeningen samen zien?
Ja. **Rekeningen samenvoegen** toont ze als één geheel, en **Rekeningen scheiden** splitst ze weer. Je kunt ook elke rekening tonen of verbergen. Staan je rekeningen in verschillende valuta, dan vraagt samenvoegen om een wisselkoers voor elke valuta en toont alles in één valuta tegen die koersen. Wat in elke rekening is opgeslagen verandert niet, en met **Koersen wijzigen** pas je de koersen aan. Om een rekening in een andere valuta te zien, gebruik je de knop met twee munten en pijlen naast de naam (**Kopiëren in andere valuta**): kies de valuta, vul de koers in, en er wordt een kopie van de rekening gemaakt met alle bedragen omgerekend. Het origineel blijft zoals het was.

### Wat gebeurt er als ik een rekening verwijder?
De transacties ervan worden mee verwijderd. Je wordt eerst gevraagd om te bevestigen.

---

## Naar jouw smaak (Instellingen)

### Wat kan ik in Instellingen wijzigen?
Open Instellingen met de tandwielknop in het menu (drie puntjes) bovenaan het dashboard.

| Instelling | Wat je kunt wijzigen |
|---|---|
| **Taal** | Elke taal van de app, elk in de eigen taal met een vlag, of **Automatisch** om je telefoon te volgen. Talen die van rechts naar links worden geschreven, zoals Arabisch, worden ook zo weergegeven. Datums en bedragen volgen de taal. |
| **Kleurenschema** | **Nacht** (een donkere pruimkleurige achtergrond met heldere kleuren) of **Dag** (een zachte lichte achtergrond, goed leesbaar bij daglicht). |
| **Grootte van de weergave** | Tekst, grafieken en knoppen in Klein, Standaard, Groot of Extra groot. |
| **Indeling van het dashboard** | Verplaats onderdelen omhoog of omlaag, verberg onderdelen die je niet gebruikt, of tik op **Volgorde herstellen**. Je kunt onderdelen ook direct op het dashboard verplaatsen met de knop **Onderdelen ordenen**. |
| **Categorietekens** | Toon categorieën als kleuren, pictogrammen of allebei in de labels, legenda’s, tooltips en de transactielijst. Grafieken gebruiken altijd kleur. |
| **Je categorieën** | Voeg eigen categorieën toe, bewerk of verwijder ze. |
| **Categoriekleuren** | Geef elke categorie een nieuwe kleur, uit de stalen, met het kleurenwiel of met een kleurcode. De wijziging geldt overal, in beide schema’s. Als twee categorieën moeilijk te onderscheiden worden, krijg je een waarschuwing. **Alle kleuren herstellen** zet de standaardkleuren terug. |
| **Rekeningen** | Hernoem of verwijder rekeningen. |
| **App-logo** | Vier logo’s: Waakzame portemonnee, Geldwijzerplaat, WW-hartslag en Uitgavenloep. Op de telefoon is het gekozen logo ook je pictogram op het startscherm. Elk is er in kleur en in monochroom. Het pictogram op je startscherm verandert zodra je de app verlaat. |
| **App-vergrendeling** | Hoe je de app ontgrendelt (zie ‘Beveiliging’ hieronder). |
| **Je gegevens** | **Al mijn gegevens wissen** (zie hieronder). |
| **App resetten** | Zet alle instellingen terug naar de standaard en verwijdert de categorieën die je hebt toegevoegd (de inhoud gaat naar ingebouwde categorieën). Je transacties, rekeningen en doelen blijven bewaard. |

Elke valuta ter wereld kan worden gebruikt. Een import stelt die in als het bestand laat zien in welke valuta het is (een OFX-bestand, een valutakolom, een valuta in een kolomnaam of getalnotatie, of symbolen zoals € of ₹ naast de bedragen). Je kunt de **valuta** ook kiezen onder **Je eigen gegevens gebruiken** op het dashboard. Bevat een import afschriften in meer dan één valuta, of in een andere valuta dan je gegevens, dan biedt het controlescherm aan ze om te rekenen: kies de valuta die je wilt gebruiken en vul voor elke andere de koers in, bijvoorbeeld die van je bank. Koersen worden niet online opgezocht. Als je gegevens naar een nieuwe valuta worden omgerekend, worden ook je budgetten en doelen omgerekend, en de laatst gebruikte koers wordt de volgende keer voorgesteld. Kies je **Niet omrekenen**, dan gaan bedragen in elke andere valuta naar een eigen rekening in die valuta, zodat verschillende valuta nooit bij elkaar worden opgeteld. Budgetten en doelen blijven in je hoofdvaluta.

### Waarom hebben de categorieën deze kleuren?
De standaardkleuren zijn met een computerzoektocht gekozen, zodat elke categorie er zo verschillend mogelijk uitziet van alle andere, in beide schema’s, ook voor mensen met rood-groenkleurenblindheid. Categorieën hebben ook pictogrammen en namen, dus je hoeft nooit alleen op kleur te vertrouwen.

---

## Exporteren

### Kan ik mijn gegevens uit Wallet Watch halen?
Ja. Tik op **Delen of exporteren** en kies:
- **Wat je opneemt:** transacties, grafieken en doelen;
- **Het formaat:** een PDF-rapport, een afbeelding (PNG), een CSV-bestand, een Excel-werkmap of een OpenDocument-spreadsheet.

Op de telefoon vraagt Android waar je het bestand wilt opslaan. Wil je het meteen naar een andere app sturen, zoals e-mail of een chatapp, tik dan op **Delen met een app**.

### Zijn geëxporteerde bestanden beveiligd?
**Nee.** Een geëxporteerd bestand is een gewoon bestand, waar je het ook opslaat. Het is niet versleuteld en valt niet onder de app-vergrendeling. Behandel het als een papieren bankafschrift: bewaar het op een veilige plek en verwijder het als je het niet meer nodig hebt. Hetzelfde geldt voor een bestand dat je deelt: de app waarmee je het deelt krijgt een gewone kopie.

---

## Gegevensopslag en privacy

### Waar worden mijn gegevens bewaard?
Alleen op je telefoon, in de eigen privéopslag van Wallet Watch, die andere apps niet kunnen lezen. Wallet Watch heeft geen servers en er wordt nooit iets geüpload.

### Kan Wallet Watch mijn gegevens ergens naartoe sturen?
Nee. De app heeft geen internettoestemming van Android, dus Android blokkeert zelf elke verbinding die de app zou proberen te maken. Als tweede beveiliging heeft de pagina in de app een beveiligingsbeleid dat netwerkverzoeken ook blokkeert. De app gebruikt het eigen lettertype van je telefoon, en de PDF-lezer en de taalvlaggen zitten in de app, dus er wordt niets gedownload terwijl je de app gebruikt.

### Zitten mijn gegevens in back-ups van mijn telefoon?
Nee. Cloudback-up en overzetten van telefoon naar telefoon staan uit voor Wallet Watch, dus je gegevens kunnen de telefoon niet in een back-up verlaten.

**Let op:** omdat er geen back-up is, worden je gegevens nergens anders naartoe gekopieerd. Als je je telefoon verliest of terugzet, zijn ze weg. Exporteer een kopie als je die wilt hebben, en bewaar die veilig (zie ‘Zijn geëxporteerde bestanden beveiligd?’).

### Welke gegevens bewaart Wallet Watch?
- **Geïmporteerde gegevens:** je transacties, rekeningen, categorieën, budgetten en doelen.
- **Weergave-instellingen:** taal, schema, grootte, indeling, tekens en kleuren.

Beide worden versleuteld opgeslagen (zie het volgende onderdeel).

De bestanden van je afschriften zelf worden niet bewaard. Wallet Watch leest de transacties eruit, en de originele bestanden blijven staan waar je ze hebt gekozen.

### Verzamelt Wallet Watch statistieken of toont het advertenties?
Nee. Geen tracking, geen gebruiksstatistieken, geen advertenties en geen crashrapporten.

---

## Versleuteling

### Zijn mijn gegevens versleuteld?
Ja. Alles wat Wallet Watch opslaat, wordt versleuteld voordat het naar de opslag wordt geschreven: je transacties, rekeningen, categorieën, budgetten, doelen en instellingen.

### Hoe worden ze versleuteld?
- **Het algoritme:** AES-256-GCM, een veelgebruikte standaard. AES-256 houdt de gegevens geheim. GCM ziet bovendien of het opgeslagen bestand is aangepast, zodat gewijzigde gegevens worden geweigerd in plaats van geladen.
- **De sleutel:** een willekeurige gegevenssleutel van 256 bits, op je telefoon gemaakt wanneer je de app-vergrendeling instelt.
  - Hij wordt nooit zomaar opgeslagen. Hij blijft vergrendeld met je code of patroon en met de schermvergrendeling van je telefoon, en staat alleen in het geheugen zolang de app ontgrendeld is.
  - Die vergrendelingen gebruiken sleutels in de Android-sleutelopslag (Android Keystore), die op de meeste telefoons wordt beveiligd door aparte, veilige hardware.
  - De codevergrendeling werkt alleen zolang je telefoon ontgrendeld is. Is de telefoon vergrendeld, dan zijn de gegevens niet te ontsleutelen, zelfs niet door Wallet Watch.
- **Nieuw toeval bij elke opslag:** elke opslag wordt versleuteld met een nieuwe willekeurige waarde, dus dezelfde gegevens twee keer opslaan geeft nooit hetzelfde versleutelde bestand.

### Kan iemand mijn gegevens lezen als hij de bestanden van mijn telefoon kopieert?
Nee. Die krijgt alleen versleutelde gegevens. Zonder je code, patroon of schermvergrendeling, en zonder sleutels die niet uit de sleutelopslag van je telefoon te halen zijn, zijn ze niet te ontsleutelen.

### Wordt mijn app-code of -patroon opgeslagen?
Nooit. In plaats daarvan is het wat de gegevenssleutel vergrendelt:
- de code of het patroon gaat eerst door PBKDF2-SHA256 met een willekeurige salt, zo afgesteld dat elke poging op je telefoon ongeveer 0,7 seconde duurt, wat raden traag maakt;
- het resultaat wordt daarna verzegeld met HMAC-SHA256, met een tweede sleutel die in de Android-sleutelopslag staat en niet kan worden geëxporteerd.

Met dat resultaat wordt de gegevenssleutel vergrendeld. Raden kan dus alleen op je telefoon, één trage poging tegelijk, en zonder de juiste code of het juiste patroon is de gegevenssleutel niet terug te halen, zelfs niet door iemand met volledige controle over de telefoon.

### Hoe blijft ontgrendelen met vingerafdruk of gezicht veilig?
De veilige hardware van je telefoon controleert zelf je vingerafdruk, gezicht of schermvergrendeling en geeft pas dan de sleutel vrij die je gegevens opent, dus een nagebootst "gelukt"-bericht op een gemanipuleerde telefoon is niet genoeg. De telefoon beperkt ook herhaalde foute pogingen. Gebruik je ontgrendelen met vingerafdruk en verwijder je de schermvergrendeling van je telefoon, dan wist Android die sleutel en zijn de gegevens niet meer te openen.

### Wat gebeurt er met de versleuteling als ik mijn gegevens wis?
Je gegevens wissen gaat in twee stappen:
1. Elke kopie van de versleutelde bestanden wordt overschreven met willekeurige bytes en daarna verwijderd.
2. De gegevenssleutel wordt vervangen door een nieuwe.

Telefoonopslag kan soms oude stukjes bewaren nadat een bestand is overschreven. Maar zodra de sleutel weg is, kan geen enkel overgebleven stukje ooit nog worden ontsleuteld. Als je ervoor koos je instellingen te houden, worden die opnieuw opgeslagen met een gloednieuwe sleutel.

---

## Beveiliging

### Hoe vergrendel ik de app?
Wallet Watch opent altijd vergrendeld. De eerste keer kies je hoe je ontgrendelt:
- **Vingerafdruk of gezicht**, met de schermvergrendeling van je telefoon als reserve;
- **Een code** alleen voor Wallet Watch, 6 tot 8 cijfers (makkelijke codes zoals 123456 worden geweigerd);
- **Een patroon** alleen voor Wallet Watch, dat minstens 6 punten verbindt.

Je kunt dit later wijzigen in **Instellingen → App-vergrendeling**. Eerst wordt gevraagd te bevestigen dat jij het bent.

### Wanneer vergrendelt hij weer?
Zodra je de app verlaat: als je naar een andere app gaat, naar het startscherm gaat of het scherm uitzet. Hij blijft heel even ontgrendeld terwijl je bestanden kiest om te importeren of een plek kiest om een export op te slaan. Hetzelfde geldt zolang de deellijst open is. Als je op het dashboard teruggaat, wordt gevraagd of je de app wilt **Afsluiten** of **Vergrendelen**; bij vergrendelen blijft hij open achter het slot.

### Wat als iemand mijn code of patroon blijft raden?
Na 5 verkeerde pogingen volgt na elke volgende fout een wachttijd. De eerste wachttijd is 30 seconden en elke volgende verdubbelt, tot ongeveer 32 minuten. De klok van de telefoon verzetten maakt de wachttijd niet korter. Elke poging kost ook bewust extra rekenwerk, zodat raden traag blijft, zelfs voor iemand die de wachttijden omzeilt.

### Ik ben mijn code of patroon vergeten. Wat nu?
Tik op het vergrendelscherm op **Code vergeten?** of **Patroon vergeten?**:
- **Als je telefoon een schermvergrendeling heeft:** bevestig daarmee en kies een nieuwe manier om te ontgrendelen. Je gegevens blijven bewaard.
- **Als je telefoon geen schermvergrendeling heeft:** de enige manier om weer binnen te komen is je uitgavengegevens wissen en opnieuw beginnen. Dit kan niet ongedaan worden gemaakt.

### Kan iemand een screenshot van mijn financiën maken?
Nee. Screenshots en schermopnamen zijn geblokkeerd in Wallet Watch, en de app is leeg in het overzicht van recente apps. Zolang Wallet Watch open is, verbergt het ook zwevende vensters van andere apps, zodat die er niet overheen kunnen worden gelegd om je ergens op te laten tikken.

### Kunnen andere apps of websites in Wallet Watch komen?
Nee. Alleen de ingebouwde pagina van Wallet Watch kan in de app draaien. Links naar andere pagina’s en toegang tot andere bestanden zijn geblokkeerd. Bestanden die je kiest om te importeren worden alleen door de eigen code van de app gelezen.

### Hoe wis ik alles?
Ga naar **Instellingen → Je gegevens → Al mijn gegevens wissen**. Dit wist je transacties, rekeningen, categorieën en doelen definitief en veilig, zoals beschreven bij ‘Wat gebeurt er met de versleuteling als ik mijn gegevens wis?’. Vink **Ook mijn instellingen herstellen** aan om ook je schema, grootte, indeling, tekens en categoriekleuren te wissen. Dit kan niet ongedaan worden gemaakt.

Wallet Watch verwijderen wist ook al zijn gegevens en sleutels.

---

## De webversie

### Is er een versie die in een webbrowser werkt?
Wallet Watch begon als webpagina, en die versie werkt nog steeds in een browser. De beveiliging van de telefoonapp geldt daar echter niet:
- er is geen app-vergrendeling;
- er is geen versleuteling met de sleutelopslag;
- screenshots worden niet geblokkeerd.

In een browser blijven je gegevens in de opslag van die browser op je computer en worden ze nergens naartoe gestuurd, maar ze zijn niet versleuteld. Gebruik voor echte financiële gegevens de Android-app.

---

## Hulp

### Waar zie ik wat er in elke versie is veranderd?
Het versienummer staat onderaan Instellingen. Het wijzigingslogboek op de GitHub-pagina van het project geeft alle wijzigingen per versie.

### Is de broncode van Wallet Watch openbaar?
Ja. Alle broncode staat op GitHub onder de PolyForm Noncommercial License 1.0.0. Je mag hem gebruiken, aanpassen en delen voor persoonlijk gebruik, onderzoek en andere niet-commerciële doeleinden, maar niet verkopen of er op een andere manier geld mee verdienen. Het gebruikt twee bibliotheken van derden, die allebei in de app zijn ingebouwd en hun eigen licentie houden: pdf.js van Mozilla (Apache License 2.0) voor het lezen van PDF’s, en flag-icons (MIT-licentie) voor de taalvlaggen.
