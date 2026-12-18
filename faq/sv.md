# Wallet Watch: Vanliga frågor

## Grunderna

### Vad är Wallet Watch?
Wallet Watch är en privat översikt över dina utgifter. Du importerar dina kontoutdrag, och appen visar vart dina pengar tar vägen: utgifter per kategori, månad för månad och vecka för vecka, jämfört med dina inkomster. Du kan också följa budgetar och sparmål.

### Behöver jag ett konto eller en prenumeration?
Nej. Det finns ingen registrering, inget konto och ingen prenumeration. Wallet Watch är gratis och fungerar helt och hållet på din telefon.

### Ansluter appen till min bank?
Nej. Wallet Watch ansluter aldrig till din bank eller till något annat. Du laddar själv ner kontoutdragen från din bank och väljer vilka du vill importera.

### Vilka telefoner fungerar appen på?
Android 11 eller senare. Den installeras med APK-filen från projektets sida med versioner på GitHub, och senare versioner installeras som uppdateringar utan att du förlorar dina data.

### Vad visar exempeldatan?
Tills du importerar dina egna kontoutdrag visar översikten påhittade siffror så att du kan se hur allt fungerar. En etikett med ”Exempeldata” bredvid varje avsnitts rubrik påminner dig om det. När du importerar dina egna kontoutdrag ersätts exempeldatan.

---

## Importera dina kontoutdrag

### Vilka filer kan jag importera?
- **PDF-kontoutdrag**, även lösenordsskyddade.
- **CSV-filer** som du laddat ner från din bank.
- **Excel-filer** (.xlsx) som du laddat ner från din bank. En gammal .xls-fil behöver först sparas som .xlsx eller CSV.
- **OFX-, QFX- och QBO-filer**, den nedladdning som många banker erbjuder för Quicken, QuickBooks eller Microsoft Money. Datum, belopp och om pengar kommer in eller går ut läses exakt från de här filerna.
- **QIF-filer**, det äldre Quicken-formatet som många banker fortfarande erbjuder.

Du kan välja upp till 12 filer åt gången. Varje fil får vara upp till 20 MB.

### Hur importerar jag?
Tryck på **Importera** högst upp i översikten och välj dina filer. På en dator kan du också släppa filer var som helst på sidan. CSV-, OFX- eller QIF-data kan du också klistra in i rutan under **Använd dina egna data** och sedan trycka på **Läs in inklistrade data**.

### Kan jag kontrollera vad som importeras innan det sparas?
Ja. Varje import öppnar en granskningsvy med de transaktioner som hittats, och inget sparas förrän du bekräftar. I den vyn kan du:
- bocka av transaktioner du inte vill ha;
- rätta en kategori som gissats fel;
- välja vilket konto transaktionerna ska till;
- välja **Lägg till i min data** eller **Ersätt min data**.

### Vad händer med en lösenordsskyddad PDF?
Wallet Watch frågar efter lösenordet. Välj **Öppna** för att läsa filen, eller **Hoppa över filen** för att utesluta den och fortsätta med de andra. Lösenordet används bara för att öppna filen. Det sparas aldrig.

### Kan jag avbryta en import halvvägs?
Ja. Stäng fönstret ”Läser kontoutdrag” eller använd telefonens bakåtgest. Läsningen stoppas direkt och inget från den importen sparas.

### Vad händer om jag importerar samma kontoutdrag två gånger?
Wallet Watch känner igen transaktioner som redan finns i dina data, även sådana du har bytt namn på. De markeras i granskningsvyn och lämnas avbockade, så inget läggs till två gånger.

### Varför kan appen inte läsa vissa PDF-filer?
Inskannade kontoutdrag, alltså bilder av sidor, innehåller ingen text som Wallet Watch kan läsa. Ladda i stället ner kontoutdraget som PDF-, CSV-, Excel-, OFX- eller QIF-fil från din bank.

### Vad behöver en CSV- eller Excel-fil?
Varje transaktion behöver ett datum, en beskrivning och ett belopp:
- en kolumn för butik eller mottagare kan ersätta beskrivningen;
- en kolumn för uttag kan ersätta beloppet;
- om filen har en kategorikolumn använder Wallet Watch den; annars gissas varje kategori utifrån beskrivningen;
- i en Excel-fil läses varje blad med de här kolumnerna, och rader ovanför kolumnnamnen hoppas över.

