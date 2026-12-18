# Wallet Watch: Usein kysytyt kysymykset

## Perusasiat

### Mikä Wallet Watch on?
Wallet Watch on yksityinen kulutuksen kojelauta. Tuot tiliotteesi sovellukseen, ja se näyttää, mihin rahasi menevät: kulutuksen luokittain, kuukausi kuukaudelta ja viikko viikolta, verrattuna tuloihisi. Voit myös seurata budjetteja ja säästötavoitteita.

### Tarvitsenko käyttäjätilin tai tilauksen?
Et. Ei rekisteröitymistä, käyttäjätiliä eikä tilausta. Wallet Watch on ilmainen ja toimii kokonaan puhelimessasi.

### Yhdistyykö se pankkiini?
Ei. Wallet Watch ei koskaan yhdisty pankkiisi eikä mihinkään muuhun. Lataat tiliotteet itse pankistasi ja valitset, mitkä niistä tuot.

### Millä puhelimilla se toimii?
Android 11:llä tai uudemmalla. Se asennetaan APK-tiedostosta projektin GitHub-julkaisusivulta, ja myöhemmät versiot asentuvat päivityksinä ilman, että tietosi katoavat.

### Mitä esimerkkidata näyttää?
Kunnes tuot omat tiliotteesi, kojelauta näyttää keksittyjä lukuja, jotta näet, miten kaikki toimii. Jokaisen osion otsikon vieressä oleva ”Esimerkkidata”-merkki muistuttaa tästä. Kun tuot omat tiliotteesi, tietosi korvaavat esimerkkidatan.

---

## Tiliotteiden tuominen

### Mitä tiedostoja voin tuoda?
- **PDF-tiliotteita**, myös salasanalla suojattuja.
- Pankistasi ladattuja **CSV-tiedostoja**.
- Pankistasi ladattuja **Excel-tiedostoja** (.xlsx). Vanhempi .xls-tiedosto on ensin tallennettava .xlsx- tai CSV-muotoon.
- **OFX-, QFX- ja QBO-tiedostoja**, joita monet pankit tarjoavat Quickeniä, QuickBooksia tai Microsoft Moneya varten. Päivämäärät, summat ja se, tuliko raha sisään vai lähtikö se ulos, luetaan niistä tarkasti.
- **QIF-tiedostoja**, Quickenin vanhempaa muotoa, jota monet pankit tarjoavat yhä.

Voit valita kerralla enintään 12 tiedostoa. Kukin tiedosto voi olla enintään 20 Mt.

### Miten tuon tiedostoja?
Napauta kojelaudan yläreunassa **Tuo** ja valitse tiedostosi. Tietokoneella voit myös pudottaa tiedostot mihin tahansa sivulle. CSV-, OFX- tai QIF-datan voit myös liittää kohdan **Käytä omia tietojasi** alla olevaan kenttään ja napauttaa **Lataa liitetyt tiedot**.

### Näenkö, mitä tuodaan, ennen kuin se tallennetaan?
Kyllä. Jokainen tuonti avaa tarkistusnäkymän, jossa on löydetyt tapahtumat, eikä mitään tallenneta ennen kuin vahvistat. Tässä näkymässä voit:
- poistaa valinnan mistä tahansa tapahtumasta, jota et halua;
- korjata väärin arvatun luokan;
- valita, mille tilille tapahtumat menevät;
- valita **Lisää tietoihini** tai **Korvaa tietoni**.

### Mitä salasanalla suojatulle PDF:lle tapahtuu?
Wallet Watch kysyy salasanaa. Valitse **Avaa** lukeaksesi tiedoston tai **Ohita tiedosto** ohittaaksesi sen ja jatkaaksesi muiden kanssa. Salasanaa käytetään vain tiedoston avaamiseen. Sitä ei koskaan tallenneta.

