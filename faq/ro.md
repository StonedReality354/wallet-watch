# Wallet Watch: Întrebări frecvente

## Noțiuni de bază

### Ce este Wallet Watch?
Wallet Watch este un tablou privat al cheltuielilor. Imporți extrasele bancare, iar aplicația îți arată unde se duc banii: cheltuielile pe categorii, lună de lună și săptămână cu săptămână, comparate cu venitul tău. Poți urmări și bugete și obiective de economisire.

### Am nevoie de un cont sau de un abonament?
Nu. Nu există înregistrare, cont sau abonament. Wallet Watch este gratuit și rulează în întregime pe telefonul tău.

### Se conectează la banca mea?
Nu. Wallet Watch nu se conectează niciodată la banca ta sau la altceva. Descarci singur extrasele de la bancă și alegi pe care să le imporți.

### Pe ce telefoane funcționează?
Pe Android 11 sau mai nou. Se instalează din fișierul APK de pe pagina de versiuni a proiectului pe GitHub, iar versiunile următoare se instalează ca actualizări fără să-ți pierzi datele.

### Ce arată datele exemplu?
Până când imporți propriile extrase, tabloul arată cifre inventate ca să vezi cum funcționează totul. Eticheta „Date exemplu” de lângă titlul fiecărei secțiuni îți amintește acest lucru. Când imporți propriile extrase, datele tale le înlocuiesc pe cele exemplu.

---

## Importul extraselor

### Ce fișiere pot importa?
- **Extrase bancare PDF**, inclusiv cele protejate cu parolă.
- **Fișiere CSV** descărcate de la bancă.
- **Fișiere Excel** (.xlsx) descărcate de la bancă. Un fișier .xls mai vechi trebuie mai întâi salvat ca .xlsx sau CSV.
- **Fișiere OFX, QFX și QBO**, descărcările pe care multe bănci le oferă pentru Quicken, QuickBooks sau Microsoft Money. Datele, sumele și dacă banii au intrat sau au ieșit se citesc exact din aceste fișiere.
- **Fișiere QIF**, formatul mai vechi al Quicken, pe care multe bănci încă îl oferă.

Poți alege până la 12 fișiere odată. Fiecare fișier poate avea până la 20 MB.

### Cum import?
Atinge **Importă** în partea de sus a tabloului și alege fișierele. Pe un computer poți și să plasezi fișierele oriunde pe pagină. Pentru date CSV, OFX sau QIF poți și să lipești conținutul fișierului în caseta de sub **Folosește datele tale** și să atingi **Încarcă datele lipite**.

### Pot vedea ce se importă înainte să fie salvat?
Da. Fiecare import deschide un ecran de verificare cu tranzacțiile găsite și nimic nu se salvează până nu confirmi. Pe acel ecran poți:
- debifa orice tranzacție pe care nu o vrei;
- corecta o categorie ghicită greșit;
- alege contul în care intră tranzacțiile;
- alege **Adaugă la datele mele** sau **Înlocuiește datele mele**.

### Ce se întâmplă cu un PDF protejat cu parolă?
Wallet Watch îți cere parola. Alege **Deschide** ca să citești fișierul sau **Omite acest fișier** ca să-l sari și să continui cu celelalte. Parola este folosită doar pentru a deschide fișierul. Nu este salvată niciodată.

### Pot opri un import pe parcurs?
Da. Închide fereastra „Se citesc extrasele” sau folosește gestul înapoi al telefonului. Citirea se oprește imediat și nimic din acel import nu se salvează.

### Ce se întâmplă dacă import același extras de două ori?
Wallet Watch recunoaște tranzacțiile care sunt deja în datele tale, chiar și pe cele pe care le-ai redenumit. Pe ecranul de verificare acestea sunt marcate și debifate, așa că nimic nu se adaugă de două ori.