### Hur räknas inkomster ut?
Pengar som kommer in sorteras som **Lön** och **Extraknäck**, eller i inkomstkategorier som du skapar själv. En del pengar som kommer in räknas inte som inkomst:
- **Överföringar och kortbetalningar** räknas inte som inkomst.
- **Återbetalningar** är inte heller inkomster. Var och en minskar utgifterna i kategorin för det som köptes.
- **Sparränta** räknas inte. Varje import berättar hur många räntebetalningar den hoppade över, så att du kan lägga till dem själv om du vill att de ska räknas.

### Kan jag lägga till transaktioner för hand?
Ja. Under **Använd dina egna data** kan du med **Lägg till utgift eller inkomst** föra in en utgift, en inkomst eller en återbetalning. Du väljer datum, beskrivning, kategori och belopp, och konto om du har fler än ett.

---

## Använda översikten

### Hur väljer jag vilka datum som visas?
Använd knapparna högst upp: **30 dagar**, **3 månader**, **6 månader**, **12 månader**, **I år** eller **Allt**. Du kan också skriva in egna start- och slutdatum. Alla delar av översikten uppdateras.

### Hur döljer eller visar jag kategorier?
Tryck på kategorietiketterna högst upp i översikten. En dold kategori utesluts från alla diagram och summor tills du trycker på den igen.

### Vad visar varje avsnitt?

**Största utgifter**
Dina fyra största utgiftskategorier under de valda datumen, var och en med sin andel av utgifterna och sitt belopp per vecka. Dina totala utgifter, dina snitt per månad och per vecka och din största kategori visas vid **Utgifter per månad och kategori**.

**Mål**
Dina utgiftsbudgetar och sparmål, var och en med sina framsteg. Se ”Mål och budgetar” längre ner.

**Utgifter per månad och kategori**
Ett staplat stapeldiagram för varje månad:
- Håll pekaren över eller tryck på en månad för att se hur den fördelar sig.
- Tryck på en kategori ovanför diagrammet för att dölja eller visa den.
- Den röda streckade linjen är dina inkomster. En brytare bredvid ”Inkomster” visar eller döljer linjen.

**Inkomster**
Pengar som kommer in jämfört med allt du har spenderat:
- fyra rutor: Inkomster, Spenderat, Över och andelen av inkomsten du behöll;
- ett cirkeldiagram med varje inkomsttyps andel av dina inkomster (tryck på eller håll pekaren över en sektor eller rad för att markera den);
- **Visa diagram**: ett inkomstdiagram månad för månad;
- **Visa transaktioner**: dina inbetalningar, där du kan ändra kategorin för varje betalning eller skapa en ny inkomstkategori.

**Vart pengarna tog vägen**
Varje kategoris andel av dina utgifter. Växla mellan vyerna **Cirkel**, **Stapel** och **Rutor**, och tryck på en kategori för att se dess transaktioner.

**Veckoöversikt**
Utgifterna vecka för vecka, med din snittvecka och dina inkomster markerade. Den visar också snittutgiften för varje veckodag och hur mycket som blir över per vecka. Veckorna går från måndag till söndag.

**Vecka för vecka**
Dina senaste hela veckor (upp till åtta), var och en uppdelad per kategori och jämförd med din snittvecka:
- veckor över snittet visas i rött, med hur mycket mer du spenderade;
- veckor under snittet visas i grönt, med hur mycket mindre du spenderade.

**Transaktioner**
Alla transaktioner under de valda datumen. Du kan:
- söka i beskrivningarna;
- filtrera på kategori;
- ändra kategorin för vilken transaktion som helst;
- byta namn på en transaktion (se nedan).

### Kan jag byta namn på en transaktion?
Ja. Byt namn på en enda transaktion, eller bocka i **Byt även namn på liknande transaktioner** för att byta namn på alla transaktioner vars beskrivning innehåller den text du väljer. Du kan till exempel byta namn på alla laddningar av ett resekort i ett enda steg.

---

## Kategorier

