# Wallet Watch: Domande frequenti

## Le basi

### Che cos’è Wallet Watch?
Wallet Watch è una dashboard privata delle tue spese. Importi i tuoi estratti conto e ti mostra dove vanno i tuoi soldi: spese per categoria, mese per mese e settimana per settimana, a confronto con le tue entrate. Puoi anche seguire budget e obiettivi di risparmio.

### Mi serve un account o un abbonamento?
No. Niente registrazione, niente account e niente abbonamento. Wallet Watch è gratuito e funziona interamente sul tuo telefono.

### Si collega alla mia banca?
No. Wallet Watch non si collega mai alla tua banca né a nient’altro. Scarichi tu gli estratti conto dalla tua banca e scegli quali importare.

### Su quali telefoni funziona?
Su Android 11 o versioni successive. Si installa dal file APK nella pagina delle versioni del progetto su GitHub, e le versioni successive si installano come aggiornamenti senza perdere i tuoi dati.

### Cosa mostrano i dati di esempio?
Finché non importi i tuoi estratti conto, la dashboard mostra cifre inventate per farti vedere come funziona tutto. Un’etichetta «Dati di esempio» accanto al titolo di ogni sezione te lo ricorda. Importando i tuoi estratti conto, i dati di esempio vengono sostituiti.

---

## Importare gli estratti conto

### Quali file posso importare?
- **Estratti conto PDF**, anche quelli protetti da password.
- **File CSV** scaricati dalla tua banca.
- **File Excel** (.xlsx) scaricati dalla tua banca. Un vecchio file .xls va prima salvato come .xlsx o CSV.
- **File OFX, QFX e QBO**, il download che molte banche offrono per Quicken, QuickBooks o Microsoft Money. Date, importi e soldi in entrata o in uscita vengono letti esattamente da questi file.
- **File QIF**, il vecchio formato di Quicken che molte banche offrono ancora.

Puoi scegliere fino a 12 file alla volta. Ogni file può arrivare a 20 MB.

### Come importo?
Tocca **Importa** in alto nella dashboard e scegli i tuoi file. Su un computer puoi anche trascinare i file in un punto qualsiasi della pagina. Per i dati CSV, OFX o QIF puoi anche incollare il contenuto del file nella casella sotto **Usa i tuoi dati** e toccare **Carica i dati incollati**.

### Posso controllare cosa viene importato prima che sia salvato?
Sì. Ogni importazione apre una schermata di verifica con le transazioni trovate, e non viene salvato nulla finché non confermi. In quella schermata puoi:
- deselezionare le transazioni che non vuoi;
- correggere una categoria indovinata male;
- scegliere in quale conto vanno le transazioni;
- scegliere **Aggiungi ai miei dati** o **Sostituisci i miei dati**.

### Cosa succede con un PDF protetto da password?
Wallet Watch ti chiede la password. Scegli **Apri** per leggere il file, oppure **Salta questo file** per escluderlo e continuare con gli altri. La password serve solo ad aprire il file. Non viene mai salvata.

### Posso interrompere un’importazione a metà?
Sì. Chiudi la finestra «Lettura degli estratti conto» oppure usa il gesto Indietro del telefono. La lettura si ferma subito e non viene salvato nulla di quell’importazione.

### E se importo due volte lo stesso estratto conto?
Wallet Watch riconosce le transazioni già presenti nei tuoi dati, anche quelle che hai rinominato. Vengono segnalate nella schermata di verifica e lasciate deselezionate, quindi nulla viene aggiunto due volte.

### Perché non riesce a leggere alcuni PDF?
Gli estratti conto scansionati, cioè immagini di pagine, non contengono testo che Wallet Watch possa leggere. Scarica invece l’estratto conto dalla tua banca in PDF, CSV, Excel, OFX o QIF.

### Cosa deve contenere un file CSV o Excel?
Ogni transazione ha bisogno di una data, una descrizione e un importo:
- una colonna esercente o beneficiario può fare da descrizione;
- una colonna addebiti può fare da importo;
- se il file ha una colonna categoria, Wallet Watch la usa; altrimenti indovina ogni categoria dalla descrizione;
- in un file Excel viene letto ogni foglio con queste colonne, e le righe sopra i nomi delle colonne vengono saltate.