### De ce unele PDF-uri nu pot fi citite?
Extrasele care sunt imagini scanate ale paginilor nu conțin text pe care Wallet Watch să-l poată citi. În schimb, descarcă extrasul de la bancă ca fișier PDF, CSV, Excel, OFX sau QIF.

### Ce trebuie să conțină un fișier CSV sau Excel?
Fiecare tranzacție are nevoie de o dată, o descriere și o sumă:
- o coloană cu comerciantul sau beneficiarul poate înlocui descrierea;
- o coloană de debit poate înlocui suma;
- dacă fișierul are o coloană de categorie, Wallet Watch o folosește; altfel ghicește fiecare categorie din descriere;
- într-un fișier Excel se citește fiecare foaie cu aceste coloane, iar rândurile de deasupra numelor coloanelor sunt omise.

### Cum se calculează venitul?
Banii primiți sunt împărțiți în **Salariu** și **Venituri suplimentare** sau în categoriile de venit pe care le-ai creat. Unii bani primiți nu se socotesc venit:
- **Transferurile și plățile cardurilor** sunt excluse din venit.
- Nici **rambursările** nu sunt venit. Fiecare rambursare reduce cheltuielile din categoria a ceea ce ai cumpărat.
- **Dobânda la economii** este omisă. Fiecare import îți spune câte plăți de dobândă au fost omise, ca să le poți adăuga singur dacă vrei să le socotești.

### Pot adăuga tranzacții manual?
Da. Sub **Folosește datele tale**, **Adaugă o cheltuială sau un venit** îți permite să înregistrezi o cheltuială, un venit sau o rambursare. Alegi data, descrierea, categoria și suma, iar dacă ai mai multe conturi, și contul.

---

## Folosirea tabloului

### Cum aleg ce perioadă se afișează?
Folosește butoanele de sus: **30 de zile**, **3 luni**, **6 luni**, **12 luni**, **Anul acesta** sau **Tot**. Poți și să introduci propriile date de început și de sfârșit. Fiecare secțiune a tabloului se actualizează corespunzător.

### Cum ascund sau afișez categorii?
Atinge butoanele de categorie de lângă partea de sus a tabloului. O categorie ascunsă este exclusă din fiecare grafic și total până când o atingi din nou.

### Ce arată fiecare secțiune?

**Cele mai mari cheltuieli**
Cele mai mari patru categorii de cheltuieli din perioada aleasă, fiecare cu partea sa din cheltuieli și o sumă săptămânală. Cheltuielile totale, mediile lunare și săptămânale și cea mai mare categorie a ta apar la **Cheltuieli lunare pe categorii**.

**Obiective**
Bugetele tale de cheltuieli și obiectivele de economisire, fiecare cu progresul său. Vezi „Obiective și bugete” mai jos.

**Cheltuieli lunare pe categorii**
Un grafic cu bare suprapuse pentru fiecare lună:
- Ține cursorul pe o lună sau atinge-o ca să vezi detaliile.
- Atinge o categorie de deasupra graficului ca s-o ascunzi sau s-o afișezi.
- Linia roșie punctată este venitul tău. Comutatorul de lângă „Venit” activează sau dezactivează această linie.

**Venit**
Banii primiți comparați cu toate cheltuielile:
- patru casete: venit, cheltuit, rămâne și partea din venit pe care ai păstrat-o;
- un grafic circular cu partea fiecărui tip de venit (atinge sau ține cursorul pe o felie sau un rând ca să-l evidențiezi);
- **Afișează graficul**: un grafic al venitului lună de lună;
- **Afișează tranzacțiile**: plățile tale de venit, unde poți schimba categoria fiecărei plăți sau poți crea o categorie nouă de venit.

**Unde s-au dus banii**
Partea fiecărei categorii din cheltuieli. Comută între vizualizările **Cerc**, **Bare** și **Hartă arborescentă** și atinge o categorie ca să-i vezi tranzacțiile.

