# Wallet Watch: Ofte stillede spørgsmål

## Det grundlæggende

### Hvad er Wallet Watch?
Wallet Watch er en privat forbrugsoversigt. Du importerer dine kontoudtog, og den viser, hvor dine penge går hen: forbrug pr. kategori, måned for måned og uge for uge, sammenholdt med din indkomst. Du kan også følge budgetter og sparemål.

### Skal jeg have en konto eller et abonnement?
Nej. Der er ingen tilmelding, ingen brugerkonto og intet abonnement. Wallet Watch er gratis og kører helt på din telefon.

### Forbinder den til min bank?
Nej. Wallet Watch forbinder aldrig til din bank eller til noget andet. Du downloader selv kontoudtogene fra din bank og vælger, hvilke du vil importere.

### Hvilke telefoner virker den på?
Android 11 eller nyere. Den installeres fra APK-filen på projektets udgivelsesside på GitHub, og senere versioner installeres som opdateringer uden at miste dine data.

### Hvad viser eksempeldataene?
Indtil du importerer dine egne kontoudtog, viser oversigten opdigtede tal, så du kan se, hvordan alt virker. Mærket "Eksempeldata" ved hver sektions overskrift minder dig om det. Når du importerer dine egne kontoudtog, erstatter dine data eksempeldataene.

---

## Import af kontoudtog

### Hvilke filer kan jeg importere?
- **PDF-kontoudtog**, også dem, der er beskyttet med adgangskode.
- **CSV-filer** downloadet fra din bank.
- **Excel-filer** (.xlsx) downloadet fra din bank. En ældre .xls-fil skal først gemmes som .xlsx eller CSV.
- **OFX-, QFX- og QBO-filer**, de filer mange banker tilbyder til Quicken, QuickBooks eller Microsoft Money. Datoer, beløb og om pengene gik ind eller ud, læses præcist fra dem.
- **QIF-filer**, Quickens ældre format, som mange banker stadig tilbyder.

Du kan vælge op til 12 filer ad gangen. Hver fil kan være op til 20 MB.

### Hvordan importerer jeg?
Tryk på **Importér** øverst i oversigten, og vælg dine filer. På en computer kan du også slippe filerne hvor som helst på siden. Med CSV-, OFX- eller QIF-data kan du også indsætte filens indhold i feltet under **Brug dine egne data** og trykke på **Indlæs indsatte data**.

### Kan jeg se, hvad der importeres, før det gemmes?
Ja. Hver import åbner en gennemgangsskærm med de fundne transaktioner, og intet gemmes, før du bekræfter. På den skærm kan du:
- fravælge enhver transaktion, du ikke vil have;
- rette en kategori, der blev gættet forkert;
- vælge, hvilken konto transaktionerne skal ind på;
- vælge **Føj til mine data** eller **Erstat mine data**.

### Hvad sker der med en PDF, der er beskyttet med adgangskode?
Wallet Watch beder om adgangskoden. Vælg **Åbn** for at læse filen, eller **Spring filen over** for at springe den over og fortsætte med resten. Adgangskoden bruges kun til at åbne filen. Den gemmes aldrig.

### Kan jeg stoppe en import undervejs?
Ja. Luk vinduet "Læser kontoudtog", eller brug telefonens tilbage-bevægelse. Læsningen stopper med det samme, og intet fra den import gemmes.

### Hvad hvis jeg importerer det samme kontoudtog to gange?
Wallet Watch genkender transaktioner, der allerede er i dine data, også dem du har omdøbt. På gennemgangsskærmen er de markeret og fravalgt, så intet tilføjes to gange.

### Hvorfor kan nogle PDF'er ikke læses?
Kontoudtog, der er scannede billeder af sider, indeholder ingen tekst, som Wallet Watch kan læse. Download i stedet kontoudtoget fra din bank som en PDF-, CSV-, Excel-, OFX- eller QIF-fil.

### Hvad skal en CSV- eller Excel-fil indeholde?
Hver transaktion skal have en dato, en beskrivelse og et beløb:
- en kolonne med forretning eller modtager kan bruges i stedet for beskrivelsen;
- en debetkolonne kan bruges i stedet for beløbet;
- hvis filen har en kategorikolonne, bruger Wallet Watch den; ellers gætter den hver kategori ud fra beskrivelsen;
- i en Excel-fil læses hvert ark med disse kolonner, og rækker over kolonnenavnene springes over.

