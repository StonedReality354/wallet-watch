# Wallet Watch: Gyakori kérdések

## Alapok

### Mi az a Wallet Watch?
A Wallet Watch egy privát kiadáskövető irányítópult. Importálod a bankszámlakivonataidat, és megmutatja, hová megy a pénzed: a kiadásokat kategóriánként, hónapról hónapra és hétről hétre, a bevételeddel összevetve. Költségkereteket és megtakarítási célokat is követhetsz.

### Kell hozzá fiók vagy előfizetés?
Nem. Nincs regisztráció, fiók vagy előfizetés. A Wallet Watch ingyenes, és teljes egészében a telefonodon fut.

### Kapcsolódik a bankomhoz?
Nem. A Wallet Watch soha nem kapcsolódik a bankodhoz vagy bármi máshoz. A kivonatokat te töltöd le a bankodtól, és te választod ki, melyiket importálod.

### Milyen telefonokon működik?
Android 11-en vagy újabbon. A projekt GitHub-kiadási oldalán található APK-fájlból telepíthető, a későbbi verziók pedig frissítésként települnek, az adataid elvesztése nélkül.

### Mit mutatnak a mintaadatok?
Amíg nem importálod a saját kivonataidat, az irányítópult kitalált számokat mutat, hogy lásd, hogyan működik minden. Az egyes szakaszok címe mellett látható „Mintaadatok” címke erre emlékeztet. Ha importálod a saját kivonataidat, az adataid a mintaadatok helyére kerülnek.

---

## A kivonatok importálása

### Milyen fájlokat importálhatok?
- **PDF-bankszámlakivonatokat**, a jelszóval védetteket is.
- A bankodtól letöltött **CSV-fájlokat**.
- A bankodtól letöltött **Excel-fájlokat** (.xlsx). Egy régebbi .xls fájlt előbb .xlsx vagy CSV formátumban kell menteni.
- **OFX-, QFX- és QBO-fájlokat**, amelyeket sok bank a Quickenhez, a QuickBookshoz vagy a Microsoft Moneyhoz kínál. A dátumokat, az összegeket és azt, hogy a pénz bejött vagy kiment, pontosan kiolvassa belőlük.
- **QIF-fájlokat**, a Quicken régebbi formátumát, amelyet sok bank még ma is kínál.

Egyszerre legfeljebb 12 fájlt választhatsz. Minden fájl legfeljebb 20 MB lehet.

### Hogyan importálok?
Koppints a **Importálás** gombra az irányítópult tetején, és válaszd ki a fájljaidat. Számítógépen a fájlokat az oldal bármely pontjára is behúzhatod. CSV-, OFX- vagy QIF-adatoknál a fájl tartalmát a **Saját adatok használata** alatti mezőbe is beillesztheted, majd koppints a **Beillesztett adatok betöltése** gombra.

### Megnézhetem, mi kerül importálásra, mielőtt mentés történik?
Igen. Minden importálás egy ellenőrző képernyőt nyit meg a talált tranzakciókkal, és semmi sem mentődik, amíg meg nem erősíted. Ezen a képernyőn:
- kivehetsz bármely tranzakciót, amelyet nem szeretnél;
- javíthatsz egy rosszul kitalált kategóriát;
- kiválaszthatod, melyik számlára kerüljenek a tranzakciók;
- választhatsz a **Hozzáadás az adataimhoz** és az **Adataim cseréje** között.

### Mi történik egy jelszóval védett PDF-fel?
A Wallet Watch elkéri a jelszót. Válaszd a **Megnyitás** lehetőséget a fájl beolvasásához, vagy a **Fájl kihagyása** lehetőséget, hogy kihagyd, és a többivel folytasd. A jelszót csak a fájl megnyitására használja. Soha nem menti el.

### Leállíthatok egy importálást menet közben?
Igen. Zárd be a „Kivonatok beolvasása” ablakot, vagy használd a telefonod vissza kézmozdulatát. A beolvasás azonnal leáll, és abból az importálásból semmi sem mentődik.

### Mi van, ha ugyanazt a kivonatot kétszer importálom?
A Wallet Watch felismeri a már meglévő tranzakciókat, azokat is, amelyeket átneveztél. Az ellenőrző képernyőn ezek meg vannak jelölve, és nincsenek kijelölve, így semmi sem kerül be kétszer.