### Vilka kategorier finns från början?
**Utgifter:** Mat, Transport, Nöje, Prenumerationer, Shopping, Räkningar, Hälsa, Boende, Sparande, Investeringar, Lån, Kreditkort och Övrigt.
**Inkomster:** Lön och Extraknäck.

### Kan jag skapa egna kategorier?
Ja. Du kan skapa upp till 30, var och en med eget namn, egen ikon och egen färg. När du skapar en väljer du om den gäller **Utgifter** eller **Inkomster**. Du kan lägga till en kategori från vilken som helst av de här platserna:
- **Inställningar → Dina kategorier → Lägg till kategori**;
- länken **Lägg till en egen kategori** under Vart pengarna tog vägen;
- länken **Lägg till en inkomstkategori** ovanför dina inbetalningar;
- **Ny inkomstkategori…** längst ner i kategorilistan för en inbetalning. Då flyttas den betalningen till den nya kategorin.

Dina egna kategorier syns i alla diagram, listor och exporter, precis som de inbyggda.

### Vad händer om jag tar bort en av mina kategorier?
- Dess utgifter flyttas till **Övrigt**.
- Dess inbetalningar flyttas till **Extraknäck**.

Innan något tas bort får du veta hur många transaktioner som kommer att flyttas.

---

## Mål och budgetar

### Vilka slags mål kan jag sätta?
Tryck på **Sätt ett mål** för att lägga till någon av de två sorterna:
- **Utgiftsbudget:** en gräns för en kategori per vecka, månad eller år, en budget per kategori. Den jämförs med den vecka, månad eller det år som innehåller slutet av de valda datumen.
- **Sparmål:** ett namngivet målbelopp med ett startdatum och ett valfritt slutdatum. Du kan ha upp till tre. Pengar som sätts in i Sparande mellan de datumen räknas mot dem. Har du fler än ett sparmål fylls det äldsta först.

En tunn linje i förloppsstapeln för varje mål visar var du skulle vara med en jämn takt. Du kan redigera eller ta bort ett mål när som helst.

---

## Konton

### Kan jag hålla olika bankkonton isär?
Ja. Du kan ha upp till 12 konton:
- lägg till ett med knappen **+** högst upp;
- välj ett konto när du importerar, så att dess kontoutdrag stannar där;
- namnge varje konto i Inställningar.

### Kan jag se alla mina konton tillsammans?
Ja. **Slå ihop konton** visar dem som ett, och **Dela upp konton** delar upp dem igen. Du kan också visa eller dölja varje konto. Om dina konton är i olika valutor ber sammanslagningen om en växelkurs för var och en och visar allt i en valuta med de kurserna. Det som sparats på varje konto ändras inte, och med **Ändra kurser** kan du uppdatera kurserna. För att se ett konto i en annan valuta, använd knappen med två mynt och pilar bredvid dess namn (**Kopiera i annan valuta**): välj valuta, ange kursen, så skapas en kopia av kontot med alla belopp omräknade. Originalet förblir som det var.

### Vad händer om jag tar bort ett konto?
Dess transaktioner raderas tillsammans med det. Du ombeds bekräfta först.

---

## Gör den till din (Inställningar)

### Vad kan jag ändra i Inställningar?
Öppna Inställningar med kugghjulsknappen i menyn (tre prickar) högst upp i översikten.