**Rezumat săptămânal**
Cheltuielile săptămână cu săptămână, cu săptămâna medie și venitul marcate. Arată și cheltuielile medii în fiecare zi a săptămânii și cât rămâne în fiecare săptămână. Săptămânile țin de luni până duminică.

**Săptămână cu săptămână**
Ultimele săptămâni complete (până la opt), fiecare împărțită pe categorii și comparată cu săptămâna medie:
- săptămânile peste medie apar cu roșu, împreună cu cât ai cheltuit în plus;
- săptămânile sub medie apar cu verde, împreună cu cât ai cheltuit în minus.

**Tranzacții**
Fiecare tranzacție din perioada aleasă. Poți:
- căuta în descrieri;
- filtra după categorie;
- schimba categoria oricărei tranzacții;
- redenumi o tranzacție (vezi mai jos).

### Pot redenumi o tranzacție?
Da. Redenumește o singură tranzacție sau bifează **Redenumește și tranzacțiile asemănătoare** ca să redenumești fiecare tranzacție a cărei descriere conține textul ales. De exemplu, poți redenumi dintr-un singur pas toate reîncărcările cardului de transport.

---

## Categorii

### Ce categorii există de la început?
**Cheltuieli:** Mâncare, Transport, Divertisment, Abonamente, Cumpărături, Facturi, Sănătate, Locuință, Economii, Investiții, Împrumuturi, Carduri de credit și Altele.
**Venit:** Salariu și Venituri suplimentare.

### Pot să-mi creez propriile categorii?
Da. Poți crea până la 30, fiecare cu propriul nume, pictogramă și culoare. Când o creezi, alegi dacă este pentru **cheltuieli** sau pentru **venit**. Poți adăuga o categorie din oricare dintre aceste locuri:
- **Setări → Categoriile tale → Adaugă categorie**;
- linkul **Adaugă o categorie proprie** de sub Unde s-au dus banii;
- linkul **Adaugă o categorie de venit** de deasupra plăților tale de venit;
- **Categorie nouă de venit…** la finalul listei de categorii a unei plăți de venit. Aceasta mută plata respectivă în categoria nouă.

Categoriile tale apar în fiecare grafic, listă și export la fel ca cele incluse.

### Ce se întâmplă dacă șterg una dintre categoriile mele?
- Cheltuielile ei trec la **Altele**.
- Plățile ei de venit trec la **Venituri suplimentare**.

Înainte să se șteargă ceva, ți se spune câte tranzacții vor fi mutate.

---

## Obiective și bugete

### Ce fel de obiective pot stabili?
Atinge **Stabilește un obiectiv** ca să adaugi oricare tip:
- **Buget de cheltuieli:** o limită pe săptămână, lună sau an pentru o categorie, un buget pentru fiecare categorie. Este verificat față de săptămâna, luna sau anul în care cade sfârșitul perioadei alese.
- **Obiectiv de economisire:** o sumă țintă cu nume, cu o dată de început și o dată de sfârșit opțională. Poți avea până la trei. Banii puși în economii între acele date se socotesc pentru ele. Dacă ai mai multe obiective de economisire, cel mai vechi se umple primul.

O linie subțire pe bara de progres a fiecărui obiectiv arată unde ai fi într-un ritm constant. Poți edita sau șterge un obiectiv oricând.

---

## Conturi

### Pot ține separat conturi bancare diferite?
Da. Poți avea până la 12 conturi:
- adaugă unul cu butonul **+** din partea de sus;
- alege un cont când imporți, ca extrasele sale să rămână cu el;
- denumește fiecare cont în Setări.

### Pot vedea toate conturile împreună?
Da. **Combină conturile** le afișează ca pe unul singur, iar **Separă conturile** le desparte din nou. Poți și afișa sau ascunde fiecare cont. Dacă ai conturi în monede diferite, la combinare ți se cere un curs de schimb pentru fiecare și totul se afișează într-o singură monedă la acele cursuri. Ce este salvat în fiecare cont nu se schimbă, iar **Schimbă cursurile** îți permite să actualizezi cursurile. Ca să vezi un cont în altă monedă, folosește butonul cu două monede și săgeți de lângă numele lui (**Copie în altă monedă**): alege moneda, introdu cursul și se creează o copie a contului cu fiecare sumă convertită. Contul original rămâne neschimbat.