### Miért nem olvasható be néhány PDF?
A beszkennelt oldalképekből álló kivonatok nem tartalmaznak szöveget, amelyet a Wallet Watch beolvashatna. Ehelyett töltsd le a kivonatot a bankodtól PDF-, CSV-, Excel-, OFX- vagy QIF-fájlként.

### Mit kell tartalmaznia egy CSV- vagy Excel-fájlnak?
Minden tranzakcióhoz dátum, leírás és összeg kell:
- a kereskedő vagy kedvezményezett oszlopa helyettesítheti a leírást;
- a terhelések oszlopa helyettesítheti az összeget;
- ha a fájlban van kategóriaoszlop, a Wallet Watch azt használja; ha nincs, a leírásból találja ki az egyes kategóriákat;
- egy Excel-fájlban minden olyan munkalapot beolvas, amelyen ezek az oszlopok szerepelnek, az oszlopnevek feletti sorokat pedig kihagyja.

### Hogyan számít a bevétel?
A beérkező pénz a **Fizetés** és a **Mellékes bevétel** kategóriákba, vagy az általad létrehozott bevételi kategóriákba kerül. Néhány beérkező pénz nem számít bevételnek:
- **Az átutalások és a kártyabefizetések** nem számítanak bele a bevételbe.
- **A visszatérítések** sem bevételek. Minden visszatérítés csökkenti a megvásárolt dolog kategóriájának kiadásait.
- **A megtakarítások kamata** kimarad. Minden importálás közli, hány kamatjóváírás maradt ki, így magad is hozzáadhatod őket, ha szeretnéd, hogy beszámítsanak.

### Felvehetek tranzakciókat kézzel?
Igen. A **Saját adatok használata** alatt a **Kiadás vagy bevétel hozzáadása** lehetővé teszi, hogy rögzíts egy kiadást, bevételt vagy visszatérítést. Kiválasztod a dátumát, leírását, kategóriáját és összegét, és ha több számlád van, a számlát is.

---

## Az irányítópult használata

### Hogyan választom ki, mely dátumok jelenjenek meg?
Használd a felső gombokat: **30 nap**, **3 hónap**, **6 hónap**, **12 hónap**, **Idén** vagy **Összes**. Saját kezdő és záró dátumot is megadhatsz. Az irányítópult minden szakasza ennek megfelelően frissül.

### Hogyan rejthetek el vagy jeleníthetek meg kategóriákat?
Koppints az irányítópult tetején lévő kategóriagombokra. Egy elrejtett kategória minden grafikonból és összesítésből kimarad, amíg újra rá nem koppintasz.

### Mit mutatnak az egyes szakaszok?

**Legnagyobb kiadások**
A kiválasztott időszak négy legnagyobb kiadási kategóriája, mindegyik a kiadásokból való részesedésével és heti összegével. A teljes kiadásod, a havi és heti átlag és a legnagyobb kategóriád a **Havi kiadások kategóriánként** rész mellett látható.

**Célok**
A költségkereteid és megtakarítási céljaid, mindegyik a saját haladásával. Lásd lent a „Célok és költségkeretek” részt.

**Havi kiadások kategóriánként**
Halmozott oszlopdiagram minden hónapra:
- Vidd a mutatót egy hónapra, vagy koppints rá a részletekért.
- Koppints egy kategóriára a diagram felett az elrejtéséhez vagy megjelenítéséhez.
- A piros szaggatott vonal a bevételed. A „Bevétel” melletti kapcsoló be- vagy kikapcsolja ezt a vonalat.

**Bevétel**
A beérkezett pénz az összes kiadásoddal összevetve:
- négy mező: bevétel, elköltve, megmarad, és a bevétel megtartott része;
- kördiagram az egyes bevételtípusok részesedéséről (koppints vagy vidd a mutatót egy szeletre vagy sorra a kiemeléséhez);
- **Grafikon megjelenítése**: a bevétel grafikonja hónapról hónapra;
- **Tranzakciók megjelenítése**: a bevételi tételeid, ahol bármelyik kategóriáját módosíthatod, vagy új bevételi kategóriát hozhatsz létre.

**Hová ment a pénz**
Az egyes kategóriák részesedése a kiadásaidból. Válts a **Kör**, az **Oszlop** és a **Fatérkép** nézet között, és koppints egy kategóriára a tranzakciói megtekintéséhez.