| Inställning | Vad du kan ändra |
|---|---|
| **Språk** | Vilket som helst av appens språk, vart och ett på sitt eget språk med en flagga, eller **Automatiskt** för att följa telefonen. Språk som skrivs från höger till vänster, som arabiska, visas så. Datum och belopp följer språket. |
| **Färgschema** | **Natt** (en mörk plommonfärgad bakgrund med klara färger) eller **Dag** (en mjuk ljus bakgrund som är lätt att läsa i dagsljus). |
| **Storlek på gränssnittet** | Text, diagram och knappar i Liten, Standard, Stor eller Extra stor. |
| **Översiktens layout** | Flytta avsnitt uppåt eller nedåt, dölj avsnitt du inte använder, eller tryck på **Återställ ordning**. Du kan också ordna om avsnitten direkt i översikten med knappen **Ordna avsnitt**. |
| **Kategorimärken** | Visa kategorier som färger, ikoner eller båda i etiketterna, förklaringarna, informationsrutorna och transaktionslistan. Diagram använder alltid färg. |
| **Dina kategorier** | Lägg till, redigera eller ta bort dina egna kategorier. |
| **Kategorifärger** | Ge vilken kategori som helst en ny färg, från färgrutorna, färghjulet eller en färgkod. Ändringen gäller överallt, i båda schemana. Om två kategorier blir svåra att skilja åt får du en varning. **Återställ alla färger** går tillbaka till standardfärgerna. |
| **Konton** | Byt namn på eller ta bort konton. |
| **Applogotyp** | Fyra logotyper: Vaksam plånbok, Pengaurtavla, WW-puls och Utgiftslupp. På telefonen är logotypen du väljer också din ikon på hemskärmen. Var och en finns i färg och i monokrom. Ikonen på hemskärmen byts när du lämnar appen. |
| **Applås** | Hur du låser upp appen (se ”Säkerhet” nedan). |
| **Dina data** | **Radera all min data** (se nedan). |
| **Återställ appen** | Återställer alla inställningar till standard och tar bort kategorierna du har lagt till (innehållet flyttas till inbyggda kategorier). Dina transaktioner, konton och mål sparas. |

Alla världens valutor kan användas. En import ställer in valutan när filen visar vilken valuta den är i (en OFX-fil, en valutakolumn, en valuta i ett kolumnnamn eller talformat, eller symboler som € eller ₹ bredvid beloppen). Du kan också välja **valutan** under **Använd dina egna data** i översikten. Om en import har kontoutdrag i mer än en valuta, eller i en annan valuta än dina data, erbjuder granskningsvyn att räkna om dem: välj valutan som ska användas och ange kursen för var och en av de andra, till exempel den som din bank använde. Kurserna hämtas inte på nätet. När dina data räknas om till en ny valuta räknas även budgetar och mål om, och den senaste kursen du använde föreslås nästa gång. Om du väljer **Räkna inte om** hamnar beloppen i varje annan valuta på ett eget konto i den valutan, så olika valutor läggs aldrig ihop. Budgetar och mål stannar i din huvudvaluta.

### Varför har kategorierna just de här färgerna?
Standardfärgerna valdes med en datorsökning så att varje kategori ser så olik alla andra ut som möjligt, i båda schemana, även för personer med röd-grön färgblindhet. Kategorierna har också ikoner och namn, så du behöver aldrig förlita dig på enbart färg.

---

## Exportera

### Kan jag få ut mina data ur Wallet Watch?
Ja. Tryck på **Dela eller exportera** och välj:
- **Vad som ska tas med:** transaktioner, diagram och mål;
- **Formatet:** en PDF-rapport, en bild (PNG), en CSV-fil, en Excel-arbetsbok eller ett OpenDocument-kalkylark.

På telefonen frågar Android var filen ska sparas. Vill du skicka den direkt till en annan app, till exempel e-post eller en chattapp, trycker du på **Dela till en app**.

### Är exporterade filer skyddade?
**Nej.** En exporterad fil är en vanlig fil var du än sparar den. Den är inte krypterad och skyddas inte av applåset. Behandla den som ett kontoutdrag på papper: förvara den säkert och radera den när du inte längre behöver den. Detsamma gäller en fil du delar: appen du delar den med får en vanlig kopia.

---

## Datalagring och integritet

### Var lagras mina data?
Bara på din telefon, i Wallet Watchs egen privata lagring som andra appar inte kan läsa. Wallet Watch har inga servrar, och inget laddas någonsin upp.

### Kan Wallet Watch skicka mina data någonstans?
Nej. Appen har inte Androids behörighet för internet, så Android blockerar själv varje anslutning som appen skulle kunna försöka göra. Som ett andra skydd har sidan i appen en säkerhetspolicy som också blockerar nätverksanrop. Appen använder telefonens eget typsnitt, och PDF-läsaren och språkflaggorna är inbyggda i den, så inget laddas ner medan du använder den.

### Ingår mina data i telefonens säkerhetskopior?
Nej. Säkerhetskopiering till molnet och överföring mellan telefoner är avstängt för Wallet Watch, så dina data kan inte lämna telefonen i en säkerhetskopia.