### Come vengono calcolate le entrate?
Il denaro in arrivo viene diviso tra **Stipendio** e **Lavoro extra**, oppure nelle categorie di entrate che crei tu. Parte del denaro in arrivo non conta come entrata:
- **Bonifici tra conti e pagamenti della carta** non sono contati tra le entrate.
- **I rimborsi** non sono entrate. Ognuno riduce la spesa nella categoria di ciò che è stato acquistato.
- **Gli interessi sui risparmi** non sono contati. Ogni importazione ti dice quanti pagamenti di interessi ha saltato, così puoi aggiungerli tu se vuoi che contino.

### Posso aggiungere transazioni a mano?
Sì. In **Usa i tuoi dati**, **Aggiungi una spesa o un’entrata** ti permette di inserire una spesa, un’entrata o un rimborso. Scegli data, descrizione, categoria e importo, e il conto se ne hai più di uno.

---

## Usare la dashboard

### Come scelgo le date mostrate?
Usa i pulsanti in alto: **30 giorni**, **3 mesi**, **6 mesi**, **12 mesi**, **Quest’anno** o **Tutto**. Puoi anche inserire le tue date di inizio e di fine. Tutte le sezioni della dashboard si aggiornano.

### Come nascondo o mostro le categorie?
Tocca le etichette delle categorie vicino alla parte alta della dashboard. Una categoria nascosta resta esclusa da tutti i grafici e i totali finché non la tocchi di nuovo.

### Cosa mostra ogni sezione?

**Spese principali**
Le tue quattro categorie di spesa principali nelle date scelte, ognuna con la sua quota della spesa e il suo importo settimanale. La spesa totale, le medie mensile e settimanale e la categoria principale si trovano con **Spesa mensile per categoria**.

**Obiettivi**
I tuoi budget di spesa e obiettivi di risparmio, ognuno con il suo avanzamento. Vedi «Obiettivi e budget» più sotto.

**Spesa mensile per categoria**
Un grafico a barre impilate per ogni mese:
- Passa sopra un mese o toccalo per vederne il dettaglio.
- Tocca una categoria sopra il grafico per nasconderla o mostrarla.
- La linea rossa tratteggiata sono le tue entrate. Un interruttore accanto a «Entrate» mostra o nasconde la linea.

**Entrate**
Il denaro in arrivo a confronto con tutto quello che hai speso:
- quattro riquadri: Entrate, Speso, Avanzato e la quota delle entrate che hai tenuto;
- un grafico circolare con la quota di ogni tipo di entrata (tocca o passa sopra una fetta o una riga per evidenziarla);
- **Mostra grafico**: un grafico delle entrate mese per mese;
- **Mostra transazioni**: le tue entrate ricevute, dove puoi cambiare la categoria di ogni pagamento o creare una nuova categoria di entrate.

**Dove sono finiti**
La quota della spesa di ogni categoria. Passa tra le viste **Cerchio**, **Barra** e **Mappa ad albero**, e tocca una categoria per vederne le transazioni.

**Riepilogo settimanale**
La spesa settimana per settimana, con la tua settimana media e le tue entrate segnate. Mostra anche la spesa media per ogni giorno della settimana e quanto ti avanza a settimana. Le settimane vanno da lunedì a domenica.

**Settimana per settimana**
Le tue settimane complete più recenti (fino a otto), ognuna divisa per categoria e confrontata con la tua settimana media:
- le settimane sopra la media appaiono in rosso, con quanto hai speso in più;
- le settimane sotto la media appaiono in verde, con quanto hai speso in meno.

**Transazioni**
Tutte le transazioni nelle date scelte. Puoi:
- cercare nelle descrizioni;
- filtrare per categoria;
- cambiare la categoria di qualsiasi transazione;
- rinominare una transazione (vedi sotto).

### Posso rinominare una transazione?
Sì. Rinomina una sola transazione, oppure seleziona **Rinomina anche le transazioni simili** per rinominare tutte le transazioni la cui descrizione contiene il testo che scegli. Per esempio, puoi rinominare in un colpo solo tutte le ricariche di una tessera dei trasporti.

---

## Categorie

### Quali categorie sono già incluse?
**Spese:** Cibo, Trasporti, Svago, Abbonamenti, Acquisti, Bollette, Salute, Abitazione, Risparmi, Investimenti, Prestiti, Carte di credito e Altro.
**Entrate:** Stipendio e Lavoro extra.