### Ce se întâmplă dacă elimin un cont?
Tranzacțiile lui sunt șterse odată cu el. Mai întâi ți se cere confirmarea.

---

## Personalizare (Setări)

### Ce pot schimba în Setări?
Deschide Setările cu butonul cu roată dințată din meniu (trei puncte), din partea de sus a tabloului.

| Setare | Ce poți schimba |
|---|---|
| **Limbă** | Orice limbă a aplicației, fiecare afișată în propria limbă cu un steag, sau **Automat** ca să urmeze telefonul. Limbile scrise de la dreapta la stânga, precum araba, sunt așezate de la dreapta la stânga. Datele și sumele urmează limba. |
| **Schemă de culori** | **Noapte** (fundal întunecat de culoarea prunei, cu culori vii) sau **Zi** (fundal deschis și blând, ușor de citit la lumina zilei). |
| **Dimensiunea interfeței** | Text, grafice și butoane în dimensiunea Mică, Implicită, Mare sau Foarte mare. |
| **Aspectul tabloului** | Mută secțiunile în sus sau în jos, ascunde-le pe cele pe care nu le folosești sau alege **Resetează ordinea**. Butonul **Aranjează secțiunile** îți permite și să reordonezi secțiunile direct pe tablou. |
| **Marcaje de categorie** | Afișează categoriile ca culori, pictograme sau ambele pe butoane, legende, indicații și în lista de tranzacții. Graficele folosesc întotdeauna culori. |
| **Categoriile tale** | Adaugă, editează sau șterge propriile categorii. |
| **Culorile categoriilor** | Dă oricărei categorii o culoare nouă din mostre, o roată de culori sau un cod de culoare. Schimbarea se aplică peste tot, în ambele scheme. Primești un avertisment dacă două categorii devin greu de deosebit. **Resetează toate culorile** readuce culorile implicite. |
| **Conturi** | Redenumește sau elimină conturi. |
| **Sigla aplicației** | Patru sigle: Portofel atent, Cadranul banilor, Puls WW și Lupa cheltuielilor. Pe telefon, sigla aleasă este și pictograma de pe ecranul principal. Fiecare există color și monocrom. Pictograma de pe ecranul de pornire se schimbă după ce ieșiți din aplicație. |
| **Blocarea aplicației** | Cum deblochezi aplicația (vezi „Securitate” mai jos). |
| **Datele tale** | **Șterge toate datele mele** (vezi mai jos). |
| **Resetează aplicația** | Readuce toate setările la valorile implicite și elimină categoriile adăugate (conținutul lor trece în categorii predefinite). Tranzacțiile, conturile și obiectivele se păstrează. |

Se poate folosi orice monedă din lume. Importul o setează când fișierul arată în ce monedă este (un fișier OFX, o coloană de monedă, moneda în numele unei coloane sau în formatul numerelor ori simboluri precum € sau ₹ lângă sume). Poți alege și **Monedă** sub **Folosește datele tale** pe tablou. Dacă un import conține extrase în mai multe monede sau într-o monedă diferită de datele tale, ecranul de verificare îți oferă să le convertești: alege moneda de folosit și introdu un curs pentru fiecare dintre celelalte, de exemplu cel aplicat de bancă. Cursurile nu sunt căutate online. Convertirea datelor într-o monedă nouă convertește și bugetele și obiectivele, iar ultimul curs folosit este propus data viitoare. Dacă alegi **Nu converti**, sumele în fiecare altă monedă merg într-un cont separat în acea monedă, așa că monedele diferite nu se adună niciodată împreună. Bugetele și obiectivele rămân în moneda ta principală.