**Tänk på:** eftersom det inte finns någon säkerhetskopia kopieras dina data inte någon annanstans. Om du tappar bort eller återställer telefonen är de borta. Exportera en kopia om du vill ha en, och förvara den säkert (se ”Är exporterade filer skyddade?”).

### Vilka data sparar Wallet Watch?
- **Importerade data:** dina transaktioner, konton, kategorier, budgetar och mål.
- **Visningsinställningar:** språk, schema, storlek, layout, märken och färger.

Båda lagras krypterade (se nästa avsnitt).

Själva filerna med kontoutdrag sparas inte. Wallet Watch läser ut transaktionerna ur dem, och originalfilerna ligger kvar där du valde dem.

### Samlar Wallet Watch in statistik eller visar annonser?
Nej. Ingen spårning, ingen användningsstatistik, inga annonser och inga kraschrapporter.

---

## Kryptering

### Är mina data krypterade?
Ja. Allt som Wallet Watch sparar krypteras innan det skrivs till lagringen: dina transaktioner, konton, kategorier, budgetar, mål och inställningar.

### Hur krypteras de?
- **Algoritmen:** AES-256-GCM, en mycket använd standard. AES-256 håller data hemliga. GCM upptäcker dessutom om den sparade filen har manipulerats, så att ändrade data avvisas i stället för att läsas in.
- **Nyckeln:** en slumpmässig datanyckel på 256 bitar, skapad på telefonen när du ställer in applåset.
  - Den sparas aldrig som den är. Den hålls låst av din kod eller ditt mönster och av telefonens skärmlås, och finns bara i minnet medan appen är upplåst.
  - De låsen använder nycklar i Androids nyckellager (Android Keystore), som på de flesta telefoner skyddas av säker hårdvara, skild från resten av systemet.
  - Kodlåset fungerar bara medan telefonen är upplåst. När telefonen är låst kan data inte dekrypteras, inte ens av Wallet Watch.
- **Ny slump vid varje sparning:** varje sparning krypteras med ett nytt slumpvärde, så att spara samma data två gånger ger aldrig samma krypterade fil.

### Kan någon läsa mina data om de kopierar filerna från min telefon?
Nej. De skulle bara få krypterade data. Utan din kod, ditt mönster eller skärmlås, och utan nycklar som inte kan tas ut ur telefonens nyckellager, kan de inte dekrypteras.

### Sparas min kod eller mitt mönster för appen?
Aldrig. I stället är det den som låser datanyckeln:
- koden eller mönstret körs först genom PBKDF2-SHA256 med ett slumpmässigt salt, inställt så att varje försök tar ungefär 0,7 sekunder på din telefon, vilket gör gissning långsam;
- resultatet förseglas sedan med HMAC-SHA256, med en andra nyckel som finns i Androids nyckelarkiv och inte kan exporteras.

Datanyckeln låses med det resultatet. Gissningar kan alltså bara göras på din telefon, ett långsamt försök i taget, och utan rätt kod eller mönster kan datanyckeln inte återskapas, inte ens av någon med full kontroll över telefonen.

### Hur förblir upplåsning med fingeravtryck eller ansikte säker?
Telefonens säkra hårdvara kontrollerar själv ditt fingeravtryck, ansikte eller skärmlås och lämnar först då ut nyckeln som öppnar dina data, så att fejka ett "lyckades"-meddelande på en manipulerad telefon räcker inte. Telefonen begränsar också upprepade felaktiga försök. Om du låser upp med fingeravtryck och tar bort telefonens skärmlås raderar Android den nyckeln, och data kan inte öppnas igen.

### Vad händer med krypteringen när jag raderar mina data?
Att radera dina data sker i två steg:
1. Varje kopia av de krypterade filerna skrivs över med slumpmässiga byte och raderas sedan.
2. Datanyckeln ersätts med en ny.

Telefonens lagring kan ibland behålla gamla fragment efter att en fil skrivits över. Men när nyckeln väl är borta kan inget kvarvarande fragment någonsin dekrypteras. Om du valde att behålla dina inställningar sparas de igen med en helt ny nyckel.