### Posso creare le mie categorie?
Sì. Puoi crearne fino a 30, ognuna con nome, icona e colore propri. Quando ne crei una scegli se è per le **Spese** o per le **Entrate**. Puoi aggiungere una categoria da uno qualsiasi di questi punti:
- **Impostazioni → Le tue categorie → Aggiungi categoria**;
- il link **Aggiungi una categoria personalizzata** sotto Dove sono finiti;
- il link **Aggiungi una categoria di entrate** sopra le tue entrate ricevute;
- **Nuova categoria di entrate…** in fondo all’elenco delle categorie di un’entrata. Così quel pagamento viene spostato nella nuova categoria.

Le tue categorie compaiono in ogni grafico, elenco ed esportazione, proprio come quelle incluse.

### Cosa succede se elimino una delle mie categorie?
- Le sue spese passano in **Altro**.
- Le sue entrate passano in **Lavoro extra**.

Prima di eliminare qualsiasi cosa, ti viene detto quante transazioni verranno spostate.

---

## Obiettivi e budget

### Che tipi di obiettivi posso impostare?
Tocca **Imposta un obiettivo** per aggiungere uno dei due tipi:
- **Budget di spesa:** un limite per una categoria a settimana, al mese o all’anno, un budget per categoria. Viene confrontato con la settimana, il mese o l’anno che contiene la fine delle date scelte.
- **Obiettivo di risparmio:** un importo da raggiungere, con un nome, una data di inizio e una data di fine facoltativa. Puoi averne fino a tre. Il denaro messo in Risparmi tra quelle date conta per raggiungerli. Se hai più di un obiettivo di risparmio, il più vecchio si riempie per primo.

Una linea sottile sulla barra di avanzamento di ogni obiettivo indica dove saresti con un ritmo costante. Puoi modificare o eliminare un obiettivo in qualsiasi momento.

---

## Conti

### Posso tenere separati conti bancari diversi?
Sì. Puoi avere fino a 12 conti:
- aggiungine uno con il pulsante **+** in alto;
- scegli un conto quando importi, così i suoi estratti restano lì;
- dai un nome a ogni conto nelle Impostazioni.

### Posso vedere tutti i miei conti insieme?
Sì. **Unisci i conti** li mostra come uno solo, e **Separa i conti** li divide di nuovo. Puoi anche mostrare o nascondere ogni conto. Se i tuoi conti sono in valute diverse, unirli ti chiede un tasso di cambio per ciascuna e mostra tutto in una sola valuta a quei tassi. Ciò che è salvato in ogni conto non cambia, e **Modifica tassi** ti permette di aggiornarli. Per vedere un conto in un’altra valuta, usa il pulsante con due monete e delle frecce accanto al suo nome (**Copia in un’altra valuta**): scegli la valuta, inserisci il tasso e viene creata una copia del conto con tutti gli importi convertiti. L’originale resta com’era.

### Cosa succede se rimuovo un conto?
Le sue transazioni vengono eliminate insieme al conto. Prima ti viene chiesto di confermare.

---

## A modo tuo (Impostazioni)

### Cosa posso cambiare nelle Impostazioni?
Apri le Impostazioni con il pulsante a forma di ingranaggio nel menu (tre puntini) in alto nella dashboard.

| Impostazione | Cosa puoi cambiare |
|---|---|
| **Lingua** | Una qualsiasi delle lingue dell'app, ognuna mostrata nella propria lingua con una bandiera, oppure **Automatica** per seguire il telefono. Le lingue che si scrivono da destra a sinistra, come l'arabo, sono impaginate così. Date e importi seguono la lingua. |
| **Schema di colori** | **Notte** (uno sfondo prugna scuro con colori vivaci) o **Giorno** (uno sfondo chiaro e morbido, facile da leggere alla luce del giorno). |
| **Dimensione dell’interfaccia** | Testi, grafici e pulsanti in dimensione Piccola, Normale, Grande o Molto grande. |
| **Layout della dashboard** | Sposta le sezioni in su o in giù, nascondi quelle che non usi o tocca **Ripristina ordine**. Puoi anche riordinare le sezioni direttamente dalla dashboard con il pulsante **Riordina le sezioni**. |
| **Simboli delle categorie** | Mostra le categorie con colori, icone o entrambi nelle etichette, nelle legende, nei suggerimenti e nell’elenco delle transazioni. I grafici usano sempre il colore. |
| **Le tue categorie** | Aggiungi, modifica o elimina le tue categorie. |
| **Colori delle categorie** | Dai un nuovo colore a qualsiasi categoria, scegliendolo tra i campioni, dalla ruota dei colori o con un codice colore. La modifica vale ovunque, in entrambi gli schemi. Se due categorie diventano difficili da distinguere, ricevi un avviso. **Ripristina tutti i colori** torna ai colori predefiniti. |
| **Conti** | Rinomina o rimuovi i conti. |
| **Logo dell’app** | Quattro loghi: Portafoglio vigile, Quadrante del denaro, Impulso WW e Lente sulle spese. Sul telefono, il logo scelto è anche l’icona della schermata Home. Ognuno è disponibile a colori e monocromatico. L’icona nella schermata Home cambia quando esci dall’app. |
| **Blocco dell’app** | Come sblocchi l’app (vedi «Sicurezza» più sotto). |
| **I tuoi dati** | **Elimina tutti i miei dati** (vedi sotto). |
| **Ripristina app** | Riporta tutte le impostazioni ai valori predefiniti e rimuove le categorie che hai aggiunto (il loro contenuto passa in categorie predefinite). Transazioni, conti e obiettivi vengono conservati. |

