# Wallet Watch: Vanlige spørsmål

## Det grunnleggende

### Hva er Wallet Watch?
Wallet Watch er en privat forbruksoversikt. Du importerer kontoutskriftene dine, og den viser hvor pengene dine går: forbruk per kategori, måned for måned og uke for uke, sammenlignet med inntekten din. Du kan også følge budsjetter og sparemål.

### Trenger jeg en konto eller et abonnement?
Nei. Det er ingen registrering, ingen brukerkonto og intet abonnement. Wallet Watch er gratis og kjører helt på telefonen din.

### Kobler den seg til banken min?
Nei. Wallet Watch kobler seg aldri til banken din eller til noe annet. Du laster ned kontoutskriftene fra banken selv og velger hvilke du vil importere.

### Hvilke telefoner fungerer den på?
Android 11 eller nyere. Den installeres fra APK-filen på prosjektets utgivelsesside på GitHub, og senere versjoner installeres som oppdateringer uten at du mister dataene dine.

### Hva viser eksempeldataene?
Til du importerer dine egne kontoutskrifter, viser oversikten oppdiktede tall slik at du kan se hvordan alt fungerer. Merket «Eksempeldata» ved overskriften til hver del minner deg på det. Når du importerer dine egne kontoutskrifter, erstatter dataene dine eksempeldataene.

---

## Import av kontoutskrifter

### Hvilke filer kan jeg importere?
- **PDF-kontoutskrifter**, også de som er beskyttet med passord.
- **CSV-filer** lastet ned fra banken.
- **Excel-filer** (.xlsx) lastet ned fra banken. En eldre .xls-fil må først lagres som .xlsx eller CSV.
- **OFX-, QFX- og QBO-filer**, filene mange banker tilbyr for Quicken, QuickBooks eller Microsoft Money. Datoer, beløp og om pengene gikk inn eller ut, leses nøyaktig fra dem.
- **QIF-filer**, Quickens eldre format, som mange banker fortsatt tilbyr.

Du kan velge opptil 12 filer om gangen. Hver fil kan være opptil 20 MB.

### Hvordan importerer jeg?
Trykk på **Importer** øverst i oversikten, og velg filene dine. På en datamaskin kan du også slippe filene hvor som helst på siden. For CSV-, OFX- eller QIF-data kan du også lime inn innholdet i filen i feltet under **Bruk dine egne data** og trykke på **Last inn limte data**.

### Kan jeg se hva som importeres før det lagres?
Ja. Hver import åpner en gjennomgangsskjerm med transaksjonene som ble funnet, og ingenting lagres før du bekrefter. På den skjermen kan du:
- fjerne merket for enhver transaksjon du ikke vil ha;
- rette en kategori som ble gjettet feil;
- velge hvilken konto transaksjonene skal inn på;
- velge **Legg til i dataene mine** eller **Erstatt dataene mine**.

### Hva skjer med en passordbeskyttet PDF?
Wallet Watch ber om passordet. Velg **Åpne** for å lese filen, eller **Hopp over filen** for å hoppe over den og fortsette med resten. Passordet brukes bare til å åpne filen. Det lagres aldri.

### Kan jeg stoppe en import underveis?
Ja. Lukk vinduet «Leser kontoutskrifter», eller bruk tilbake-bevegelsen på telefonen. Lesingen stopper med en gang, og ingenting fra den importen lagres.

### Hva om jeg importerer den samme kontoutskriften to ganger?
Wallet Watch kjenner igjen transaksjoner som allerede er i dataene dine, også dem du har gitt nytt navn. På gjennomgangsskjermen er de merket og ikke valgt, så ingenting legges til to ganger.

### Hvorfor kan noen PDF-er ikke leses?
Kontoutskrifter som er skannede bilder av sider, inneholder ingen tekst som Wallet Watch kan lese. Last heller ned kontoutskriften fra banken som en PDF-, CSV-, Excel-, OFX- eller QIF-fil.

### Hva må en CSV- eller Excel-fil inneholde?
Hver transaksjon trenger en dato, en beskrivelse og et beløp:
- en kolonne med brukersted eller mottaker kan brukes i stedet for beskrivelsen;
- en debetkolonne kan brukes i stedet for beløpet;
- hvis filen har en kategorikolonne, bruker Wallet Watch den; ellers gjetter den hver kategori ut fra beskrivelsen;
- i en Excel-fil leses hvert ark med disse kolonnene, og rader over kolonnenavnene hoppes over.