### Voinko keskeyttää tuonnin kesken?
Kyllä. Sulje ”Luetaan tiliotteita” -ikkuna tai käytä puhelimesi takaisin-elettä. Lukeminen pysähtyy heti, eikä mitään siitä tuonnista tallenneta.

### Entä jos tuon saman tiliotteen kahdesti?
Wallet Watch tunnistaa tapahtumat, jotka ovat jo tiedoissasi, myös ne, jotka olet nimennyt uudelleen. Tarkistusnäkymässä ne on merkitty eikä niitä ole valittu, joten mitään ei lisätä kahdesti.

### Miksi joitakin PDF-tiedostoja ei voi lukea?
Tiliotteet, jotka ovat skannattuja kuvia sivuista, eivät sisällä tekstiä, jota Wallet Watch voisi lukea. Lataa tiliote pankistasi sen sijaan PDF-, CSV-, Excel-, OFX- tai QIF-tiedostona.

### Mitä CSV- tai Excel-tiedostossa pitää olla?
Jokainen tapahtuma tarvitsee päivämäärän, kuvauksen ja summan:
- kauppiaan tai saajan sarake voi korvata kuvauksen;
- veloitussarake voi korvata summan;
- jos tiedostossa on luokkasarake, Wallet Watch käyttää sitä; muuten se arvaa kunkin luokan kuvauksesta;
- Excel-tiedostosta luetaan jokainen taulukko, jossa nämä sarakkeet ovat, ja sarakkeiden nimien yläpuolella olevat rivit ohitetaan.

### Miten tulot lasketaan?
Saapuvat rahat jaetaan luokkiin **Palkka** ja **Sivutulot** tai luomiisi tuloluokkiin. Kaikkia saapuvia rahoja ei lasketa tuloiksi:
- **Siirrot ja korttimaksut** jätetään tulojen ulkopuolelle.
- **Palautukset** eivät myöskään ole tuloja. Jokainen palautus pienentää ostamasi asian luokan kulutusta.
- **Säästöjen korot** ohitetaan. Jokainen tuonti kertoo, montako korkomaksua ohitettiin, jotta voit lisätä ne itse, jos haluat ne mukaan.

### Voinko lisätä tapahtumia käsin?
Kyllä. Kohdan **Käytä omia tietojasi** alla **Lisää meno tai tulo** antaa sinun kirjata menon, tulon tai palautuksen. Valitset päivämäärän, kuvauksen, luokan ja summan sekä tilin, jos tilejä on useampi.

---

## Kojelaudan käyttäminen

### Miten valitsen näytettävät päivämäärät?
Käytä yläreunan painikkeita: **30 päivää**, **3 kuukautta**, **6 kuukautta**, **12 kuukautta**, **Tämä vuosi** tai **Kaikki**. Voit myös kirjoittaa omat alku- ja loppupäivämääräsi. Jokainen kojelaudan osio päivittyy niiden mukaan.

### Miten piilotan tai näytän luokkia?
Napauta kojelaudan yläreunan luokkapainikkeita. Piilotettu luokka jätetään pois kaikista kaavioista ja summista, kunnes napautat sitä uudelleen.

### Mitä kukin osio näyttää?

**Suurimmat menot**
Valitun ajanjakson neljä suurinta kulutusluokkaasi, kukin osuutensa ja viikkosummansa kanssa. Kokonaiskulutuksesi, kuukausi- ja viikkokeskiarvot sekä suurin luokkasi näkyvät kohdan **Kuukausikulutus luokittain** yhteydessä.

**Tavoitteet**
Kulutusbudjettisi ja säästötavoitteesi, kukin edistymisensä kanssa. Katso ”Tavoitteet ja budjetit” alempana.

**Kuukausikulutus luokittain**
Pinottu pylväskaavio jokaisesta kuukaudesta:
- Vie osoitin kuukauden päälle tai napauta sitä nähdäksesi erittelyn.
- Napauta kaavion yläpuolella olevaa luokkaa piilottaaksesi tai näyttääksesi sen.
- Punainen katkoviiva on tulosi. ”Tulot”-kohdan vieressä oleva kytkin näyttää tai piilottaa tämän viivan.