Si può usare qualsiasi valuta del mondo. Un'importazione la imposta quando il file indica in quale valuta è (un file OFX, una colonna della valuta, una valuta nel nome di una colonna o nel formato dei numeri, oppure simboli come € o ₹ accanto agli importi). Puoi anche scegliere la **valuta** in **Usa i tuoi dati**, nella dashboard. Se un'importazione contiene estratti in più valute, o in una valuta diversa da quella dei tuoi dati, la schermata di controllo propone di convertirli: scegli la valuta da usare e inserisci il tasso per ciascuna delle altre, ad esempio quello applicato dalla tua banca. I tassi non vengono cercati online. Convertire i tuoi dati in una nuova valuta converte anche budget e obiettivi, e la volta successiva ti viene proposto l'ultimo tasso usato. Se scegli **Non convertire**, gli importi in ogni altra valuta vanno in un conto a sé, in quella valuta, così valute diverse non vengono mai sommate. Budget e obiettivi restano nella tua valuta principale.

### Perché le categorie hanno proprio questi colori?
I colori predefiniti sono stati scelti con una ricerca al computer perché ogni categoria appaia il più diversa possibile da tutte le altre, in entrambi gli schemi, anche per chi ha un daltonismo rosso-verde. Le categorie hanno anche icone e nomi, quindi non devi mai affidarti al solo colore.

---

## Esportare

### Posso portare i miei dati fuori da Wallet Watch?
Sì. Tocca **Condividi o esporta** e scegli:
- **Cosa includere:** transazioni, grafici e obiettivi;
- **Il formato:** un report PDF, un’immagine (PNG), un file CSV, una cartella di lavoro Excel o un foglio di calcolo OpenDocument.

Sul telefono, Android ti chiede dove salvare il file. Per inviarlo direttamente a un’altra app, come l’email o un’app di messaggi, tocca **Condividi con un’app**.

### I file esportati sono protetti?
**No.** Un file esportato è un file normale, ovunque tu lo salvi. Non è cifrato e non è protetto dal blocco dell’app. Trattalo come un estratto conto cartaceo: tienilo in un posto sicuro ed eliminalo quando non ti serve più. Lo stesso vale per un file condiviso: l’app con cui lo condividi ne riceve una copia normale.

---

## Archiviazione dei dati e privacy

### Dove vengono conservati i miei dati?
Solo sul tuo telefono, nello spazio privato di Wallet Watch, che le altre app non possono leggere. Wallet Watch non ha server e non viene mai caricato nulla.

### Wallet Watch può inviare i miei dati da qualche parte?
No. L’app non ha il permesso di accesso a internet di Android, quindi è Android stesso a bloccare qualsiasi connessione che l’app possa tentare. Come seconda protezione, la pagina dentro l’app ha una politica di sicurezza che blocca anche le richieste di rete. L’app usa il carattere del tuo telefono, e il lettore PDF e le bandiere delle lingue sono integrati nell’app, quindi non viene scaricato nulla mentre la usi.

### I miei dati sono inclusi nei backup del telefono?
No. Il backup nel cloud e il trasferimento da un telefono all’altro sono disattivati per Wallet Watch, quindi i tuoi dati non possono lasciare il telefono in un backup.