### Hvordan tælles indkomst?
Indgående penge fordeles på **Løn** og **Ekstraindkomst** eller på de indkomstkategorier, du har oprettet. Nogle indgående penge tæller ikke som indkomst:
- **Overførsler og kortbetalinger** holdes uden for indkomsten.
- **Refusioner** er heller ikke indkomst. Hver refusion reducerer forbruget i kategorien for det, du købte.
- **Renter af opsparing** springes over. Hver import fortæller, hvor mange rentebetalinger der blev sprunget over, så du selv kan tilføje dem, hvis du vil have dem talt med.

### Kan jeg tilføje transaktioner manuelt?
Ja. Under **Brug dine egne data** kan du med **Tilføj forbrug eller indkomst** registrere et forbrug, en indkomst eller en refusion. Du vælger dato, beskrivelse, kategori og beløb, og kontoen, hvis du har mere end én.

---

## Brug af oversigten

### Hvordan vælger jeg, hvilke datoer der vises?
Brug knapperne øverst: **30 dage**, **3 måneder**, **6 måneder**, **12 måneder**, **I år** eller **Alt**. Du kan også skrive dine egne start- og slutdatoer. Hver sektion i oversigten opdateres derefter.

### Hvordan skjuler eller viser jeg kategorier?
Tryk på kategoriknapperne øverst i oversigten. En skjult kategori udelades af alle diagrammer og totaler, indtil du trykker på den igen.

### Hvad viser hver sektion?

**Største udgifter**
Dine fire største forbrugskategorier for de valgte datoer, hver med sin andel af forbruget og et ugentligt beløb. Dit samlede forbrug, månedlige og ugentlige gennemsnit og din største kategori vises ved **Månedligt forbrug pr. kategori**.

**Mål**
Dine forbrugsbudgetter og sparemål, hver med sine fremskridt. Se "Mål og budgetter" nedenfor.

**Månedligt forbrug pr. kategori**
Et stablet søjlediagram for hver måned:
- Hold markøren over en måned, eller tryk på den, for at se detaljerne.
- Tryk på en kategori over diagrammet for at skjule eller vise den.
- Den røde stiplede linje er din indkomst. Kontakten ved "Indkomst" slår linjen til eller fra.

**Indkomst**
Penge ind sammenholdt med alt dit forbrug:
- fire felter: indkomst, brugt, tilbage og den del af indkomsten, du har beholdt;
- et lagkagediagram over hver indkomsttypes andel (tryk eller hold markøren over et stykke eller en række for at fremhæve det);
- **Vis graf**: en graf over indkomsten måned for måned;
- **Vis transaktioner**: dine indkomstbetalinger, hvor du kan ændre kategorien for hver betaling eller oprette en ny indkomstkategori.

**Hvor pengene gik hen**
Hver kategoris andel af dit forbrug. Skift mellem visningerne **Lagkage**, **Søjler** og **Trækort**, og tryk på en kategori for at se dens transaktioner.

**Ugeoversigt**
Forbruget uge for uge med din gennemsnitlige uge og indkomst markeret. Den viser også det gennemsnitlige forbrug på hver ugedag, og hvor meget der er tilbage hver uge. Ugerne går fra mandag til søndag.

**Uge for uge**
Dine seneste hele uger (op til otte), hver opdelt i kategorier og sammenlignet med din gennemsnitlige uge:
- uger over gennemsnittet vises med rødt sammen med, hvor meget mere du brugte;
- uger under gennemsnittet vises med grønt sammen med, hvor meget mindre du brugte.

**Transaktioner**
Alle transaktioner i de valgte datoer. Du kan:
- søge i beskrivelser;
- filtrere efter kategori;
- ændre kategorien for enhver transaktion;
- omdøbe en transaktion (se nedenfor).

### Kan jeg omdøbe en transaktion?
Ja. Omdøb en enkelt transaktion, eller sæt flueben i **Omdøb også lignende transaktioner** for at omdøbe alle transaktioner, hvis beskrivelse indeholder den tekst, du vælger. Du kan for eksempel omdøbe alle optankninger af et rejsekort i ét trin.

---

## Kategorier

### Hvilke kategorier findes der fra starten?
**Forbrug:** Mad, Transport, Underholdning, Abonnementer, Indkøb, Regninger, Sundhed, Bolig, Opsparing, Investeringer, Lån, Kreditkort og Andet.
**Indkomst:** Løn og Ekstraindkomst.