**Heti összegzés**
A kiadások hétről hétre, az átlagos héttel és a bevétellel jelölve. Megmutatja azt is, mennyit költesz átlagosan a hét egyes napjain, és mennyi marad hetente. A hetek hétfőtől vasárnapig tartanak.

**Hétről hétre**
A legutóbbi teljes heteid (legfeljebb nyolc), mindegyik kategóriákra bontva és az átlagos héttel összevetve:
- az átlag feletti hetek pirosan jelennek meg, azzal együtt, hogy mennyivel többet költöttél;
- az átlag alatti hetek zölden jelennek meg, azzal együtt, hogy mennyivel kevesebbet költöttél.

**Tranzakciók**
A kiválasztott időszak összes tranzakciója. A következőket teheted:
- keresés a leírásokban;
- szűrés kategória szerint;
- bármely tranzakció kategóriájának módosítása;
- egy tranzakció átnevezése (lásd lent).

### Átnevezhetek egy tranzakciót?
Igen. Nevezz át egyetlen tranzakciót, vagy jelöld be a **Hasonló tranzakciók átnevezése is** lehetőséget, hogy minden olyan tranzakciót átnevezz, amelynek leírása tartalmazza a választott szöveget. Például egyetlen lépésben átnevezheted egy utazási kártya összes feltöltését.

---

## Kategóriák

### Milyen kategóriák vannak eleve?
**Kiadás:** Étel, Közlekedés, Szórakozás, Előfizetések, Vásárlás, Rezsi, Egészség, Lakhatás, Megtakarítás, Befektetések, Hitelek, Hitelkártyák és Egyéb.
**Bevétel:** Fizetés és Mellékes bevétel.

### Létrehozhatok saját kategóriákat?
Igen. Legfeljebb 30-at hozhatsz létre, mindegyiket saját névvel, ikonnal és színnel. Létrehozáskor kiválasztod, hogy **kiadásra** vagy **bevételre** szolgál. Kategóriát az alábbi helyek bármelyikéről felvehetsz:
- **Beállítások → Saját kategóriáid → Kategória hozzáadása**;
- az **Egyéni kategória hozzáadása** hivatkozás a Hová ment a pénz alatt;
- a **Bevételi kategória hozzáadása** hivatkozás a bevételi tételeid felett;
- **Új bevételi kategória…** egy bevételi tétel kategórialistájának végén. Ez az adott tételt az új kategóriába helyezi át.

A saját kategóriáid minden grafikonon, listában és exportban ugyanúgy megjelennek, mint a beépítettek.

### Mi történik, ha törlöm az egyik saját kategóriámat?
- A kiadásai az **Egyéb** kategóriába kerülnek.
- A bevételi tételei a **Mellékes bevétel** kategóriába kerülnek.

Mielőtt bármi törlődne, megmutatja, hány tranzakció kerül át.

---

## Célok és költségkeretek

### Milyen célokat tűzhetek ki?
Koppints a **Cél kitűzése** gombra bármelyik típus hozzáadásához:
- **Költségkeret:** heti, havi vagy éves korlát egy kategóriára, kategóriánként egy keret. Azzal a héttel, hónappal vagy évvel veti össze, amelyre a kiválasztott időszak vége esik.
- **Megtakarítási cél:** egy elnevezett célösszeg kezdő dátummal és opcionális záró dátummal. Legfeljebb hármat állíthatsz be. A két dátum között megtakarításba tett pénz számít beléjük. Ha egynél több megtakarítási célod van, a legrégebbi telik meg először.

Minden cél haladásjelzőjén egy vékony vonal mutatja, hol tartanál egyenletes ütemben. Egy célt bármikor szerkeszthetsz vagy törölhetsz.

---

## Számlák

### Külön kezelhetem a különböző bankszámláimat?
Igen. Legfeljebb 12 számlád lehet:
- vegyél fel egyet a felül lévő **+** gombbal;
- importáláskor válassz számlát, hogy a kivonatai vele maradjanak;
- nevezd el az egyes számlákat a Beállításokban.