**Tieni presente:** poiché non c’è un backup, i tuoi dati non vengono copiati da nessun’altra parte. Se perdi o ripristini il telefono, vanno persi. Esporta una copia se ne vuoi una, e tienila al sicuro (vedi «I file esportati sono protetti?»).

### Quali dati conserva Wallet Watch?
- **Dati importati:** transazioni, conti, categorie, budget e obiettivi.
- **Impostazioni di visualizzazione:** lingua, schema, dimensione, layout, simboli e colori.

Entrambi sono archiviati cifrati (vedi la sezione successiva).

I file dei tuoi estratti conto non vengono conservati. Wallet Watch ne legge le transazioni, e i file originali restano dove li hai scelti.

### Wallet Watch raccoglie statistiche o mostra pubblicità?
No. Niente tracciamento, niente statistiche d’uso, niente pubblicità e niente segnalazioni di arresti anomali.

---

## Cifratura

### I miei dati sono cifrati?
Sì. Tutto ciò che Wallet Watch salva viene cifrato prima di essere scritto in memoria: transazioni, conti, categorie, budget, obiettivi e impostazioni.

### Come vengono cifrati?
- **L’algoritmo:** AES-256-GCM, uno standard molto diffuso. AES-256 mantiene segreti i dati. GCM rileva inoltre se il file salvato è stato manomesso, così i dati alterati vengono rifiutati invece di essere caricati.
- **La chiave:** una chiave dati casuale a 256 bit, creata sul telefono quando imposti il blocco dell'app.
  - Non viene mai salvata così com'è. Resta bloccata dal tuo codice o dalla tua sequenza e dal blocco schermo del telefono, e si trova in memoria solo mentre l'app è sbloccata.
  - Questi blocchi usano chiavi conservate nell'archivio chiavi di Android (Android Keystore), che sulla maggior parte dei telefoni si basa su hardware sicuro, separato dal resto del sistema.
  - Il blocco con codice funziona solo mentre il telefono è sbloccato. A telefono bloccato i dati non si possono decifrare, nemmeno da Wallet Watch.
- **Un nuovo valore casuale a ogni salvataggio:** ogni salvataggio viene cifrato con un nuovo valore casuale, quindi salvare due volte gli stessi dati non produce mai lo stesso file cifrato.

### Qualcuno potrebbe leggere i miei dati copiando i file dal mio telefono?
No. Otterrebbe solo dati cifrati. Senza il tuo codice, la sequenza o il blocco schermo, e senza chiavi che non si possono estrarre dall'archivio chiavi del telefono, non si possono decifrare.

### Il mio codice o la mia sequenza dell’app vengono salvati?
Mai. È invece ciò che blocca la chiave dati:
- il codice o la sequenza passa prima per PBKDF2-SHA256 con un sale casuale, regolato in modo che ogni tentativo richieda circa 0,7 secondi sul tuo telefono, così indovinare è lento;
- il risultato viene poi sigillato con HMAC-SHA256, usando una seconda chiave che si trova nell’archivio chiavi di Android e non può essere esportata.

La chiave dati viene bloccata con quel risultato. Quindi si può tentare solo sul tuo telefono, un tentativo lento dopo l'altro, e senza il codice o la sequenza giusti la chiave dati non si può recuperare, nemmeno da chi ha il pieno controllo del telefono.

### Come resta sicuro lo sblocco con impronta o volto?
L'hardware sicuro del telefono verifica da sé l'impronta, il volto o il blocco schermo, e solo allora rilascia la chiave che apre i tuoi dati: simulare un messaggio di "riuscito" su un telefono manomesso non basta. Il telefono limita anche i tentativi errati ripetuti. Se usi lo sblocco con impronta e rimuovi il blocco schermo del telefono, Android cancella quella chiave e i dati non si possono più aprire.

### Cosa succede alla cifratura quando elimino i miei dati?
L’eliminazione dei dati avviene in due passaggi:
1. Ogni copia dei file cifrati viene sovrascritta con byte casuali e poi eliminata.
2. La chiave dati viene sostituita con una nuova.

La memoria del telefono a volte conserva vecchi frammenti dopo che un file è stato sovrascritto. Una volta distrutta la chiave, però, nessun frammento rimasto potrà mai essere decifrato. Se hai scelto di mantenere le impostazioni, vengono salvate di nuovo con una chiave nuova.

---

## Sicurezza