### Kan jeg lave mine egne kategorier?
Ja. Du kan oprette op til 30, hver med sit eget navn, ikon og farve. Når du opretter en, vælger du, om den er til **forbrug** eller **indkomst**. Du kan tilføje en kategori fra et hvilket som helst af disse steder:
- **Indstillinger → Dine kategorier → Tilføj kategori**;
- linket **Tilføj egen kategori** under Hvor pengene gik hen;
- linket **Tilføj indkomstkategori** over dine indkomstbetalinger;
- **Ny indkomstkategori…** nederst på kategorilisten for en indkomstbetaling. Den flytter betalingen til den nye kategori.

Dine egne kategorier vises i alle diagrammer, lister og eksporter ligesom de indbyggede.

### Hvad sker der, hvis jeg sletter en af mine kategorier?
- Dens forbrug flyttes til **Andet**.
- Dens indkomstbetalinger flyttes til **Ekstraindkomst**.

Før noget slettes, får du at vide, hvor mange transaktioner der flyttes.

---

## Mål og budgetter

### Hvilke slags mål kan jeg sætte?
Tryk på **Sæt et mål** for at tilføje en af slagsene:
- **Forbrugsbudget:** en grænse pr. uge, måned eller år for en kategori, ét budget pr. kategori. Det sammenholdes med den uge, måned eller det år, hvor slutningen af dine valgte datoer falder.
- **Sparemål:** et navngivet målbeløb med en startdato og en valgfri slutdato. Du kan have op til tre. Penge sat ind på opsparing mellem de datoer tæller med. Hvis du har mere end ét sparemål, fyldes det ældste først.

En tynd linje på hvert måls statuslinje viser, hvor du ville være i et jævnt tempo. Du kan redigere eller slette et mål når som helst.

---

## Konti

### Kan jeg holde forskellige bankkonti adskilt?
Ja. Du kan have op til 12 konti:
- tilføj en med knappen **+** øverst;
- vælg en konto, når du importerer, så dens kontoudtog bliver hos den;
- giv hver konto et navn i Indstillinger.

### Kan jeg se alle mine konti samlet?
Ja. **Kombinér konti** viser dem som én, og **Adskil konti** deler dem op igen. Du kan også vise eller skjule hver konto. Hvis dine konti er i forskellige valutaer, bliver du ved kombineringen bedt om en vekselkurs for hver, og alt vises i én valuta til de kurser. Det, der er gemt på hver konto, ændres ikke, og med **Skift kurser** kan du opdatere kurserne. For at se en konto i en anden valuta skal du bruge knappen med to mønter og pile ved siden af dens navn (**Kopi i en anden valuta**): vælg valutaen, indtast kursen, og der oprettes en kopi af kontoen med alle beløb omregnet. Den oprindelige konto forbliver uændret.

### Hvad sker der, hvis jeg fjerner en konto?
Dens transaktioner slettes sammen med den. Du bliver bedt om at bekræfte først.

---

## Tilpasning (Indstillinger)

### Hvad kan jeg ændre i Indstillinger?
Åbn Indstillinger med tandhjulsknappen i menuen (tre prikker) øverst i oversigten.