**Tulot**
Saapuneet rahat verrattuna kaikkeen kulutukseesi:
- neljä ruutua: tulot, kulutettu, jää sekä se osa tuloista, jonka säästit;
- piirakkakaavio kunkin tulolajin osuudesta (napauta siivua tai riviä tai vie osoitin sen päälle korostaaksesi sen);
- **Näytä kaavio**: tulojen kaavio kuukausi kuukaudelta;
- **Näytä tapahtumat**: tulomaksusi, joissa voit vaihtaa kunkin maksun luokan tai luoda uuden tuloluokan.

**Mihin rahat menivät**
Kunkin luokan osuus kulutuksestasi. Vaihda näkymien **Piirakka**, **Pylväät** ja **Puukartta** välillä ja napauta luokkaa nähdäksesi sen tapahtumat.

**Viikkoyhteenveto**
Kulutus viikko viikolta, keskimääräinen viikkosi ja tulosi merkittyinä. Se näyttää myös keskimääräisen kulutuksen kunakin viikonpäivänä ja sen, paljonko rahaa jää joka viikko. Viikot ovat maanantaista sunnuntaihin.

**Viikko viikolta**
Viimeisimmät kokonaiset viikkosi (enintään kahdeksan), kukin jaettuna luokkiin ja verrattuna keskimääräiseen viikkoosi:
- keskiarvon ylittävät viikot näytetään punaisella sekä se, paljonko kulutit enemmän;
- keskiarvon alittavat viikot näytetään vihreällä sekä se, paljonko kulutit vähemmän.

**Tapahtumat**
Jokainen valitun ajanjakson tapahtuma. Voit:
- hakea kuvauksista;
- suodattaa luokan mukaan;
- vaihtaa minkä tahansa tapahtuman luokan;
- nimetä tapahtuman uudelleen (katso alempana).

### Voinko nimetä tapahtuman uudelleen?
Kyllä. Nimeä yksi tapahtuma uudelleen tai valitse **Nimeä myös samankaltaiset tapahtumat uudelleen**, jolloin jokainen tapahtuma, jonka kuvauksessa on valitsemasi teksti, nimetään uudelleen. Voit esimerkiksi nimetä kaikki matkakortin lataukset uudelleen yhdellä kertaa.

---

## Luokat

### Mitkä luokat ovat valmiina?
**Kulutus:** Ruoka, Liikenne, Viihde, Tilaukset, Ostokset, Laskut, Terveys, Asuminen, Säästöt, Sijoitukset, Lainat, Luottokortit ja Muut.
**Tulot:** Palkka ja Sivutulot.

### Voinko luoda omia luokkia?
Kyllä. Voit luoda enintään 30, kullekin oma nimi, kuvake ja väri. Luodessasi valitset, onko se **kulutukselle** vai **tuloille**. Voit lisätä luokan mistä tahansa näistä paikoista:
- **Asetukset → Omat luokkasi → Lisää luokka**;
- linkki **Lisää oma luokka** osion Mihin rahat menivät alla;
- linkki **Lisää tuloluokka** tulomaksujesi yläpuolella;
- **Uusi tuloluokka…** tulomaksun luokkaluettelon lopussa. Se siirtää kyseisen maksun uuteen luokkaan.

Omat luokkasi näkyvät jokaisessa kaaviossa, luettelossa ja viennissä samoin kuin valmiit luokat.

### Mitä tapahtuu, jos poistan jonkin omista luokistani?
- Sen kulutus siirtyy luokkaan **Muut**.
- Sen tulomaksut siirtyvät luokkaan **Sivutulot**.

Ennen kuin mitään poistetaan, sinulle kerrotaan, montako tapahtumaa siirretään.

---

## Tavoitteet ja budjetit