### Láthatom az összes számlámat együtt?
Igen. A **Számlák összevonása** egyként jeleníti meg őket, a **Számlák szétválasztása** pedig újra szétválasztja őket. Az egyes számlákat meg is jelenítheted vagy elrejtheted. Ha a számláid különböző pénznemekben vannak, összevonáskor mindegyikhez árfolyamot kér, és mindent egy pénznemben jelenít meg ezekkel az árfolyamokkal. Ami az egyes számlákon el van mentve, nem változik, az **Árfolyamok módosítása** pedig lehetővé teszi az árfolyamok frissítését. Ha egy számlát más pénznemben szeretnél látni, használd a neve melletti, két érmét és nyilakat ábrázoló gombot (**Másolat más pénznemben**): válaszd ki a pénznemet, add meg az árfolyamot, és létrejön a számla másolata minden összeg átváltásával. Az eredeti számla változatlan marad.

### Mi történik, ha eltávolítok egy számlát?
A tranzakciói vele együtt törlődnek. Előbb megerősítést kér tőled.

---

## Testreszabás (Beállítások)

### Mit módosíthatok a Beállításokban?
A Beállításokat az irányítópult tetején lévő menü (három pont) fogaskerék gombjával nyithatod meg.

| Beállítás | Mit módosíthatsz |
|---|---|
| **Nyelv** | Az alkalmazás bármely nyelvét, mindegyik a saját nyelvén zászlóval megjelenítve, vagy az **Automatikus** lehetőséget, hogy a telefonodat kövesse. A jobbról balra írt nyelvek, például az arab, jobbról balra rendeződnek. A dátumok és az összegek a nyelvet követik. |
| **Színséma** | **Éjszaka** (sötét szilvaszínű háttér élénk színekkel) vagy **Nappal** (lágy, világos háttér, nappali fényben is jól olvasható). |
| **Felület mérete** | Szöveg, grafikonok és gombok Kicsi, Alapértelmezett, Nagy vagy Nagyon nagy méretben. |
| **Irányítópult elrendezése** | Mozgasd a szakaszokat fel vagy le, rejtsd el, amelyeket nem használsz, vagy válaszd a **Sorrend visszaállítása** lehetőséget. A **Szakaszok elrendezése** gombbal közvetlenül az irányítópulton is átrendezheted a szakaszokat. |
| **Kategóriajelölők** | A kategóriákat színként, ikonként vagy mindkettőként jelenítheted meg a gombokon, jelmagyarázatokban, elemleírásokban és a tranzakciólistában. A grafikonok mindig színeket használnak. |
| **Saját kategóriáid** | Saját kategóriák hozzáadása, szerkesztése vagy törlése. |
| **Kategóriaszínek** | Adj bármely kategóriának új színt mintákból, színkörből vagy színkódból. A változás mindenhol érvényes, mindkét sémában. Figyelmeztetést kapsz, ha két kategória nehezen megkülönböztethetővé válik. A **Minden szín visszaállítása** visszahozza az alapértelmezett színeket. |
| **Számlák** | Számlák átnevezése vagy eltávolítása. |
| **Alkalmazáslogó** | Négy logó: Éber pénztárca, Pénztárcsa, WW-pulzus és Kiadáslencse. Telefonon a választott logó a kezdőképernyő ikonja is. Mindegyik színes és egyszínű változatban is elérhető. A kezdőképernyő ikonja akkor változik meg, amikor kilépsz az alkalmazásból. |
| **Alkalmazászár** | Hogyan oldod fel az alkalmazást (lásd lent a „Biztonság” részt). |
| **Az adataid** | **Minden adatom törlése** (lásd lent). |
| **Alkalmazás visszaállítása** | Minden beállítást alapértelmezettre állít, és törli a hozzáadott kategóriákat (tartalmuk beépített kategóriákba kerül). A tranzakciók, számlák és célok megmaradnak. |

A világ bármely pénzneme használható. Az importálás beállítja, ha a fájl jelzi a pénznemét (OFX-fájl, pénznemoszlop, pénznem egy oszlop nevében vagy a számformátumban, illetve az összegek melletti szimbólumok, például € vagy ₹). Az irányítópulton a **Saját adatok használata** alatt a **Pénznem** is kiválasztható. Ha egy importálás több pénznemű kivonatot tartalmaz, vagy az adataidtól eltérő pénznemet, az ellenőrző képernyő felajánlja az átváltást: válaszd ki a használandó pénznemet, és adj meg árfolyamot a többihez, például azt, amelyet a bankod alkalmazott. Az árfolyamokat nem keresi meg az interneten. Ha az adataidat új pénznemre váltod át, a költségkereteid és céljaid is átváltásra kerülnek, a legutóbb használt árfolyamot pedig legközelebb felajánlja. Ha a **Nincs átváltás** lehetőséget választod, a többi pénznemben lévő összegek külön számlára kerülnek az adott pénznemben, így a különböző pénznemek soha nem adódnak össze. A költségkeretek és a célok a fő pénznemedben maradnak.