| Indstilling | Hvad du kan ændre |
|---|---|
| **Sprog** | Et hvilket som helst af appens sprog, hvert vist på sit eget sprog med et flag, eller **Automatisk** for at følge din telefon. Sprog, der skrives fra højre mod venstre, som arabisk, vises fra højre mod venstre. Datoer og beløb følger sproget. |
| **Farvetema** | **Nat** (mørk blommefarvet baggrund med klare farver) eller **Dag** (blød lys baggrund, nem at læse i dagslys). |
| **Grænsefladens størrelse** | Tekst, diagrammer og knapper i størrelsen Lille, Standard, Stor eller Ekstra stor. |
| **Oversigtens layout** | Flyt sektioner op eller ned, skjul dem, du ikke bruger, eller vælg **Nulstil rækkefølge**. Med knappen **Arrangér sektioner** kan du også ændre sektionernes rækkefølge direkte i oversigten. |
| **Kategorimærker** | Vis kategorier som farver, ikoner eller begge dele på knapper, forklaringer, værktøjstip og i transaktionslisten. Diagrammer bruger altid farver. |
| **Dine kategorier** | Tilføj, redigér eller slet dine egne kategorier. |
| **Kategorifarver** | Giv en hvilken som helst kategori en ny farve fra farveprøver, et farvehjul eller en farvekode. Ændringen gælder overalt, i begge temaer. Du får en advarsel, hvis to kategorier bliver svære at skelne. **Nulstil alle farver** henter standardfarverne tilbage. |
| **Konti** | Omdøb eller fjern konti. |
| **App-logo** | Fire logoer: Årvågen pung, Pengeskive, WW-puls og Forbrugslinse. På en telefon er det valgte logo også ikonet på startskærmen. Hvert findes i farve og ensfarvet. Ikonet på startskærmen skifter, når du forlader appen. |
| **Applås** | Hvordan du låser appen op (se "Sikkerhed" nedenfor). |
| **Dine data** | **Slet alle mine data** (se nedenfor). |
| **Nulstil appen** | Sætter alle indstillinger tilbage til standard og fjerner de kategorier, du har tilføjet (indholdet flyttes til indbyggede kategorier). Dine transaktioner, konti og mål bevares. |

Enhver valuta i verden kan bruges. Importen angiver den, når filen viser, hvilken valuta den er i (en OFX-fil, en valutakolonne, valutaen i et kolonnenavn eller i talformatet eller symboler som € eller ₹ ved beløbene). Du kan også vælge **Valuta** under **Brug dine egne data** i oversigten. Hvis en import indeholder kontoudtog i mere end én valuta eller i en anden valuta end dine data, tilbyder gennemgangsskærmen at omregne dem: vælg den valuta, der skal bruges, og indtast en kurs for hver af de andre, for eksempel den din bank brugte. Kurser slås ikke op online. Omregning af dine data til en ny valuta omregner også dine budgetter og mål, og den kurs, du sidst brugte, foreslås næste gang. Hvis du vælger **Omregn ikke**, går beløb i hver anden valuta til en separat konto i den valuta, så forskellige valutaer aldrig lægges sammen. Budgetter og mål forbliver i din hovedvaluta.

### Hvorfor er kategorifarverne, som de er?
Standardfarverne blev valgt ved en computersøgning, så hver kategori ser så forskellig ud fra alle de andre som muligt, i begge temaer. Det gælder også for personer med rød-grøn farveblindhed. Kategorierne har også ikoner og navne, så du aldrig behøver at stole på farve alene.

---

## Eksport

### Kan jeg få mine data ud af Wallet Watch?
Ja. Tryk på **Del eller eksportér**, og vælg:
- **Hvad der skal med:** transaktioner, diagrammer og mål;
- **Format:** PDF-rapport, billede (PNG), CSV-fil, Excel-projektmappe eller OpenDocument-regneark.

På en telefon spørger Android, hvor filen skal gemmes. Vil du i stedet sende den direkte til en anden app, fx mail eller en beskedapp, skal du trykke på **Del til en app**.

### Er eksporterede filer beskyttet?
**Nej.** En eksporteret fil er en almindelig fil, uanset hvor du gemmer den. Den er ikke krypteret og er ikke omfattet af applåsen. Behandl den som et kontoudtog på papir: opbevar den et sikkert sted, og slet den, når du ikke længere har brug for den. Det samme gælder en fil, du deler: appen, du deler den med, får en almindelig kopi.

---

## Datalagring og privatliv

### Hvor opbevares mine data?
Kun på din telefon, i Wallet Watchs eget private lager, som andre apps ikke kan læse. Wallet Watch har ingen servere, og intet bliver nogensinde uploadet.

### Kan Wallet Watch sende mine data nogen steder hen?
Nej. Appen har ikke Androids internettilladelse, så Android selv blokerer enhver forbindelse, appen måtte forsøge at oprette. Som en ekstra beskyttelse blokerer sikkerhedspolitikken for siden inde i appen også netværksanmodninger. Appen bruger telefonens egen skrifttype, og PDF-læseren og sprogflagene er indbygget i den, så intet downloades, mens du bruger den.

### Kommer mine data med i telefonens sikkerhedskopier?
Nej. Sikkerhedskopiering til skyen og overførsel fra telefon til telefon er slået fra for Wallet Watch, så dine data ikke kan forlade telefonen i en sikkerhedskopi.