---

## Säkerhet

### Hur låser jag appen?
Wallet Watch öppnas alltid låst. Första gången väljer du hur du ska låsa upp:
- **Fingeravtryck eller ansikte**, med telefonens skärmlås som reserv;
- **En kod** bara för Wallet Watch, 6 till 8 siffror (enkla koder som 123456 avvisas);
- **Ett mönster** bara för Wallet Watch, som förbinder minst 6 punkter.

Du kan ändra det senare under **Inställningar → Applås**. Du ombeds först bekräfta att det är du.

### När låses den igen?
Så fort du lämnar appen: när du byter app, går till hemskärmen eller stänger av skärmen. Den förblir upplåst en kort stund medan du väljer filer att importera eller var en export ska sparas. Detsamma gäller medan delningslistan är öppen. När du använder Bakåt i översikten får du frågan om du vill **Avsluta** appen eller **Lås** den, vilket håller den öppen bakom låset.

### Vad händer om någon hela tiden gissar på min kod eller mitt mönster?
Efter 5 felaktiga försök följs varje nytt fel av en väntetid. Den första väntetiden är 30 sekunder, och varje följande fördubblas, upp till cirka 32 minuter. Att ändra telefonens klocka förkortar inte väntetiden. Varje försök kräver också avsiktligt extra arbete, så gissning förblir långsam även för den som tar sig förbi väntetiderna.

### Jag har glömt min kod eller mitt mönster. Vad gör jag?
Tryck på **Glömt koden?** eller **Glömt mönstret?** på låsskärmen:
- **Om telefonen har ett skärmlås:** bekräfta med det och välj sedan ett nytt sätt att låsa upp. Dina data finns kvar.
- **Om telefonen inte har något skärmlås:** det enda sättet att komma in igen är att radera dina utgiftsdata och börja om. Det går inte att ångra.

### Kan någon ta en skärmbild av min ekonomi?
Nej. Skärmbilder och skärminspelning är blockerade i Wallet Watch, och appen visas tom i vyn med senaste appar. Medan Wallet Watch är öppen döljer den också andra appars flytande fönster, så att de inte kan läggas ovanpå för att lura dig att trycka på något.

### Kan andra appar eller webbplatser ta sig in i Wallet Watch?
Nej. Bara Wallet Watchs egen inbyggda sida kan köras i appen. Länkar till andra sidor och åtkomst till andra filer är blockerade. Filer du väljer att importera läses bara av appens egen kod.

### Hur raderar jag allt?
Gå till **Inställningar → Dina data → Radera all min data**. Det raderar permanent och säkert dina transaktioner, konton, kategorier och mål, så som beskrivs under ”Vad händer med krypteringen när jag raderar mina data?”. Bocka i **Återställ även mina inställningar** för att också rensa schema, storlek, layout, märken och kategorifärger. Det går inte att ångra.

Att avinstallera Wallet Watch raderar också alla dess data och nycklar.

---

## Webbversionen

### Finns det en version som fungerar i en webbläsare?
Wallet Watch började som en webbsida, och den versionen fungerar fortfarande i en webbläsare. Telefonappens skydd gäller dock inte där:
- det finns inget applås;
- det finns ingen kryptering med nyckelarkivet;
- skärmbilder blockeras inte.

I en webbläsare stannar dina data i den webbläsarens egen lagring på din dator och skickas ingenstans, men de är inte krypterade. Använd Android-appen för riktiga ekonomiska data.

---

## Hjälp

### Var ser jag vad som ändrats i varje version?
Versionsnumret står längst ner i Inställningar. Ändringsloggen på projektets GitHub-sida listar alla ändringar i varje version.

### Är källkoden till Wallet Watch offentlig?
Ja. All källkod finns på GitHub under PolyForm Noncommercial License 1.0.0. Du får använda, ändra och dela den för personligt bruk, forskning och andra icke-kommersiella syften, men inte sälja den eller tjäna pengar på den på något annat sätt. Appen använder två bibliotek från tredje part, båda inbyggda i appen och med sina egna licenser: pdf.js från Mozilla (Apache-licens 2.0) för att läsa PDF-filer och flag-icons (MIT-licens) för språkflaggorna.