### Millaisia tavoitteita voin asettaa?
Napauta **Aseta tavoite** lisätäksesi kumman tahansa lajin:
- **Kulutusbudjetti:** viikko-, kuukausi- tai vuosiraja luokalle, yksi budjetti luokkaa kohden. Sitä verrataan siihen viikkoon, kuukauteen tai vuoteen, johon valitun ajanjaksosi loppu osuu.
- **Säästötavoite:** nimetty tavoitesumma, jolla on alkupäivä ja valinnainen loppupäivä. Niitä voi olla enintään kolme. Säästöihin näiden päivien välillä siirretyt rahat lasketaan niihin. Jos säästötavoitteita on useampi, vanhin täyttyy ensin.

Kunkin tavoitteen edistymispalkissa oleva ohut viiva näyttää, missä olisit tasaisella tahdilla. Voit muokata tai poistaa tavoitteen milloin tahansa.

---

## Tilit

### Voinko pitää eri pankkitilit erillään?
Kyllä. Tilejä voi olla enintään 12:
- lisää tili yläreunan **+**-painikkeella;
- valitse tili tuodessasi, jotta sen tiliotteet pysyvät sen yhteydessä;
- nimeä kukin tili asetuksissa.

### Voinko nähdä kaikki tilini yhdessä?
Kyllä. **Yhdistä tilit** näyttää ne yhtenä, ja **Erota tilit** erottaa ne taas. Voit myös näyttää tai piilottaa kunkin tilin. Jos tilisi ovat eri valuutoissa, yhdistäessä sinulta kysytään kullekin vaihtokurssi, ja kaikki näytetään yhdessä valuutassa näillä kursseilla. Kullekin tilille tallennettu ei muutu, ja **Vaihda kursseja** antaa sinun päivittää kurssit. Jos haluat nähdä tilin toisessa valuutassa, käytä sen nimen vieressä olevaa painiketta, jossa on kaksi kolikkoa ja nuolet (**Kopio toisessa valuutassa**): valitse valuutta, anna kurssi, ja tilistä luodaan kopio, jonka kaikki summat on muunnettu. Alkuperäinen tili pysyy ennallaan.

### Mitä tapahtuu, jos poistan tilin?
Sen tapahtumat poistetaan sen mukana. Sinua pyydetään ensin vahvistamaan.

---

## Mukauttaminen (Asetukset)

### Mitä voin muuttaa asetuksissa?
Avaa asetukset kojelaudan yläreunan valikon (kolme pistettä) hammasrataspainikkeella.

| Asetus | Mitä voit muuttaa |
|---|---|
| **Kieli** | Mikä tahansa sovelluksen kielistä, kukin omalla kielellään lipun kanssa, tai **Automaattinen**, jolloin kieli seuraa puhelintasi. Oikealta vasemmalle kirjoitettavat kielet, kuten arabia, asetellaan oikealta vasemmalle. Päivämäärät ja summat noudattavat kieltä. |
| **Väriteema** | **Yö** (tumma luumunvärinen tausta ja kirkkaat värit) tai **Päivä** (pehmeä vaalea tausta, helppo lukea päivänvalossa). |
| **Käyttöliittymän koko** | Teksti, kaaviot ja painikkeet kokoina Pieni, Oletus, Suuri tai Erittäin suuri. |
| **Kojelaudan asettelu** | Siirrä osioita ylös tai alas, piilota ne, joita et käytä, tai valitse **Palauta järjestys**. **Järjestä osiot** -painikkeella voit myös järjestää osiot suoraan kojelaudalla. |
| **Luokkamerkit** | Näytä luokat väreinä, kuvakkeina tai molempina painikkeissa, selitteissä, työkaluvihjeissä ja tapahtumaluettelossa. Kaaviot käyttävät aina värejä. |
| **Omat luokkasi** | Lisää, muokkaa tai poista omia luokkiasi. |
| **Luokkien värit** | Anna mille tahansa luokalle uusi väri värimalleista, väriympyrästä tai värikoodista. Muutos koskee kaikkia näkymiä molemmissa teemoissa. Saat varoituksen, jos kahta luokkaa on vaikea erottaa toisistaan. **Palauta kaikki värit** palauttaa oletusvärit. |
| **Tilit** | Nimeä tilejä uudelleen tai poista niitä. |
| **Sovelluksen logo** | Neljä logoa: Valpas lompakko, Rahavalitsin, WW-pulssi ja Kulutuslinssi. Puhelimessa valitsemasi logo on myös aloitusnäytön kuvake. Jokainen on saatavilla värillisenä ja yksivärisenä. Aloitusnäytön kuvake vaihtuu, kun poistut sovelluksesta. |
| **Sovelluslukitus** | Miten avaat sovelluksen lukituksen (katso ”Turvallisuus” alempana). |
| **Tietosi** | **Poista kaikki tietoni** (katso alempana). |
| **Palauta sovellus** | Palauttaa kaikki asetukset oletuksiin ja poistaa lisäämäsi luokat (niiden sisältö siirtyy valmiisiin luokkiin). Tapahtumat, tilit ja tavoitteet säilyvät. |