### Hvordan telles inntekt?
Penger som kommer inn, fordeles på **Lønn** og **Ekstrainntekt**, eller på inntektskategoriene du har opprettet. Noen penger som kommer inn, telles ikke som inntekt:
- **Overføringer og kortbetalinger** holdes utenfor inntekten.
- **Refusjoner** er heller ikke inntekt. Hver refusjon reduserer forbruket i kategorien for det du kjøpte.
- **Renter på sparing** hoppes over. Hver import forteller hvor mange rentebetalinger som ble hoppet over, så du kan legge dem til selv hvis du vil at de skal telle.

### Kan jeg legge til transaksjoner manuelt?
Ja. Under **Bruk dine egne data** kan du med **Legg til forbruk eller inntekt** registrere et forbruk, en inntekt eller en refusjon. Du velger dato, beskrivelse, kategori og beløp, og kontoen hvis du har mer enn én.

---

## Bruke oversikten

### Hvordan velger jeg hvilke datoer som vises?
Bruk knappene øverst: **30 dager**, **3 måneder**, **6 måneder**, **12 måneder**, **I år** eller **Alt**. Du kan også skrive inn dine egne start- og sluttdatoer. Hver seksjon i oversikten oppdateres deretter.

### Hvordan skjuler eller viser jeg kategorier?
Trykk på kategoriknappene øverst i oversikten. En skjult kategori holdes utenfor alle diagrammer og summer til du trykker på den igjen.

### Hva viser hver seksjon?

**Største utgifter**
De fire største forbrukskategoriene dine for de valgte datoene, hver med sin andel av forbruket og et ukentlig beløp. Det samlede forbruket ditt, månedlige og ukentlige gjennomsnitt og den største kategorien din vises ved **Månedlig forbruk per kategori**.

**Mål**
Forbruksbudsjettene og sparemålene dine, hver med sin fremgang. Se «Mål og budsjetter» nedenfor.

**Månedlig forbruk per kategori**
Et stablet stolpediagram for hver måned:
- Hold pekeren over en måned, eller trykk på den, for å se detaljene.
- Trykk på en kategori over diagrammet for å skjule eller vise den.
- Den røde stiplede linjen er inntekten din. Bryteren ved «Inntekt» slår linjen av eller på.

**Inntekt**
Penger inn sammenlignet med alt forbruket ditt:
- fire felt: inntekt, brukt, igjen og den delen av inntekten du har beholdt;
- et kakediagram over andelen til hver inntektstype (trykk eller hold pekeren over et stykke eller en rad for å utheve det);
- **Vis graf**: en graf over inntekten måned for måned;
- **Vis transaksjoner**: inntektsbetalingene dine, der du kan endre kategorien for hver betaling eller opprette en ny inntektskategori.

**Hvor pengene gikk**
Hver kategoris andel av forbruket ditt. Bytt mellom visningene **Kake**, **Stolper** og **Trekart**, og trykk på en kategori for å se transaksjonene i den.

**Ukeoversikt**
Forbruket uke for uke, med gjennomsnittsuken og inntekten markert. Den viser også gjennomsnittlig forbruk på hver ukedag og hvor mye som er igjen hver uke. Ukene går fra mandag til søndag.

**Uke for uke**
De siste hele ukene dine (opptil åtte), hver delt opp i kategorier og sammenlignet med gjennomsnittsuken din:
- uker over gjennomsnittet vises i rødt, sammen med hvor mye mer du brukte;
- uker under gjennomsnittet vises i grønt, sammen med hvor mye mindre du brukte.

**Transaksjoner**
Alle transaksjoner i de valgte datoene. Du kan:
- søke i beskrivelser;
- filtrere etter kategori;
- endre kategorien for enhver transaksjon;
- gi en transaksjon nytt navn (se nedenfor).

### Kan jeg gi en transaksjon nytt navn?
Ja. Gi én transaksjon nytt navn, eller kryss av for **Gi også lignende transaksjoner nytt navn** for å gi nytt navn til alle transaksjoner der beskrivelsen inneholder teksten du velger. Du kan for eksempel gi alle påfyllinger av et reisekort nytt navn i ett steg.

---

## Kategorier

### Hvilke kategorier finnes fra starten?
**Forbruk:** Mat, Transport, Underholdning, Abonnementer, Innkjøp, Regninger, Helse, Bolig, Sparing, Investeringer, Lån, Kredittkort og Annet.
**Inntekt:** Lønn og Ekstrainntekt.