**Husk:** fordi der ikke er nogen sikkerhedskopi, kopieres dine data ingen andre steder hen. Hvis du mister eller nulstiller din telefon, er de væk. Hvis du vil have en kopi, så eksportér dem, og opbevar eksporten sikkert (se "Er eksporterede filer beskyttet?").

### Hvilke data gemmer Wallet Watch?
- **Importerede data:** dine transaktioner, konti, kategorier, budgetter og mål.
- **Visningsindstillinger:** sprog, tema, størrelse, layout, mærker og farver.

Begge dele gemmes krypteret (se næste sektion).

Selve kontoudtogsfilerne gemmes ikke. Wallet Watch læser transaktionerne fra dem, og de oprindelige filer bliver, hvor du valgte dem fra.

### Indsamler Wallet Watch analysedata eller viser reklamer?
Nej. Der er ingen sporing, ingen analyse, ingen reklamer og ingen nedbrudsrapportering.

---

## Kryptering

### Er mine data krypteret?
Ja. Alt, hvad Wallet Watch gemmer, krypteres, før det skrives til lageret: dine transaktioner, konti, kategorier, budgetter, mål og indstillinger.

### Hvordan krypteres de?
- **Algoritme:** AES-256-GCM, en udbredt standard. AES-256 holder dataene hemmelige. GCM opdager også, om den gemte fil er blevet ændret, så ændrede data afvises i stedet for at blive indlæst.
- **Nøgle:** en tilfældig datanøgle på 256 bit, der oprettes på din telefon, når du opsætter app-låsen.
  - Den gemmes aldrig, som den er. Den holdes låst af din kode eller dit mønster og af telefonens skærmlås, og den findes kun i hukommelsen, mens appen er låst op.
  - De låse bruger nøgler i Androids nøglelager (Android Keystore), som på de fleste telefoner er beskyttet af sikker hardware, adskilt fra resten af systemet.
  - Kodelåsen virker kun, mens telefonen er låst op. Når telefonen er låst, kan dataene ikke dekrypteres, heller ikke af Wallet Watch.
- **Ny tilfældighed ved hver gemning:** hver gemning krypteres med en ny tilfældig værdi, så de samme data gemt to gange aldrig giver den samme krypterede fil.

### Hvis nogen kopierer filerne fra min telefon, kan de så læse mine data?
Nej. De ville kun få krypterede data. Uden din kode, dit mønster eller din skærmlås, og uden nøgler, der ikke kan tages ud af telefonens nøglelager, kan de ikke dekrypteres.

### Bliver min appkode eller mit mønster gemt?
Aldrig. I stedet er det den, der låser datanøglen:
- koden eller mønstret køres først gennem PBKDF2-SHA256 med et tilfældigt salt, indstillet så hvert forsøg tager cirka 0,7 sekund på din telefon, hvilket gør gætteri langsomt;
- derefter forsegles resultatet med HMAC-SHA256 ved hjælp af en anden nøgle, som ligger i Android Keystore og ikke kan eksporteres.

Datanøglen låses med det resultat. Gæt kan derfor kun foregå på din telefon, ét langsomt forsøg ad gangen, og uden den rigtige kode eller det rigtige mønster kan datanøglen ikke gendannes, heller ikke af en, der har fuld kontrol over telefonen.

### Hvordan er oplåsning med fingeraftryk eller ansigt beskyttet?
Telefonens sikre hardware tjekker selv dit fingeraftryk, ansigt eller skærmlås og frigiver først derefter nøglen, der åbner dine data, så det er ikke nok at forfalske en "lykkedes"-besked på en manipuleret telefon. Telefonen begrænser også gentagne forkerte forsøg. Hvis du låser op med fingeraftryk og fjerner telefonens skærmlås, sletter Android den nøgle, og dataene kan ikke åbnes igen.

### Hvad sker der med krypteringen, når jeg sletter mine data?
Sletning af data sker i to trin:
1. Hver kopi af de krypterede filer overskrives med tilfældige bytes og slettes derefter.
2. Datanøglen erstattes af en ny.

Telefonens lager kan nogle gange beholde gamle fragmenter, selv efter at en fil er overskrevet. Men når nøglen er væk, kan intet tilbageværende fragment nogensinde dekrypteres. Hvis du har valgt at beholde dine indstillinger, gemmes de igen under en helt ny nøgle.

---

## Sikkerhed