### Come blocco l’app?
Wallet Watch si apre sempre bloccata. La prima volta che la usi scegli come sbloccarla:
- **Impronta o volto**, con il blocco schermo del telefono come alternativa;
- **Un codice** solo per Wallet Watch, da 6 a 8 cifre (i codici facili come 123456 vengono rifiutati);
- **Una sequenza** solo per Wallet Watch, che collega almeno 6 punti.

Puoi cambiarlo più tardi in **Impostazioni → Blocco dell’app**. Prima ti verrà chiesto di confermare che sei tu.

### Quando si blocca di nuovo?
Appena esci dall’app: passando a un’altra app, andando alla schermata Home o spegnendo lo schermo. Resta sbloccata per un breve momento mentre scegli i file da importare o dove salvare un’esportazione. Lo stesso vale mentre l’elenco di condivisione è aperto. Quando usi Indietro nella dashboard, ti viene chiesto se vuoi **Uscire** dall’app o **Bloccarla**, che la lascia aperta dietro il blocco.

### E se qualcuno continua a provare a indovinare il mio codice o la mia sequenza?
Dopo 5 tentativi sbagliati, ogni nuovo errore comporta un’attesa. La prima attesa è di 30 secondi e ognuna delle successive raddoppia, fino a circa 32 minuti. Cambiare l’ora del telefono non accorcia l’attesa. Ogni tentativo richiede anche un lavoro extra voluto, quindi indovinare resta lento anche per chi aggira le attese.

### Ho dimenticato il codice o la sequenza. E ora?
Tocca **Hai dimenticato il codice?** o **Hai dimenticato la sequenza?** nella schermata di blocco:
- **Se il telefono ha un blocco schermo:** conferma con quello, poi scegli un nuovo modo di sbloccare. I tuoi dati restano.
- **Se il telefono non ha un blocco schermo:** l’unico modo per rientrare è cancellare i tuoi dati di spesa e ricominciare. L’operazione non si può annullare.

### Qualcuno può fare uno screenshot delle mie finanze?
No. Screenshot e registrazione dello schermo sono bloccati in Wallet Watch, e l’app appare vuota nella vista delle app recenti. Mentre è aperta, Wallet Watch nasconde anche le finestre mobili delle altre app, così non possono sovrapporsi per indurti a toccare qualcosa.

### Altre app o siti web possono entrare in Wallet Watch?
No. Nell’app può funzionare solo la pagina integrata di Wallet Watch. I link ad altre pagine e l’accesso ad altri file sono bloccati. I file che scegli di importare vengono letti solo dal codice dell’app stessa e da nient’altro.

### Come elimino tutto?
Vai in **Impostazioni → I tuoi dati → Elimina tutti i miei dati**. In questo modo transazioni, conti, categorie e obiettivi vengono eliminati in modo definitivo e sicuro, come descritto in «Cosa succede alla cifratura quando elimino i miei dati?». Puoi selezionare **Ripristina anche le mie impostazioni** per cancellare anche schema, dimensione, layout, simboli e colori delle categorie. L’operazione non si può annullare.

Anche disinstallare Wallet Watch elimina tutti i suoi dati e le sue chiavi.

---

## La versione web

### Esiste una versione che funziona nel browser?
Wallet Watch è nato come pagina web, e quella versione funziona ancora in un browser. Lì però non valgono le protezioni dell’app per telefono:
- non c’è il blocco dell’app;
- non c’è la cifratura con l’archivio chiavi;
- gli screenshot non sono bloccati.

In un browser i tuoi dati restano nella memoria di quel browser sul tuo computer e non vengono inviati da nessuna parte, ma non sono cifrati. Per dati finanziari reali, usa l’app Android.

---

## Aiuto

### Dove posso vedere cosa è cambiato in ogni versione?
Il numero di versione si trova in fondo alle Impostazioni. Il registro delle modifiche nella pagina GitHub del progetto elenca tutte le modifiche di ogni versione.

### Il codice sorgente di Wallet Watch è pubblico?
Sì. Tutto il codice sorgente è su GitHub con la licenza PolyForm Noncommercial License 1.0.0. Puoi usarlo, modificarlo e condividerlo per uso personale, ricerca e altri scopi non commerciali, ma non venderlo né guadagnarci in nessun altro modo. Usa due librerie di terze parti, entrambe integrate nell’app e con le proprie licenze: pdf.js di Mozilla (licenza Apache 2.0) per leggere i PDF e flag-icons (licenza MIT) per le bandiere delle lingue.