### Kan jeg lage mine egne kategorier?
Ja. Du kan opprette opptil 30, hver med eget navn, ikon og farge. Når du oppretter en, velger du om den er for **forbruk** eller **inntekt**. Du kan legge til en kategori fra hvilket som helst av disse stedene:
- **Innstillinger → Kategoriene dine → Legg til kategori**;
- lenken **Legg til egen kategori** under Hvor pengene gikk;
- lenken **Legg til inntektskategori** over inntektsbetalingene dine;
- **Ny inntektskategori…** nederst i kategorilisten for en inntektsbetaling. Den flytter den betalingen til den nye kategorien.

Dine egne kategorier vises i alle diagrammer, lister og eksporter akkurat som de innebygde.

### Hva skjer hvis jeg sletter en av kategoriene mine?
- Forbruket i den flyttes til **Annet**.
- Inntektsbetalingene i den flyttes til **Ekstrainntekt**.

Før noe slettes, får du vite hvor mange transaksjoner som blir flyttet.

---

## Mål og budsjetter

### Hva slags mål kan jeg sette?
Trykk på **Sett et mål** for å legge til en av typene:
- **Forbruksbudsjett:** en grense per uke, måned eller år for en kategori, ett budsjett per kategori. Det sammenlignes med uken, måneden eller året der slutten av de valgte datoene dine faller.
- **Sparemål:** et navngitt målbeløp med en startdato og en valgfri sluttdato. Du kan ha opptil tre. Penger satt inn på sparing mellom disse datoene teller mot dem. Hvis du har mer enn ett sparemål, fylles det eldste først.

En tynn linje på hvert måls fremdriftslinje viser hvor du ville vært i jevnt tempo. Du kan redigere eller slette et mål når som helst.

---

## Kontoer

### Kan jeg holde ulike bankkontoer adskilt?
Ja. Du kan ha opptil 12 kontoer:
- legg til en med **+**-knappen øverst;
- velg en konto når du importerer, slik at kontoutskriftene blir værende med den;
- gi hver konto et navn i Innstillinger.

### Kan jeg se alle kontoene mine samlet?
Ja. **Kombiner kontoer** viser dem som én, og **Skill kontoer** deler dem opp igjen. Du kan også vise eller skjule hver konto. Hvis kontoene dine er i ulike valutaer, blir du bedt om en vekselkurs for hver når du kombinerer, og alt vises i én valuta etter disse kursene. Det som er lagret på hver konto, endres ikke, og med **Endre kurser** kan du oppdatere kursene. For å se en konto i en annen valuta bruker du knappen med to mynter og piler ved siden av navnet (**Kopi i en annen valuta**): velg valutaen, skriv inn kursen, og det opprettes en kopi av kontoen med alle beløp omregnet. Den opprinnelige kontoen forblir uendret.

### Hva skjer hvis jeg fjerner en konto?
Transaksjonene på den slettes sammen med den. Du blir bedt om å bekrefte først.

---

## Tilpasning (Innstillinger)

### Hva kan jeg endre i Innstillinger?
Åpne Innstillinger med tannhjulknappen i menyen (tre prikker) øverst i oversikten.

| Innstilling | Hva du kan endre |
|---|---|
| **Språk** | Hvilket som helst av appens språk, hvert vist på sitt eget språk med et flagg, eller **Automatisk** for å følge telefonen din. Språk som skrives fra høyre mot venstre, som arabisk, vises fra høyre mot venstre. Datoer og beløp følger språket. |
| **Fargetema** | **Natt** (mørk plommefarget bakgrunn med klare farger) eller **Dag** (myk lys bakgrunn, lett å lese i dagslys). |
| **Størrelse på grensesnittet** | Tekst, diagrammer og knapper i størrelsen Liten, Standard, Stor eller Ekstra stor. |
| **Oppsett av oversikten** | Flytt seksjoner opp eller ned, skjul dem du ikke bruker, eller velg **Tilbakestill rekkefølge**. Med knappen **Ordne seksjoner** kan du også endre rekkefølgen på seksjonene direkte i oversikten. |
| **Kategorimerker** | Vis kategorier som farger, ikoner eller begge deler på knapper, i forklaringer, verktøytips og i transaksjonslisten. Diagrammer bruker alltid farger. |
| **Kategoriene dine** | Legg til, rediger eller slett dine egne kategorier. |
| **Kategorifarger** | Gi en hvilken som helst kategori en ny farge fra fargeprøver, et fargehjul eller en fargekode. Endringen gjelder overalt, i begge temaene. Du får en advarsel hvis to kategorier blir vanskelige å skille fra hverandre. **Tilbakestill alle farger** henter tilbake standardfargene. |
| **Kontoer** | Gi kontoer nytt navn eller fjern dem. |
| **Applogo** | Fire logoer: Årvåken lommebok, Pengeskive, WW-puls og Forbrukslinse. På en telefon er logoen du velger, også ikonet på startskjermen. Hver finnes i farger og ensfarget. Ikonet på startskjermen endres når du går ut av appen. |
| **Applås** | Hvordan du låser opp appen (se «Sikkerhet» nedenfor). |
| **Dataene dine** | **Slett alle dataene mine** (se nedenfor). |
| **Tilbakestill appen** | Setter alle innstillinger tilbake til standard og fjerner kategoriene du har lagt til (innholdet flyttes til innebygde kategorier). Transaksjonene, kontoene og målene dine beholdes. |