Mitä tahansa maailman valuuttaa voi käyttää. Tuonti asettaa sen, kun tiedostosta käy ilmi sen valuutta (OFX-tiedosto, valuuttasarake, valuutta sarakkeen nimessä tai lukumuodossa tai summien vieressä olevat symbolit, kuten € tai ₹). Voit myös valita **Valuutta** kohdan **Käytä omia tietojasi** alta kojelaudalla. Jos tuonnissa on tiliotteita useammassa kuin yhdessä valuutassa tai eri valuutassa kuin tietosi, tarkistusnäkymä tarjoaa niiden muuntamista: valitse käytettävä valuutta ja anna kurssi kullekin muulle, esimerkiksi pankkisi käyttämä kurssi. Kursseja ei haeta verkosta. Kun muunnat tietosi uuteen valuuttaan, myös budjettisi ja tavoitteesi muunnetaan, ja viimeksi käyttämääsi kurssia ehdotetaan seuraavalla kerralla. Jos valitset **Älä muunna**, kunkin muun valuutan summat menevät omalle tililleen kyseisessä valuutassa, joten eri valuuttoja ei koskaan lasketa yhteen. Budjetit ja tavoitteet pysyvät päävaluutassasi.

### Miksi luokkien värit ovat sellaiset kuin ovat?
Oletusvärit valittiin tietokonehaulla niin, että jokainen luokka näyttää mahdollisimman erilaiselta kuin muut, molemmissa teemoissa. Tämä huomioi myös puna-vihersokeat. Luokilla on myös kuvakkeet ja nimet, joten sinun ei koskaan tarvitse luottaa pelkkään väriin.

---

## Vienti

### Voinko saada tietoni ulos Wallet Watchista?
Kyllä. Napauta **Jaa tai vie** ja valitse:
- **Mitä otetaan mukaan:** tapahtumat, kaaviot ja tavoitteet;
- **Muoto:** PDF-raportti, kuva (PNG), CSV-tiedosto, Excel-työkirja tai OpenDocument-laskentataulukko.

Puhelimessa Android kysyy, minne tiedosto tallennetaan. Jos haluat lähettää sen suoraan toiseen sovellukseen, kuten sähköpostiin tai viestisovellukseen, napauta **Jaa sovellukseen**.

### Ovatko viedyt tiedostot suojattuja?
**Eivät.** Viety tiedosto on tavallinen tiedosto, minne tahansa sen tallennatkin. Sitä ei ole salattu, eikä sovelluslukitus koske sitä. Käsittele sitä kuin paperista tiliotetta: säilytä se turvallisessa paikassa ja poista se, kun et enää tarvitse sitä. Sama koskee jakamaasi tiedostoa: sovellus, johon jaat sen, saa tavallisen kopion.