### Miért ilyenek a kategóriaszínek?
Az alapértelmezett színeket számítógépes kereséssel választottuk ki úgy, hogy minden kategória a lehető legjobban különbözzön a többitől, mindkét sémában. Ez a vörös-zöld színtévesztőket is figyelembe veszi. A kategóriáknak ikonjuk és nevük is van, így soha nem kell kizárólag a színre hagyatkoznod.

---

## Exportálás

### Kivihetem az adataimat a Wallet Watchból?
Igen. Koppints az **Megosztás vagy exportálás** gombra, és válaszd ki:
- **Mit tartalmazzon:** tranzakciókat, grafikonokat és célokat;
- **Formátumot:** PDF-jelentés, kép (PNG), CSV-fájl, Excel-munkafüzet vagy OpenDocument-táblázat.

Telefonon az Android megkérdezi, hová mentse a fájlt. Ha inkább közvetlenül egy másik alkalmazásba, például e-mailbe vagy üzenetküldőbe küldenéd, koppints a **Megosztás alkalmazással** gombra.

### Védettek az exportált fájlok?
**Nem.** Az exportált fájl közönséges fájl, bárhová mented is. Nincs titkosítva, és az alkalmazászár sem védi. Kezeld úgy, mint egy papíralapú bankszámlakivonatot: tartsd biztonságos helyen, és töröld, ha már nincs rá szükséged. Ugyanez érvényes a megosztott fájlra: az alkalmazás, amellyel megosztod, egy közönséges másolatot kap.

---

## Adattárolás és adatvédelem

### Hol tárolódnak az adataim?
Kizárólag a telefonodon, a Wallet Watch saját privát tárhelyén, amelyet más alkalmazások nem tudnak olvasni. A Wallet Watchnak nincsenek szerverei, és semmi sem töltődik fel soha.

### Elküldheti valahová a Wallet Watch az adataimat?
Nem. Az alkalmazásnak nincs Android-internetengedélye, így maga az Android blokkol minden kapcsolatot, amelyet az alkalmazás megkísérelne. Második védelemként az alkalmazáson belüli oldal biztonsági szabályzata is blokkolja a hálózati kéréseket. Az alkalmazás a telefon saját betűtípusát használja, a PDF-olvasó és a nyelvi zászlók pedig be vannak építve, így használat közben semmi sem töltődik le.

### Bekerülnek az adataim a telefon biztonsági mentéseibe?
Nem. A felhőalapú biztonsági mentés és a telefonról telefonra történő átvitel ki van kapcsolva a Wallet Watch számára, így az adataid biztonsági mentésben sem hagyhatják el a telefont.

**Ne feledd:** mivel nincs biztonsági mentés, az adataid sehová máshová nem másolódnak. Ha elveszíted vagy visszaállítod a telefonodat, elvesznek. Ha másolatot szeretnél, exportáld őket, és tartsd biztonságban (lásd „Védettek az exportált fájlok?”).

### Milyen adatokat tárol a Wallet Watch?
- **Importált adatok:** a tranzakcióid, számláid, kategóriáid, költségkereteid és céljaid.
- **Megjelenítési beállítások:** nyelv, séma, méret, elrendezés, jelölők és színek.

Mindkettő titkosítva tárolódik (lásd a következő szakaszt).

Magukat a kivonatfájlokat nem tárolja. A Wallet Watch kiolvassa belőlük a tranzakciókat, az eredeti fájlok pedig ott maradnak, ahonnan kiválasztottad őket.

### Gyűjt a Wallet Watch elemzési adatokat, vagy jelenít meg hirdetéseket?
Nem. Nincs követés, elemzés, hirdetés vagy hibajelentés.

---

## Titkosítás

### Titkosítva vannak az adataim?
Igen. Mindent, amit a Wallet Watch elment, titkosít, mielőtt a tárhelyre írná: a tranzakcióidat, számláidat, kategóriáidat, költségkereteidet, céljaidat és beállításaidat.