Hvilken som helst valuta i verden kan brukes. Importen setter den når filen viser hvilken valuta den er i (en OFX-fil, en valutakolonne, valutaen i et kolonnenavn eller i tallformatet, eller symboler som € eller ₹ ved beløpene). Du kan også velge **Valuta** under **Bruk dine egne data** i oversikten. Hvis en import inneholder kontoutskrifter i mer enn én valuta, eller i en annen valuta enn dataene dine, tilbyr gjennomgangsskjermen å regne dem om: velg valutaen som skal brukes, og skriv inn en kurs for hver av de andre, for eksempel den banken din brukte. Kurser slås ikke opp på nettet. Omregning av dataene dine til en ny valuta regner også om budsjettene og målene dine, og kursen du sist brukte, foreslås neste gang. Hvis du velger **Ikke konverter**, går beløp i hver annen valuta til en egen konto i den valutaen, så ulike valutaer legges aldri sammen. Budsjetter og mål forblir i hovedvalutaen din.

### Hvorfor er kategorifargene som de er?
Standardfargene ble valgt ved et datasøk slik at hver kategori ser så forskjellig ut fra alle de andre som mulig, i begge temaene. Det gjelder også for personer med rød-grønn fargeblindhet. Kategoriene har også ikoner og navn, så du trenger aldri å stole på farge alene.

---

## Eksport

### Kan jeg få dataene mine ut av Wallet Watch?
Ja. Trykk på **Del eller eksporter**, og velg:
- **Hva som skal tas med:** transaksjoner, diagrammer og mål;
- **Format:** PDF-rapport, bilde (PNG), CSV-fil, Excel-arbeidsbok eller OpenDocument-regneark.

På en telefon spør Android hvor filen skal lagres. Vil du heller sende den rett til en annen app, for eksempel e-post eller en meldingsapp, trykker du på **Del til en app**.

### Er eksporterte filer beskyttet?
**Nei.** En eksportert fil er en vanlig fil, uansett hvor du lagrer den. Den er ikke kryptert og er ikke dekket av applåsen. Behandle den som en kontoutskrift på papir: oppbevar den et trygt sted, og slett den når du ikke trenger den lenger. Det samme gjelder en fil du deler: appen du deler den med, får en vanlig kopi.

---

## Datalagring og personvern

### Hvor lagres dataene mine?
Bare på telefonen din, i Wallet Watchs eget private lager, som andre apper ikke kan lese. Wallet Watch har ingen servere, og ingenting lastes noen gang opp.

### Kan Wallet Watch sende dataene mine noe sted?
Nei. Appen har ikke Androids internettillatelse, så Android selv blokkerer enhver tilkobling appen måtte prøve å opprette. Som en ekstra beskyttelse blokkerer sikkerhetspolicyen for siden inne i appen også nettverksforespørsler. Appen bruker telefonens egen skrifttype, og PDF-leseren og språkflaggene er innebygd i den, så ingenting lastes ned mens du bruker den.

### Kommer dataene mine med i telefonens sikkerhetskopier?
Nei. Sikkerhetskopiering til skyen og overføring fra telefon til telefon er slått av for Wallet Watch, så dataene dine kan ikke forlate telefonen i en sikkerhetskopi.