### De ce culorile categoriilor sunt așa?
Culorile implicite au fost alese printr-o căutare pe computer astfel încât fiecare categorie să arate cât mai diferit de toate celelalte, în ambele scheme. Asta îi include și pe cei cu daltonism roșu-verde. Categoriile au și pictograme și nume, așa că nu trebuie să te bazezi niciodată doar pe culoare.

---

## Export

### Pot scoate datele din Wallet Watch?
Da. Atinge **Distribuie sau exportă** și alege:
- **Ce să incluzi:** tranzacții, grafice și obiective;
- **Formatul:** raport PDF, imagine (PNG), fișier CSV, registru Excel sau foaie de calcul OpenDocument.

Pe telefon, Android te întreabă unde să salvezi fișierul. Ca să-l trimiteți direct într-o altă aplicație, cum ar fi e-mailul sau o aplicație de mesaje, atingeți **Distribuie într-o aplicație**.

### Sunt protejate fișierele exportate?
**Nu.** Un fișier exportat este un fișier obișnuit oriunde l-ai salva. Nu este criptat și nu este acoperit de blocarea aplicației. Tratează-l ca pe un extras bancar pe hârtie: păstrează-l undeva în siguranță și șterge-l când nu mai ai nevoie de el. La fel și pentru un fișier distribuit: aplicația în care îl trimiteți primește o copie obișnuită.

---

## Stocarea datelor și confidențialitate

### Unde sunt păstrate datele mele?
Doar pe telefonul tău, în spațiul de stocare privat al Wallet Watch, pe care alte aplicații nu îl pot citi. Wallet Watch nu are servere și nimic nu este încărcat vreodată.

### Poate Wallet Watch să-mi trimită datele undeva?
Nu. Aplicația nu are permisiunea de internet a Android, așa că Android însuși blochează orice conexiune pe care aplicația ar încerca s-o facă. Ca a doua protecție, politica de securitate a paginii din interiorul aplicației blochează și ea cererile de rețea. Aplicația folosește fontul telefonului tău, iar cititorul PDF și steagurile limbilor sunt incluse în ea, așa că nimic nu se descarcă în timp ce o folosești.

### Sunt datele mele incluse în copiile de rezervă ale telefonului?
Nu. Copia de rezervă în cloud și transferul de pe un telefon pe altul sunt dezactivate pentru Wallet Watch, așa că datele tale nu pot părăsi telefonul într-o copie de rezervă.

**Reține:** fiindcă nu există copie de rezervă, datele tale nu sunt copiate nicăieri altundeva. Dacă pierzi sau resetezi telefonul, ele dispar. Dacă vrei o copie, exportă-le și păstrează exportul în siguranță (vezi „Sunt protejate fișierele exportate?”).

### Ce date păstrează Wallet Watch?
- **Date importate:** tranzacțiile, conturile, categoriile, bugetele și obiectivele tale.
- **Setări de afișare:** limba, schema, dimensiunea, aspectul, marcajele și culorile.

Ambele sunt stocate criptat (vezi secțiunea următoare).

Fișierele extraselor în sine nu sunt păstrate. Wallet Watch citește tranzacțiile din ele, iar fișierele originale rămân acolo de unde le-ai ales.

### Colectează Wallet Watch date analitice sau afișează reclame?
Nu. Nu există urmărire, analize, reclame sau raportare a erorilor.

---

## Criptare

### Sunt datele mele criptate?
Da. Tot ce salvează Wallet Watch este criptat înainte de a fi scris în stocare: tranzacțiile, conturile, categoriile, bugetele, obiectivele și setările tale.