---

## Tietojen tallennus ja yksityisyys

### Missä tietojani säilytetään?
Vain puhelimessasi, Wallet Watchin omassa yksityisessä tallennustilassa, jota muut sovellukset eivät voi lukea. Wallet Watchilla ei ole palvelimia, eikä mitään koskaan lähetetä verkkoon.

### Voiko Wallet Watch lähettää tietojani jonnekin?
Ei. Sovelluksella ei ole Androidin internet-käyttöoikeutta, joten Android itse estää jokaisen yhteyden, jota sovellus yrittäisi muodostaa. Toisena suojana sovelluksen sisäisen sivun tietoturvakäytäntö estää myös verkkopyynnöt. Sovellus käyttää puhelimesi omaa fonttia, ja PDF-lukija ja kielten liput on rakennettu sovellukseen, joten mitään ei ladata käytön aikana.

### Sisältyvätkö tietoni puhelimen varmuuskopioihin?
Eivät. Pilvivarmuuskopiointi ja siirto puhelimesta toiseen on poistettu käytöstä Wallet Watchilta, joten tietosi eivät voi poistua puhelimesta varmuuskopiossa.

**Muista:** koska varmuuskopiota ei ole, tietojasi ei kopioida minnekään muualle. Jos puhelimesi katoaa tai nollataan, tiedot menetetään. Jos haluat kopion, vie tietosi ja säilytä vienti turvassa (katso ”Ovatko viedyt tiedostot suojattuja?”).

### Mitä tietoja Wallet Watch säilyttää?
- **Tuodut tiedot:** tapahtumasi, tilisi, luokkasi, budjettisi ja tavoitteesi.
- **Näyttöasetukset:** kieli, teema, koko, asettelu, merkit ja värit.

Molemmat tallennetaan salattuina (katso seuraava osio).

Itse tiliotetiedostoja ei säilytetä. Wallet Watch lukee tapahtumat niistä, ja alkuperäiset tiedostot jäävät sinne, mistä valitsit ne.

### Kerääkö Wallet Watch analytiikkaa tai näyttääkö se mainoksia?
Ei. Ei seurantaa, analytiikkaa, mainoksia eikä kaatumisraportointia.

---

## Salaus

### Ovatko tietoni salattuja?
Kyllä. Kaikki, mitä Wallet Watch tallentaa, salataan ennen kuin se kirjoitetaan tallennustilaan: tapahtumasi, tilisi, luokkasi, budjettisi, tavoitteesi ja asetuksesi.

### Miten ne salataan?
- **Salausalgoritmi:** AES-256-GCM, laajasti käytetty standardi. AES-256 pitää tiedot salaisina. GCM havaitsee myös, onko tallennettua tiedostoa muutettu, joten muutetut tiedot hylätään eikä niitä ladata.
- **Avain:** satunnainen 256-bittinen tietoavain, joka luodaan puhelimessasi, kun otat sovelluksen lukituksen käyttöön.
  - Sitä ei koskaan tallenneta sellaisenaan. Se pysyy lukittuna koodillasi tai kuviollasi ja puhelimen näytön lukituksella, ja se on muistissa vain silloin, kun sovelluksen lukitus on avattu.
  - Nämä lukot käyttävät Androidin avainsäilöön (Android Keystore) tallennettuja avaimia; useimmissa puhelimissa avainsäilöä suojaa muusta järjestelmästä erotettu turvallinen laitteisto.
  - Koodilukko toimii vain, kun puhelimen lukitus on avattu. Kun puhelin on lukittu, tietoja ei voi purkaa, ei edes Wallet Watch.
- **Uusi satunnaisuus jokaisessa tallennuksessa:** jokainen tallennus salataan uudella satunnaisarvolla, joten samojen tietojen tallentaminen kahdesti ei koskaan tuota samaa salattua tiedostoa.