### Hogyan titkosítja őket?
- **Rejtjel:** AES-256-GCM, széles körben használt szabvány. Az AES-256 titokban tartja az adatokat. A GCM azt is észleli, ha a mentett fájlt módosították, így a megváltoztatott adatokat elutasítja ahelyett, hogy betöltené.
- **Kulcs:** egy véletlenszerű, 256 bites adatkulcs, amely az alkalmazászár beállításakor jön létre a telefonodon.
  - Soha nem tárolódik eredeti formájában. A kódod vagy mintád és a telefon képernyőzára zárja, és csak addig van a memóriában, amíg az alkalmazás fel van oldva.
  - Ezek a zárak az Android kulcstárában (Android Keystore) tartott kulcsokat használják, amelyet a legtöbb telefonon a rendszer többi részétől elkülönített, biztonságos hardver véd.
  - A kódos zár csak akkor működik, ha a telefon fel van oldva. Zárolt telefonon az adatok nem fejthetők vissza, még a Wallet Watch sem tudja.
- **Új véletlenszerűség minden mentéskor:** minden mentés új véletlen értékkel titkosítódik, így ugyanazon adatok kétszeri mentése soha nem ad azonos titkosított fájlt.

### Ha valaki átmásolja a fájlokat a telefonomról, el tudja olvasni az adataimat?
Nem. Csak titkosított adatokhoz jutna. A kódod, mintád vagy képernyőzárad nélkül, és a telefon kulcstárából ki nem vehető kulcsok nélkül nem fejthetők vissza.

### Tárolódik az alkalmazás kódja vagy mintája?
Soha. Épp ellenkezőleg: ez zárja le az adatkulcsot:
- a kód vagy minta először véletlen sóval PBKDF2-SHA256-on fut át, úgy hangolva, hogy egy próbálkozás kb. 0,7 másodpercig tartson a telefonodon, így a találgatás lassú;
- ezután az eredményt HMAC-SHA256-tal pecsételi le egy második kulccsal, amely az Android Keystore-ban él, és nem exportálható.

Az adatkulcsot ez az eredmény zárja le. A találgatás tehát csak a telefonodon lehetséges, egyszerre egy lassú próbálkozással, és a helyes kód vagy minta nélkül az adatkulcs nem állítható vissza, még a telefon felett teljes irányítással rendelkező számára sem.

### Hogyan védett az ujjlenyomattal vagy arccal történő feloldás?
A telefon biztonságos hardvere maga ellenőrzi az ujjlenyomatot, az arcot vagy a képernyőzárat, és csak utána adja ki az adataidat nyitó kulcsot, így egy meghamisított telefonon egy hamis „sikeres” üzenet nem elég. A telefon az ismételt hibás próbálkozásokat is korlátozza. Ha ujjlenyomattal oldod fel, és eltávolítod a telefon képernyőzárát, az Android törli ezt a kulcsot, és az adatok többé nem nyithatók meg.

### Mi történik a titkosítással, amikor törlöm az adataimat?
Az adatok törlése két lépésből áll:
1. A titkosított fájlok minden példányát véletlen bájtokkal írja felül, majd törli.
2. Az adatkulcs helyére új kerül.

A telefon tárhelye néha a fájl felülírása után is megőrizhet régi töredékeket. Ha azonban a kulcs megsemmisült, egyetlen megmaradt töredék sem fejthető vissza soha többé. Ha a beállításaid megtartását választottad, azok egy teljesen új kulccsal újra elmentődnek.

---

## Biztonság

### Hogyan zárolhatom az alkalmazást?
A Wallet Watch mindig zárolva nyílik meg. Első használatkor kiválasztod, hogyan oldod fel:
- **ujjlenyomattal vagy arccal**, tartalékként a telefon képernyőzárával;
- **egy kóddal** csak a Wallet Watchhoz, 6–8 számjegyből (az egyszerű kódokat, például az 123456-et, nem fogadja el);
- **egy mintával** csak a Wallet Watchhoz, amely legalább 6 pontot köt össze.

Ezt később a **Beállítások → Alkalmazászár** menüben módosíthatod. Előbb meg kell erősítened, hogy te vagy az.