### Hvordan låser jeg appen?
Wallet Watch åbner altid låst. Første gang vælger du, hvordan den skal låses op:
- **fingeraftryk eller ansigt**, med telefonens skærmlås som reserve;
- **en kode** kun til Wallet Watch, 6 til 8 cifre (enkle koder som 123456 accepteres ikke);
- **et mønster** kun til Wallet Watch, der forbinder mindst 6 prikker.

Du kan ændre det senere under **Indstillinger → Applås**. Du bliver først bedt om at bekræfte, at det er dig.

### Hvornår låser den igen?
Så snart du forlader appen: skifter app, går til startskærmen eller slukker skærmen. Den forbliver låst op et kort øjeblik, mens du vælger filer til import eller hvor en eksport skal gemmes. Det samme gælder, mens delingslisten er åben. Hvis du bruger tilbage i oversigten, bliver du spurgt, om du vil **Afslut** appen eller **Lås** den, så den forbliver åben bag låsen.

### Hvad hvis nogen bliver ved med at gætte min kode eller mit mønster?
Efter 5 forkerte forsøg skal der ventes efter hvert yderligere forkert forsøg. Den første ventetid er 30 sekunder, og hver efterfølgende fordobles, op til omkring 32 minutter. At ændre telefonens ur forkorter ikke ventetiden. Hvert forsøg kræver også bevidst ekstra arbejde, så gætteri forbliver langsomt, selv for en, der kommer uden om ventetiderne.

### Jeg har glemt min kode eller mit mønster. Hvad nu?
Tryk på **Glemt din kode?** eller **Glemt dit mønster?** på låseskærmen:
- **Hvis din telefon har en skærmlås:** bekræft med den, at det er dig, og vælg derefter en ny måde at låse op på. Dine data bevares.
- **Hvis din telefon ikke har en skærmlås:** den eneste måde at komme ind igen på er at slette dine forbrugsdata og starte forfra. Det kan ikke fortrydes.

### Kan nogen tage et skærmbillede af min økonomi?
Nej. Skærmbilleder og skærmoptagelse er blokeret i Wallet Watch, og appen vises tom i oversigten over seneste apps. Wallet Watch skjuler også andre apps' flydende vinduer, mens den er åben, så de ikke kan tegnes oven på den for at narre dig til at trykke på noget.

### Kan andre apps eller websteder komme ind i Wallet Watch?
Nej. Kun Wallet Watchs egen indbyggede side kan køre inde i appen. Links til andre sider og adgang til andre filer er blokeret. Filer, du vælger til import, læses kun af appens egen kode.

### Hvordan sletter jeg alt?
Gå til **Indstillinger → Dine data → Slet alle mine data**. Det sletter permanent og sikkert dine transaktioner, konti, kategorier og mål, som beskrevet i "Hvad sker der med krypteringen, når jeg sletter mine data?". Du kan også sætte flueben i **Nulstil også mine indstillinger** for også at rydde dit tema, din størrelse, dit layout, dine mærker og dine kategorifarver. Det kan ikke fortrydes.

Afinstallation af Wallet Watch sletter også alle dens data og nøgler.

---

## Webversionen

### Findes der en version, der kører i en browser?
Wallet Watch startede som en webside, og den version virker stadig i en browser. Men telefonappens beskyttelse gælder ikke der:
- ingen applås;
- ingen Keystore-kryptering;
- ingen blokering af skærmbilleder.

I en browser bliver dine data i den browsers eget lager på din computer og sendes ingen steder hen, men de er ikke krypteret. Brug Android-appen til rigtige økonomiske data.

---

## Hjælp

### Hvor kan jeg se, hvad der er ændret i hver version?
Versionsnummeret står nederst i Indstillinger. Ændringsloggen (changelog) på projektets GitHub-side viser hver ændring i hver version.

### Er Wallet Watchs kildekode offentlig?
Ja. Hele kildekoden er tilgængelig på GitHub under PolyForm Noncommercial License 1.0.0. Du må frit bruge, ændre og dele den til personlig brug, forskning og andre ikke-kommercielle formål, men du må ikke sælge den eller på anden måde tjene penge på den. Den bruger to tredjepartsbiblioteker, som begge er indbygget i appen og beholder deres egne licenser: Mozillas pdf.js til at læse PDF'er (Apache License 2.0) og flag-icons til sprogflagene (MIT License).