### Cum sunt criptate?
- **Cifrul:** AES-256-GCM, un standard folosit pe scară largă. AES-256 păstrează datele secrete. GCM detectează și dacă fișierul salvat a fost modificat, așa că datele modificate sunt respinse în loc să fie încărcate.
- **Cheia:** o cheie de date aleatorie de 256 de biți, creată pe telefon când configurezi blocarea aplicației.
  - Nu e salvată niciodată ca atare. Rămâne încuiată cu codul sau modelul tău și cu blocarea ecranului telefonului și există în memorie doar cât timp aplicația e deblocată.
  - Aceste încuietori folosesc chei păstrate în depozitul de chei Android (Android Keystore), care pe majoritatea telefoanelor se bazează pe hardware securizat, separat de restul sistemului.
  - Încuietoarea cu cod funcționează doar cât timp telefonul e deblocat. Cu telefonul blocat, datele nu pot fi decriptate, nici măcar de Wallet Watch.
- **Aleatoriu nou la fiecare salvare:** fiecare salvare este criptată cu o valoare aleatorie nouă, așa că salvarea acelorași date de două ori nu produce niciodată același fișier criptat.

### Dacă cineva copiază fișierele de pe telefonul meu, îmi poate citi datele?
Nu. Ar obține doar date criptate. Fără codul, modelul sau blocarea ecranului tău și fără chei care nu pot fi scoase din depozitul de chei al telefonului, ele nu pot fi decriptate.

### Este stocat codul sau modelul aplicației?
Niciodată. În schimb, el e cel care încuie cheia de date:
- codul sau modelul trece mai întâi prin PBKDF2-SHA256 cu o sare aleatorie, reglat astfel încât fiecare încercare să dureze cam 0,7 secunde pe telefonul tău, ceea ce face ghicitul lent;
- apoi rezultatul este sigilat cu HMAC-SHA256 folosind o a doua cheie, care se află în Android Keystore și nu poate fi exportată.

Cheia de date e încuiată cu acest rezultat. Așa că se poate ghici doar pe telefonul tău, câte o încercare lentă pe rând, iar fără codul sau modelul corect cheia de date nu poate fi recuperată, nici de cineva care controlează complet telefonul.

### Cum este protejată deblocarea cu amprentă sau față?
Hardware-ul securizat al telefonului verifică singur amprenta, fața sau blocarea ecranului și abia apoi eliberează cheia care îți deschide datele, așa că un mesaj fals de „reușită” pe un telefon modificat nu e de ajuns. Telefonul limitează și încercările greșite repetate. Dacă deblochezi cu amprenta și elimini blocarea ecranului telefonului, Android șterge acea cheie, iar datele nu mai pot fi deschise.

### Ce se întâmplă cu criptarea când îmi șterg datele?
Ștergerea datelor are doi pași:
1. Fiecare copie a fișierelor criptate este suprascrisă cu octeți aleatorii, apoi ștearsă.
2. Cheia de date e înlocuită cu una nouă.

Stocarea telefonului poate păstra uneori fragmente vechi chiar și după suprascrierea unui fișier. Dar odată ce cheia a dispărut, niciun fragment rămas nu mai poate fi decriptat vreodată. Dacă ai ales să-ți păstrezi setările, ele sunt salvate din nou sub o cheie complet nouă.

---

## Securitate

### Cum blochez aplicația?
Wallet Watch se deschide mereu blocat. La prima utilizare alegi cum îl deblochezi:
- **amprentă sau față**, cu blocarea ecranului telefonului ca rezervă;
- **un cod** doar pentru Wallet Watch, de 6 până la 8 cifre (codurile simple precum 123456 nu sunt acceptate);
- **un model** doar pentru Wallet Watch, care unește cel puțin 6 puncte.

Poți schimba asta mai târziu în **Setări → Blocarea aplicației**. Mai întâi ți se va cere să confirmi că ești tu.

### Când se blochează din nou?
Imediat ce părăsești aplicația: când treci la altă aplicație, mergi la ecranul principal sau stingi ecranul. Rămâne deblocată pentru scurt timp cât alegi fișiere de importat sau locul unde salvezi un export. La fel se întâmplă cât timp lista de distribuire este deschisă. Când folosești înapoi pe tablou, ești întrebat dacă vrei **Ieșire** din aplicație sau **Blochează**, care o lasă deschisă în spatele blocării.