### Mikor zárolódik újra?
Amint elhagyod az alkalmazást: másik alkalmazásra váltasz, a kezdőképernyőre lépsz, vagy kikapcsolod a képernyőt. Rövid ideig feloldva marad, amíg az importálandó fájlokat vagy egy export mentési helyét választod ki. Ugyanez érvényes, amíg a megosztási lista nyitva van. Ha az irányítópulton a vissza gombot használod, megkérdezi, hogy **Kilépés** az alkalmazásból vagy **Zárolás**, amely a zár mögött nyitva hagyja.

### Mi van, ha valaki folyamatosan próbálja kitalálni a kódomat vagy mintámat?
5 hibás próbálkozás után minden további hibás próbálkozás után várni kell. Az első várakozás 30 másodperc, és mindegyik további megduplázódik, nagyjából 32 percig. A telefon órájának átállítása nem rövidíti le a várakozást. Minden próbálkozás ráadásul szándékosan extra munkát igényel, így a találgatás még annak is lassú marad, aki megkerüli a várakozást.

### Elfelejtettem a kódomat vagy a mintámat. Most mi legyen?
Koppints az **Elfelejtetted a kódot?** vagy az **Elfelejtetted a mintát?** lehetőségre a zárolási képernyőn:
- **Ha a telefonodon van képernyőzár:** erősítsd meg vele, hogy te vagy az, majd válassz új feloldási módot. Az adataid megmaradnak.
- **Ha a telefonodon nincs képernyőzár:** az egyetlen módja annak, hogy újra bejuss, a kiadási adataid törlése és az újrakezdés. Ez nem vonható vissza.

### Készíthet valaki képernyőképet a pénzügyeimről?
Nem. A képernyőképek és a képernyőfelvétel le vannak tiltva a Wallet Watchban, és a legutóbbi alkalmazások nézetében üresen jelenik meg. A Wallet Watch amíg nyitva van, más alkalmazások lebegő ablakait is elrejti, így azok nem rajzolhatók fölé, hogy rávegyenek valaminek a megérintésére.

### Bejuthatnak más alkalmazások vagy webhelyek a Wallet Watchba?
Nem. Az alkalmazáson belül csak a Wallet Watch saját beépített oldala futhat. A más oldalakra mutató hivatkozások és a más fájlokhoz való hozzáférés le van tiltva. Az importáláshoz kiválasztott fájlokat csak az alkalmazás saját kódja olvassa.

### Hogyan törölhetek mindent?
Lépj a **Beállítások → Az adataid → Minden adatom törlése** menüpontba. Ez véglegesen és biztonságosan törli a tranzakcióidat, számláidat, kategóriáidat és céljaidat, ahogy a „Mi történik a titkosítással, amikor törlöm az adataimat?” részben olvasható. Bejelölheted a **A beállításaim visszaállítása is** lehetőséget is, hogy a sémát, a méretet, az elrendezést, a jelölőket és a kategóriaszíneket is töröld. Ez nem vonható vissza.

A Wallet Watch eltávolítása szintén töröl minden adatot és kulcsot.

---

## A webes verzió

### Van böngészőben futó verzió?
A Wallet Watch weboldalként indult, és ez a verzió ma is működik böngészőben. A telefonos alkalmazás védelmei azonban ott nem érvényesek:
- nincs alkalmazászár;
- nincs Keystore-titkosítás;
- nincs képernyőkép-tiltás.

Böngészőben az adataid az adott böngésző saját tárhelyén maradnak a számítógépeden, és sehová sem kerülnek elküldésre, de nincsenek titkosítva. Valódi pénzügyi adatokhoz az Android-alkalmazást használd.

---

## Segítség

### Hol látom, mi változott az egyes verziókban?
A verziószám a Beállítások alján található. A projekt GitHub-oldalán lévő változásnapló (changelog) minden verzió minden változását felsorolja.

### Nyilvános a Wallet Watch forráskódja?
Igen. A teljes forráskód elérhető a GitHubon a PolyForm Noncommercial License 1.0.0 licenc alatt. Szabadon használhatod, módosíthatod és megoszthatod személyes használatra, kutatásra és más nem kereskedelmi célokra, de nem adhatod el, és más módon sem kereshetsz vele pénzt. Két külső könyvtárat használ, mindkettő be van építve az alkalmazásba, és megtartja a saját licencét: a Mozilla pdf.js könyvtárát a PDF-ek olvasásához (Apache License 2.0) és a flag-icons csomagot a nyelvi zászlókhoz (MIT License).