**Husk:** siden det ikke finnes noen sikkerhetskopi, kopieres dataene dine ingen andre steder. Hvis du mister eller tilbakestiller telefonen, er de borte. Hvis du vil ha en kopi, eksporterer du dem og oppbevarer eksporten trygt (se «Er eksporterte filer beskyttet?»).

### Hvilke data lagrer Wallet Watch?
- **Importerte data:** transaksjonene, kontoene, kategoriene, budsjettene og målene dine.
- **Visningsinnstillinger:** språk, tema, størrelse, oppsett, merker og farger.

Begge deler lagres kryptert (se neste seksjon).

Selve kontoutskriftfilene lagres ikke. Wallet Watch leser transaksjonene fra dem, og de opprinnelige filene blir værende der du valgte dem fra.

### Samler Wallet Watch inn analysedata eller viser reklame?
Nei. Det er ingen sporing, ingen analyse, ingen reklame og ingen krasjrapportering.

---

## Kryptering

### Er dataene mine kryptert?
Ja. Alt Wallet Watch lagrer, krypteres før det skrives til lageret: transaksjonene, kontoene, kategoriene, budsjettene, målene og innstillingene dine.

### Hvordan krypteres de?
- **Algoritme:** AES-256-GCM, en utbredt standard. AES-256 holder dataene hemmelige. GCM oppdager også om den lagrede filen er endret, så endrede data avvises i stedet for å lastes inn.
- **Nøkkel:** en tilfeldig datanøkkel på 256 bit, laget på telefonen din når du setter opp app-låsen.
  - Den lagres aldri som den er. Den holdes låst av koden eller mønsteret ditt og av telefonens skjermlås, og finnes bare i minnet mens appen er låst opp.
  - Disse låsene bruker nøkler i Androids nøkkellager (Android Keystore), som på de fleste telefoner er beskyttet av sikker maskinvare, adskilt fra resten av systemet.
  - Kodelåsen virker bare mens telefonen er låst opp. Når telefonen er låst, kan dataene ikke dekrypteres, heller ikke av Wallet Watch.
- **Ny tilfeldighet ved hver lagring:** hver lagring krypteres med en ny tilfeldig verdi, så de samme dataene lagret to ganger gir aldri den samme krypterte filen.

### Hvis noen kopierer filene fra telefonen min, kan de lese dataene mine?
Nei. De ville bare få krypterte data. Uten koden, mønsteret eller skjermlåsen din, og uten nøkler som ikke kan tas ut av telefonens nøkkellager, kan de ikke dekrypteres.

### Blir appkoden eller mønsteret mitt lagret?
Aldri. I stedet er det den som låser datanøkkelen:
- koden eller mønsteret kjøres først gjennom PBKDF2-SHA256 med et tilfeldig salt, stilt inn slik at hvert forsøk tar omtrent 0,7 sekunder på telefonen din, noe som gjør gjetting tregt;
- deretter forsegles resultatet med HMAC-SHA256 ved hjelp av en andre nøkkel, som ligger i Android Keystore og ikke kan eksporteres.

Datanøkkelen låses med det resultatet. Gjetting kan derfor bare skje på telefonen din, ett tregt forsøk om gangen, og uten riktig kode eller mønster kan datanøkkelen ikke gjenopprettes, heller ikke av noen med full kontroll over telefonen.

### Hvordan er opplåsing med fingeravtrykk eller ansikt beskyttet?
Telefonens sikre maskinvare sjekker selv fingeravtrykket, ansiktet eller skjermlåsen din og gir først da fra seg nøkkelen som åpner dataene dine, så det holder ikke å forfalske en «vellykket»-melding på en manipulert telefon. Telefonen begrenser også gjentatte feil forsøk. Hvis du låser opp med fingeravtrykk og fjerner skjermlåsen på telefonen, sletter Android den nøkkelen, og dataene kan ikke åpnes igjen.

### Hva skjer med krypteringen når jeg sletter dataene mine?
Sletting av data skjer i to trinn:
1. Hver kopi av de krypterte filene overskrives med tilfeldige byte og slettes deretter.
2. Datanøkkelen erstattes med en ny.

Telefonens lager kan noen ganger beholde gamle fragmenter selv etter at en fil er overskrevet. Men når nøkkelen er borte, kan ingen gjenværende fragmenter noen gang dekrypteres. Hvis du har valgt å beholde innstillingene dine, lagres de på nytt under en helt ny nøkkel.

---

## Sikkerhet