### Ce se întâmplă dacă cineva tot ghicește codul sau modelul meu?
După 5 încercări greșite, fiecare încercare greșită următoare impune o așteptare. Prima așteptare este de 30 de secunde, iar fiecare următoare se dublează, până la aproximativ 32 de minute. Schimbarea ceasului telefonului nu scurtează așteptarea. Fiecare încercare cere în plus și o muncă suplimentară intenționată, așa că ghicitul rămâne lent chiar și pentru cine ocolește așteptările.

### Mi-am uitat codul sau modelul. Ce fac acum?
Atinge **Ai uitat codul?** sau **Ai uitat modelul?** pe ecranul de blocare:
- **Dacă telefonul are blocare a ecranului:** confirmă cu ea că ești tu, apoi alege un nou mod de deblocare. Datele tale rămân.
- **Dacă telefonul nu are blocare a ecranului:** singura cale de a intra din nou este să ștergi datele despre cheltuieli și să începi de la capăt. Acest lucru nu poate fi anulat.

### Poate cineva să facă o captură de ecran cu finanțele mele?
Nu. Capturile și înregistrarea ecranului sunt blocate în Wallet Watch, iar aplicația apare goală în vizualizarea aplicațiilor recente. Wallet Watch ascunde și ferestrele plutitoare ale altor aplicații cât este deschis, așa că acestea nu pot fi desenate deasupra lui ca să te păcălească să atingi ceva.

### Pot alte aplicații sau site-uri să intre în Wallet Watch?
Nu. În aplicație poate rula doar pagina încorporată a Wallet Watch. Linkurile către alte pagini și accesul la alte fișiere sunt blocate. Fișierele pe care le alegi pentru import sunt citite doar de codul propriu al aplicației.

### Cum șterg totul?
Mergi la **Setări → Datele tale → Șterge toate datele mele**. Aceasta șterge definitiv și în siguranță tranzacțiile, conturile, categoriile și obiectivele tale, așa cum este descris în „Ce se întâmplă cu criptarea când îmi șterg datele?”. Poți bifa și **Resetează și setările mele** ca să ștergi și schema, dimensiunea, aspectul, marcajele și culorile categoriilor. Acest lucru nu poate fi anulat.

Dezinstalarea Wallet Watch îi șterge, de asemenea, toate datele și cheile.

---

## Versiunea web

### Există o versiune care rulează într-un browser?
Wallet Watch a început ca pagină web, iar acea versiune încă funcționează într-un browser. Protecțiile aplicației de telefon nu se aplică însă acolo:
- fără blocarea aplicației;
- fără criptare Keystore;
- fără blocarea capturilor de ecran.

Într-un browser, datele tale rămân în stocarea proprie a acelui browser de pe computer și nu sunt trimise nicăieri, dar nu sunt criptate. Pentru date financiare reale folosește aplicația Android.

---

## Ajutor

### Unde văd ce s-a schimbat în fiecare versiune?
Numărul versiunii se află în partea de jos a Setărilor. Jurnalul de modificări (changelog) de pe pagina GitHub a proiectului enumeră fiecare schimbare din fiecare versiune.

### Este codul sursă al Wallet Watch public?
Da. Codul sursă complet este disponibil pe GitHub sub licența PolyForm Noncommercial License 1.0.0. Ești liber să-l folosești, să-l modifici și să-l distribui pentru uz personal, cercetare și alte scopuri necomerciale, dar nu ai voie să-l vinzi sau să câștigi bani din el în alt mod. Folosește două biblioteci terțe, ambele incluse în aplicație și ambele păstrându-și propriile licențe: pdf.js de la Mozilla pentru citirea PDF-urilor (Apache License 2.0) și flag-icons pentru steagurile limbilor (MIT License).