### Jos joku kopioi tiedostot puhelimestani, voiko hän lukea tietoni?
Ei. Hän saisi vain salattuja tietoja. Ilman koodiasi, kuviotasi tai näytön lukitusta ja ilman avaimia, joita ei voi ottaa puhelimen avainsäilöstä, niitä ei voi purkaa.

### Tallennetaanko sovelluksen koodi tai kuvio?
Ei koskaan. Sen sijaan juuri se lukitsee tietoavaimen:
- koodi tai kuvio ajetaan ensin PBKDF2-SHA256:n läpi satunnaisella suolalla, säädettynä niin, että jokainen yritys kestää puhelimessasi noin 0,7 sekuntia, mikä tekee arvaamisesta hidasta;
- sen jälkeen tulos sinetöidään HMAC-SHA256:lla käyttäen toista avainta, joka on Android Keystoressa eikä sitä voi viedä ulos.

Tietoavain lukitaan tällä tuloksella. Arvata voi siis vain puhelimessasi, yksi hidas yritys kerrallaan, eikä tietoavainta saa ilman oikeaa koodia tai kuviota palautettua, ei edes se, joka hallitsee puhelinta täysin.

### Miten sormenjälki- tai kasvolukituksen avaaminen on suojattu?
Puhelimen turvallinen laitteisto tarkistaa itse sormenjälkesi, kasvosi tai näytön lukituksen ja vasta sitten luovuttaa avaimen, joka avaa tietosi, joten väärennetty "onnistui"-viesti peukaloidussa puhelimessa ei riitä. Puhelin myös rajoittaa toistuvia vääriä yrityksiä. Jos avaat lukituksen sormenjäljellä ja poistat puhelimen näytön lukituksen, Android poistaa tämän avaimen, eikä tietoja voi enää avata.

### Mitä salaukselle tapahtuu, kun poistan tietoni?
Tietojen poistamisessa on kaksi vaihetta:
1. Salattujen tiedostojen jokainen kopio korvataan satunnaisilla tavuilla ja poistetaan sitten.
2. Tietoavain korvataan uudella.

Puhelimen tallennustila voi joskus säilyttää vanhoja palasia senkin jälkeen, kun tiedosto on korvattu. Mutta kun avain on poissa, yhdenkään jäljelle jääneen palasen salausta ei voi enää koskaan purkaa. Jos valitsit asetustesi säilyttämisen, ne tallennetaan uudelleen täysin uudella avaimella.

---

## Turvallisuus

### Miten lukitsen sovelluksen?
Wallet Watch avautuu aina lukittuna. Ensimmäisellä käyttökerralla valitset, miten avaat lukituksen:
- **sormenjälki tai kasvot**, puhelimen näytön lukitus varalla;
- **koodi** vain Wallet Watchille, 6–8 numeroa (yksinkertaisia koodeja, kuten 123456, ei hyväksytä);
- **kuvio** vain Wallet Watchille, joka yhdistää vähintään 6 pistettä.

Voit muuttaa tätä myöhemmin kohdassa **Asetukset → Sovelluslukitus**. Sinua pyydetään ensin vahvistamaan, että olet sinä.

### Milloin sovellus lukittuu uudelleen?
Heti kun poistut siitä: vaihdat sovellusta, siirryt aloitusnäyttöön tai sammutat näytön. Se pysyy hetken auki, kun valitset tuotavia tiedostoja tai viennin tallennuspaikkaa. Sama pätee, kun jakoluettelo on auki. Kun käytät kojelaudalla takaisin-toimintoa, sinulta kysytään, haluatko **Poistu** sovelluksesta vai **Lukitse**, joka jättää sen auki lukituksen taakse.

### Entä jos joku yrittää arvata koodiani tai kuviotani yhä uudelleen?
Viiden väärän yrityksen jälkeen jokaista seuraavaa väärää yritystä seuraa odotus. Ensimmäinen odotus on 30 sekuntia, ja jokainen seuraava kaksinkertaistuu, noin 32 minuuttiin asti. Puhelimen kellon muuttaminen ei lyhennä odotusta. Jokainen yritys vaatii lisäksi tarkoituksellista lisätyötä, joten arvaaminen pysyy hitaana silloinkin, kun joku kiertää odotusajat.