### Hvordan låser jeg appen?
Wallet Watch åpnes alltid låst. Første gang velger du hvordan den skal låses opp:
- **fingeravtrykk eller ansikt**, med telefonens skjermlås som reserve;
- **en kode** bare for Wallet Watch, 6 til 8 sifre (enkle koder som 123456 godtas ikke);
- **et mønster** bare for Wallet Watch, som kobler sammen minst 6 prikker.

Du kan endre dette senere under **Innstillinger → Applås**. Du blir først bedt om å bekrefte at det er deg.

### Når låses den igjen?
Så snart du forlater appen: bytter app, går til startskjermen eller slår av skjermen. Den forblir låst opp en kort stund mens du velger filer å importere eller hvor en eksport skal lagres. Det samme gjelder mens delingslisten er åpen. Hvis du bruker tilbake i oversikten, blir du spurt om du vil **Avslutt** appen eller **Lås** den, slik at den forblir åpen bak låsen.

### Hva om noen fortsetter å gjette koden eller mønsteret mitt?
Etter 5 feil forsøk må du vente etter hvert nye feil forsøk. Den første ventetiden er 30 sekunder, og hver påfølgende dobles, opptil omtrent 32 minutter. Å endre klokken på telefonen gjør ikke ventetiden kortere. Hvert forsøk krever også bevisst ekstra arbeid, så gjetting forblir tregt selv for noen som kommer seg forbi ventetidene.

### Jeg har glemt koden eller mønsteret mitt. Hva nå?
Trykk på **Glemt koden?** eller **Glemt mønsteret?** på låseskjermen:
- **Hvis telefonen din har skjermlås:** bekreft med den at det er deg, og velg deretter en ny måte å låse opp på. Dataene dine blir værende.
- **Hvis telefonen din ikke har skjermlås:** den eneste måten å komme inn igjen på er å slette forbruksdataene dine og begynne på nytt. Dette kan ikke angres.

### Kan noen ta et skjermbilde av økonomien min?
Nei. Skjermbilder og skjermopptak er blokkert i Wallet Watch, og appen vises tom i oversikten over nylige apper. Wallet Watch skjuler også andre appers flytende vinduer mens den er åpen, slik at de ikke kan tegnes over den for å lure deg til å trykke på noe.

### Kan andre apper eller nettsteder komme seg inn i Wallet Watch?
Nei. Bare Wallet Watchs egen innebygde side kan kjøre inne i appen. Lenker til andre sider og tilgang til andre filer er blokkert. Filer du velger å importere, leses bare av appens egen kode.

### Hvordan sletter jeg alt?
Gå til **Innstillinger → Dataene dine → Slett alle dataene mine**. Dette sletter transaksjonene, kontoene, kategoriene og målene dine permanent og sikkert, som beskrevet i «Hva skjer med krypteringen når jeg sletter dataene mine?». Du kan også krysse av for **Tilbakestill også innstillingene mine** for å fjerne tema, størrelse, oppsett, merker og kategorifarger også. Dette kan ikke angres.

Avinstallering av Wallet Watch sletter også alle dataene og nøklene.

---

## Nettversjonen

### Finnes det en versjon som kjører i en nettleser?
Wallet Watch startet som en nettside, og den versjonen fungerer fortsatt i en nettleser. Men beskyttelsen i telefonappen gjelder ikke der:
- ingen applås;
- ingen Keystore-kryptering;
- ingen blokkering av skjermbilder.

I en nettleser blir dataene dine værende i nettleserens eget lager på datamaskinen din og sendes ingen steder, men de er ikke kryptert. Bruk Android-appen for ekte økonomiske data.

---

## Få hjelp

### Hvor kan jeg se hva som er endret i hver versjon?
Versjonsnummeret står nederst i Innstillinger. Endringsloggen (changelog) på prosjektets GitHub-side viser hver endring i hver versjon.

### Er kildekoden til Wallet Watch offentlig?
Ja. Hele kildekoden er tilgjengelig på GitHub under PolyForm Noncommercial License 1.0.0. Du kan fritt bruke, endre og dele den til personlig bruk, forskning og andre ikke-kommersielle formål, men du kan ikke selge den eller tjene penger på den på annen måte. Den bruker to tredjepartsbiblioteker, som begge er innebygd i appen og beholder sine egne lisenser: Mozillas pdf.js for å lese PDF-er (Apache License 2.0) og flag-icons for språkflaggene (MIT License).