### Unohdin koodini tai kuvioni. Mitä nyt?
Napauta lukitusnäytössä **Unohditko koodin?** tai **Unohditko kuvion?**:
- **Jos puhelimessasi on näytön lukitus:** vahvista sillä, että olet sinä, ja valitse sitten uusi tapa avata lukitus. Tietosi säilyvät.
- **Jos puhelimessasi ei ole näytön lukitusta:** ainoa tapa päästä takaisin sisään on poistaa kulutustietosi ja aloittaa alusta. Tätä ei voi perua.

### Voiko joku ottaa kuvakaappauksen raha-asioistani?
Ei. Kuvakaappaukset ja näytön tallennus on estetty Wallet Watchissa, ja sovellus näkyy tyhjänä viimeisimpien sovellusten näkymässä. Wallet Watch piilottaa myös muiden sovellusten kelluvat ikkunat ollessaan auki, joten niitä ei voi piirtää sen päälle huijatakseen sinut napauttamaan jotain.

### Pääsevätkö muut sovellukset tai verkkosivustot Wallet Watchiin?
Eivät. Sovelluksen sisällä voi toimia vain Wallet Watchin oma sisäänrakennettu sivu. Linkit muille sivuille ja pääsy muihin tiedostoihin on estetty. Tuotavaksi valitsemiasi tiedostoja lukee vain sovelluksen oma koodi.

### Miten poistan kaiken?
Siirry kohtaan **Asetukset → Tietosi → Poista kaikki tietoni**. Tämä poistaa pysyvästi ja turvallisesti tapahtumasi, tilisi, luokkasi ja tavoitteesi, kuten kohdassa ”Mitä salaukselle tapahtuu, kun poistan tietoni?” kuvataan. Voit myös valita **Palauta myös asetukseni**, jolloin myös teemasi, kokosi, asettelusi, merkkisi ja luokkiesi värit tyhjennetään. Tätä ei voi perua.

Wallet Watchin asennuksen poistaminen poistaa myös kaikki sen tiedot ja avaimet.

---

## Verkkoversio

### Onko olemassa versiota, joka toimii selaimessa?
Wallet Watch sai alkunsa verkkosivuna, ja se versio toimii yhä selaimessa. Puhelinsovelluksen suojaukset eivät kuitenkaan koske sitä:
- ei sovelluslukitusta;
- ei Keystore-salausta;
- ei kuvakaappausten estoa.

Selaimessa tietosi pysyvät kyseisen selaimen omassa tallennustilassa tietokoneellasi eikä niitä lähetetä minnekään, mutta niitä ei ole salattu. Käytä oikeille taloustiedoille Android-sovellusta.

---

## Ohjeet

### Mistä näen, mitä kussakin versiossa on muuttunut?
Versionumero on asetusten alareunassa. Projektin GitHub-sivun muutosloki (changelog) listaa jokaisen version jokaisen muutoksen.

### Onko Wallet Watchin lähdekoodi julkinen?
Kyllä. Koko lähdekoodi on saatavilla GitHubissa PolyForm Noncommercial License 1.0.0 -lisenssillä. Saat vapaasti käyttää, muokata ja jakaa sitä henkilökohtaiseen käyttöön, tutkimukseen ja muihin ei-kaupallisiin tarkoituksiin, mutta et saa myydä sitä tai muuten ansaita sillä rahaa. Se käyttää kahta kolmannen osapuolen kirjastoa, jotka molemmat on rakennettu sovellukseen ja jotka säilyttävät omat lisenssinsä: Mozillan pdf.js PDF-tiedostojen lukemiseen (Apache License 2.0) ja flag-icons kielten lippuihin (MIT License).
