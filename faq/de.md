# Wallet Watch: Häufige Fragen

## Grundlagen

### Was ist Wallet Watch?
Wallet Watch ist eine private Ausgabenübersicht. Du importierst deine Kontoauszüge, und die App zeigt dir, wohin dein Geld geht: Ausgaben nach Kategorie, Monat für Monat und Woche für Woche, im Vergleich zu deinen Einnahmen. Du kannst auch Budgets und Sparziele verfolgen.

### Brauche ich ein Konto oder ein Abo?
Nein. Es gibt keine Anmeldung, kein Benutzerkonto und kein Abo. Wallet Watch ist kostenlos und läuft komplett auf deinem Handy.

### Verbindet sich die App mit meiner Bank?
Nein. Wallet Watch verbindet sich nie mit deiner Bank oder mit irgendetwas anderem. Du lädst die Auszüge selbst bei deiner Bank herunter und wählst aus, welche du importierst.

### Auf welchen Handys läuft die App?
Auf Android 11 oder neuer. Sie wird mit der APK-Datei von der Release-Seite des Projekts auf GitHub installiert, und neuere Versionen werden als Update installiert, ohne dass deine Daten verloren gehen.

### Was zeigen die Beispieldaten?
Bis du deine eigenen Auszüge importierst, zeigt die Übersicht erfundene Zahlen, damit du siehst, wie alles funktioniert. Ein Hinweis „Beispieldaten“ neben jeder Abschnittsüberschrift erinnert dich daran. Wenn du deine eigenen Auszüge importierst, ersetzen sie die Beispieldaten.

---

## Auszüge importieren

### Welche Dateien kann ich importieren?
- **PDF-Kontoauszüge**, auch passwortgeschützte.
- **CSV-Dateien**, die du bei deiner Bank heruntergeladen hast.
- **Excel-Dateien** (.xlsx), die du bei deiner Bank heruntergeladen hast. Eine alte .xls-Datei musst du vorher als .xlsx oder CSV speichern.
- **OFX-, QFX- und QBO-Dateien**, der Download, den viele Banken für Quicken, QuickBooks oder Microsoft Money anbieten. Datum, Betrag und ob Geld ein- oder ausgeht werden genau aus diesen Dateien gelesen.
- **QIF-Dateien**, das ältere Quicken-Format, das viele Banken noch anbieten.

Du kannst bis zu 12 Dateien auf einmal auswählen. Jede Datei darf bis zu 20 MB groß sein.

### Wie importiere ich?
Tippe oben in der Übersicht auf **Importieren** und wähle deine Dateien aus. Am Computer kannst du Dateien auch irgendwo auf der Seite ablegen. CSV-, OFX- oder QIF-Daten kannst du außerdem in das Feld unter **Eigene Daten verwenden** einfügen und dann auf **Eingefügte Daten laden** tippen.

### Kann ich prüfen, was importiert wird, bevor es gespeichert wird?
Ja. Jeder Import öffnet eine Prüfansicht mit den gefundenen Buchungen, und nichts wird gespeichert, bevor du bestätigst. In dieser Ansicht kannst du:
- Buchungen abwählen, die du nicht willst;
- eine falsch erratene Kategorie korrigieren;
- wählen, in welches Konto die Buchungen kommen;
- **Zu meinen Daten hinzufügen** oder **Meine Daten ersetzen** wählen.

### Was passiert bei einem passwortgeschützten PDF?
Wallet Watch fragt nach dem Passwort. Wähle **Öffnen**, um die Datei zu lesen, oder **Datei überspringen**, um sie wegzulassen und mit den anderen weiterzumachen. Das Passwort wird nur zum Öffnen der Datei verwendet. Es wird nie gespeichert.

### Kann ich einen Import mittendrin abbrechen?
Ja. Schließe das Fenster „Auszüge werden gelesen“ oder nutze die Zurück-Geste deines Handys. Das Lesen stoppt sofort, und nichts aus diesem Import wird gespeichert.

### Was, wenn ich denselben Auszug zweimal importiere?
Wallet Watch erkennt Buchungen, die schon in deinen Daten sind, auch umbenannte. Sie sind in der Prüfansicht markiert und abgewählt, sodass nichts doppelt hinzukommt.

### Warum kann die App manche PDFs nicht lesen?
Gescannte Auszüge, also Bilder von Seiten, enthalten keinen Text, den Wallet Watch lesen kann. Lade den Auszug stattdessen als PDF-, CSV-, Excel-, OFX- oder QIF-Datei bei deiner Bank herunter.

### Was braucht eine CSV- oder Excel-Datei?
Jede Buchung braucht ein Datum, eine Beschreibung und einen Betrag:
- eine Spalte für Händler oder Empfänger kann die Beschreibung ersetzen;
- eine Spalte für Abbuchungen kann den Betrag ersetzen;
- hat die Datei eine Kategoriespalte, verwendet Wallet Watch sie; sonst errät es jede Kategorie aus der Beschreibung;
- in einer Excel-Datei wird jedes Tabellenblatt mit diesen Spalten gelesen, und Zeilen über den Spaltennamen werden übersprungen.

### Wie werden Einnahmen ermittelt?
Eingehendes Geld wird in **Gehalt** und **Nebenjob** eingeordnet oder in Einnahmenkategorien, die du selbst anlegst. Manches eingehende Geld zählt nicht als Einnahme:
- **Überweisungen und Kartenzahlungen** werden nicht zu den Einnahmen gezählt.
- **Erstattungen** sind ebenfalls keine Einnahmen. Jede verringert die Ausgaben in der Kategorie des Gekauften.
- **Sparzinsen** werden nicht mitgezählt. Jeder Import sagt dir, wie viele Zinszahlungen er ausgelassen hat, damit du sie selbst hinzufügen kannst, wenn sie mitzählen sollen.

### Kann ich Buchungen von Hand hinzufügen?
Ja. Unter **Eigene Daten verwenden** kannst du mit **Ausgabe oder Einnahme hinzufügen** eine Ausgabe, eine Einnahme oder eine Erstattung eintragen. Du wählst Datum, Beschreibung, Kategorie und Betrag, und das Konto, wenn du mehrere hast.

---

## Die Übersicht verwenden

### Wie wähle ich den angezeigten Zeitraum?
Nutze die Schaltflächen oben: **30 Tage**, **3 Monate**, **6 Monate**, **12 Monate**, **Dieses Jahr** oder **Alles**. Du kannst auch eigene Start- und Enddaten eingeben. Alle Bereiche der Übersicht passen sich an.

### Wie blende ich Kategorien aus oder ein?
Tippe auf die Kategorie-Chips oben in der Übersicht. Eine ausgeblendete Kategorie fehlt in allen Diagrammen und Summen, bis du sie wieder antippst.

### Was zeigt jeder Bereich?

**Größte Ausgaben**
Deine vier größten Ausgabenkategorien im gewählten Zeitraum, jeweils mit ihrem Anteil an den Ausgaben und ihrem Wochenbetrag. Deine Gesamtausgaben, deine Durchschnitte pro Monat und pro Woche und deine größte Kategorie stehen bei **Monatliche Ausgaben nach Kategorie**.

**Ziele**
Deine Ausgabenbudgets und Sparziele, jeweils mit ihrem Fortschritt. Siehe „Ziele und Budgets“ weiter unten.

**Monatliche Ausgaben nach Kategorie**
Ein gestapeltes Balkendiagramm für jeden Monat:
- Fahre über einen Monat oder tippe ihn an, um seine Aufteilung zu sehen.
- Tippe über dem Diagramm auf eine Kategorie, um sie aus- oder einzublenden.
- Die rote gestrichelte Linie sind deine Einnahmen. Ein Schalter neben „Einnahmen“ blendet die Linie ein oder aus.

**Einnahmen**
Eingehendes Geld im Vergleich zu allem, was du ausgegeben hast:
- vier Felder: Einnahmen, Ausgegeben, Übrig und der Anteil der Einnahmen, den du behalten hast;
- ein Kreisdiagramm mit dem Anteil jeder Einnahmenart (tippe ein Segment oder eine Zeile an oder fahre darüber, um sie hervorzuheben);
- **Diagramm anzeigen**: ein Einnahmendiagramm Monat für Monat;
- **Buchungen anzeigen**: deine Zahlungseingänge, bei denen du die Kategorie jeder Zahlung ändern oder eine neue Einnahmenkategorie anlegen kannst.

**Wohin es ging**
Der Anteil jeder Kategorie an deinen Ausgaben. Wechsle zwischen den Ansichten **Kreis**, **Balken** und **Kacheln**, und tippe auf eine Kategorie, um ihre Buchungen zu sehen.

**Wochenübersicht**
Die Ausgaben Woche für Woche, mit deiner Durchschnittswoche und deinen Einnahmen markiert. Sie zeigt auch die durchschnittlichen Ausgaben je Wochentag und wie viel pro Woche übrig bleibt. Wochen laufen von Montag bis Sonntag.

**Woche für Woche**
Deine letzten vollständigen Wochen (bis zu acht), jeweils nach Kategorie aufgeteilt und mit deiner Durchschnittswoche verglichen:
- Wochen über dem Durchschnitt erscheinen rot, mit dem Betrag, den du mehr ausgegeben hast;
- Wochen unter dem Durchschnitt erscheinen grün, mit dem Betrag, den du weniger ausgegeben hast.

**Buchungen**
Alle Buchungen im gewählten Zeitraum. Du kannst:
- die Beschreibungen durchsuchen;
- nach Kategorie filtern;
- die Kategorie jeder Buchung ändern;
- eine Buchung umbenennen (siehe unten).

### Kann ich eine Buchung umbenennen?
Ja. Benenne eine einzelne Buchung um, oder setze ein Häkchen bei **Ähnliche Buchungen ebenfalls umbenennen**, um alle Buchungen umzubenennen, deren Beschreibung den gewählten Text enthält. So kannst du zum Beispiel alle Aufladungen einer Fahrkarte in einem Schritt umbenennen.

---

## Kategorien

### Welche Kategorien gibt es schon?
**Ausgaben:** Essen, Verkehr, Freizeit, Abos, Einkäufe, Rechnungen, Gesundheit, Wohnen, Sparen, Geldanlagen, Kredite, Kreditkarten und Sonstiges.
**Einnahmen:** Gehalt und Nebenjob.

### Kann ich eigene Kategorien anlegen?
Ja. Du kannst bis zu 30 anlegen, jede mit eigenem Namen, Symbol und eigener Farbe. Beim Anlegen wählst du, ob sie für **Ausgaben** oder **Einnahmen** ist. Du kannst eine Kategorie an jeder dieser Stellen hinzufügen:
- **Einstellungen → Deine Kategorien → Kategorie hinzufügen**;
- über den Link **Eigene Kategorie hinzufügen** unter Wohin es ging;
- über den Link **Einnahmenkategorie hinzufügen** über deinen Zahlungseingängen;
- mit **Neue Einnahmenkategorie…** am Ende der Kategorieliste einer Einnahme. Damit wird diese Zahlung in die neue Kategorie verschoben.

Deine eigenen Kategorien erscheinen in jedem Diagramm, jeder Liste und jedem Export, genau wie die vorhandenen.

### Was passiert, wenn ich eine meiner Kategorien lösche?
- Ihre Ausgaben wandern zu **Sonstiges**.
- Ihre Zahlungseingänge wandern zu **Nebenjob**.

Bevor etwas gelöscht wird, erfährst du, wie viele Buchungen verschoben werden.

---

## Ziele und Budgets

### Welche Ziele kann ich festlegen?
Tippe auf **Ziel festlegen**, um eine der beiden Arten hinzuzufügen:
- **Ausgabenbudget:** ein Limit für eine Kategorie pro Woche, Monat oder Jahr, ein Budget pro Kategorie. Es wird mit der Woche, dem Monat oder dem Jahr verglichen, in dem das Ende des gewählten Zeitraums liegt.
- **Sparziel:** ein benannter Zielbetrag mit einem Startdatum und einem optionalen Enddatum. Du kannst bis zu drei haben. Geld, das zwischen diesen Daten in Sparen fließt, zählt dafür. Hast du mehr als ein Sparziel, wird das älteste zuerst gefüllt.

Eine dünne Linie im Fortschrittsbalken jedes Ziels zeigt, wo du bei gleichmäßigem Tempo stehen würdest. Du kannst ein Ziel jederzeit bearbeiten oder löschen.

---

## Konten

### Kann ich verschiedene Bankkonten getrennt halten?
Ja. Du kannst bis zu 12 Konten haben:
- füge eines mit der Schaltfläche **+** oben hinzu;
- wähle beim Import ein Konto, damit seine Auszüge dort bleiben;
- gib jedem Konto in den Einstellungen einen Namen.

### Kann ich alle meine Konten zusammen sehen?
Ja. **Konten zusammenführen** zeigt sie als eines, und **Konten trennen** teilt sie wieder auf. Du kannst auch jedes Konto ein- oder ausblenden. Sind deine Konten in verschiedenen Währungen, fragt das Zusammenführen nach einem Wechselkurs für jede und zeigt alles zu diesen Kursen in einer Währung. Was in jedem Konto gespeichert ist, bleibt unverändert, und mit **Kurse ändern** kannst du die Kurse anpassen. Um ein Konto in einer anderen Währung zu sehen, nutze die Schaltfläche mit zwei Münzen und Pfeilen neben seinem Namen (**In anderer Währung kopieren**): Wähle die Währung, gib den Kurs ein, und eine Kopie des Kontos mit allen umgerechneten Beträgen wird erstellt. Das Original bleibt unverändert.

### Was passiert, wenn ich ein Konto entferne?
Seine Buchungen werden mit ihm gelöscht. Vorher wirst du um eine Bestätigung gebeten.

---

## Nach deinem Geschmack (Einstellungen)

### Was kann ich in den Einstellungen ändern?
Öffne die Einstellungen mit dem Zahnrad im Menü (drei Punkte) oben in der Übersicht.

| Einstellung | Was du ändern kannst |
|---|---|
| **Sprache** | Jede Sprache der App, jeweils in ihrer eigenen Sprache und mit Flagge, oder **Automatisch**, um deinem Telefon zu folgen. Sprachen, die von rechts nach links geschrieben werden, wie Arabisch, werden auch so dargestellt. Datum und Beträge folgen der Sprache. |
| **Farbschema** | **Nacht** (ein dunkler Pflaumenhintergrund mit kräftigen Farben) oder **Tag** (ein sanfter heller Hintergrund, bei Tageslicht gut lesbar). |
| **Größe der Oberfläche** | Text, Diagramme und Schaltflächen in Klein, Standard, Groß oder Sehr groß. |
| **Aufbau der Übersicht** | Verschiebe Bereiche nach oben oder unten, blende ungenutzte aus oder tippe auf **Reihenfolge zurücksetzen**. Du kannst Bereiche auch direkt in der Übersicht mit der Schaltfläche **Bereiche anordnen** umsortieren. |
| **Kategoriezeichen** | Zeige Kategorien als Farben, Symbole oder beides in den Chips, Legenden, Infofenstern und der Buchungsliste. Diagramme nutzen immer Farbe. |
| **Deine Kategorien** | Füge eigene Kategorien hinzu, bearbeite oder lösche sie. |
| **Kategoriefarben** | Gib jeder Kategorie eine neue Farbe, aus den Farbfeldern, dem Farbkreis oder per Farbcode. Die Änderung gilt überall, in beiden Schemata. Werden zwei Kategorien schwer unterscheidbar, wirst du gewarnt. **Alle Farben zurücksetzen** stellt die Standardfarben wieder her. |
| **Konten** | Benenne Konten um oder entferne sie. |
| **App-Logo** | Vier Logos: Wachsames Portemonnaie, Geld-Zifferblatt, WW-Puls und Ausgabenlupe. Auf dem Handy ist das gewählte Logo auch dein Startbildschirm-Symbol. Jedes gibt es farbig und einfarbig. Das Symbol auf dem Startbildschirm ändert sich, sobald du die App verlässt. |
| **App-Sperre** | Wie du die App entsperrst (siehe „Sicherheit“ unten). |
| **Deine Daten** | **Alle meine Daten löschen** (siehe unten). |
| **App zurücksetzen** | Setzt alle Einstellungen auf den Standard zurück und entfernt die Kategorien, die du hinzugefügt hast (ihr Inhalt kommt in vorgegebene Kategorien). Deine Buchungen, Konten und Ziele bleiben erhalten. |

Jede Währung der Welt kann verwendet werden. Ein Import stellt sie ein, wenn die Datei zeigt, in welcher Währung sie ist (eine OFX-Datei, eine Währungsspalte, eine Währung im Spaltennamen oder im Zahlenformat oder Symbole wie € oder ₹ neben den Beträgen). Du kannst die **Währung** auch unter **Eigene Daten verwenden** in der Übersicht wählen. Enthält ein Import Auszüge in mehreren Währungen oder in einer anderen Währung als deine Daten, bietet die Prüfansicht an, sie umzurechnen: Wähle die Währung, die verwendet werden soll, und gib für jede andere den Kurs ein, zum Beispiel den deiner Bank. Kurse werden nicht online abgerufen. Werden deine Daten in eine neue Währung umgerechnet, werden auch Budgets und Ziele umgerechnet, und der zuletzt verwendete Kurs wird beim nächsten Mal vorgeschlagen. Wählst du **Nicht umrechnen**, kommen die Beträge in jeder anderen Währung in ein eigenes Konto in dieser Währung, sodass verschiedene Währungen nie zusammengezählt werden. Budgets und Ziele bleiben in deiner Hauptwährung.

### Warum haben die Kategorien genau diese Farben?
Die Standardfarben wurden per Computersuche so gewählt, dass jede Kategorie sich in beiden Schemata so deutlich wie möglich von allen anderen unterscheidet, auch für Menschen mit Rot-Grün-Sehschwäche. Kategorien haben außerdem Symbole und Namen, sodass du dich nie allein auf die Farbe verlassen musst.

---

## Exportieren

### Kann ich meine Daten aus Wallet Watch herausholen?
Ja. Tippe auf **Teilen oder exportieren** und wähle:
- **Was enthalten sein soll:** Buchungen, Diagramme und Ziele;
- **Das Format:** einen PDF-Bericht, ein Bild (PNG), eine CSV-Datei, eine Excel-Arbeitsmappe oder eine OpenDocument-Tabelle.

Auf dem Handy fragt Android, wo die Datei gespeichert werden soll. Um sie stattdessen direkt an eine andere App zu senden, etwa an E-Mail oder einen Messenger, tippe auf **Mit einer App teilen**.

### Sind exportierte Dateien geschützt?
**Nein.** Eine exportierte Datei ist eine gewöhnliche Datei, egal wo du sie speicherst. Sie ist nicht verschlüsselt und nicht durch die App-Sperre geschützt. Behandle sie wie einen Kontoauszug auf Papier: Bewahre sie sicher auf und lösche sie, wenn du sie nicht mehr brauchst. Das gilt auch für eine geteilte Datei: Die App, mit der du sie teilst, erhält eine gewöhnliche Kopie.

---

## Datenspeicherung und Datenschutz

### Wo werden meine Daten gespeichert?
Nur auf deinem Handy, im privaten Speicher von Wallet Watch, den andere Apps nicht lesen können. Wallet Watch hat keine Server, und es wird nie etwas hochgeladen.

### Kann Wallet Watch meine Daten irgendwohin senden?
Nein. Die App hat keine Internetberechtigung von Android, also blockiert Android selbst jede Verbindung, die die App versuchen könnte. Als zweite Absicherung hat die Seite in der App eine Sicherheitsrichtlinie, die Netzwerkanfragen ebenfalls blockiert. Die App nutzt die Schrift deines Handys, und der PDF-Leser und die Sprachflaggen sind in die App eingebaut, sodass während der Nutzung nichts heruntergeladen wird.

### Sind meine Daten in Handy-Backups enthalten?
Nein. Cloud-Backup und Übertragung von Handy zu Handy sind für Wallet Watch ausgeschaltet, sodass deine Daten das Handy nicht in einem Backup verlassen können.

**Bedenke:** Weil es kein Backup gibt, werden deine Daten nirgendwo anders hin kopiert. Wenn du dein Handy verlierst oder zurücksetzt, sind sie weg. Exportiere eine Kopie, wenn du eine haben möchtest, und bewahre sie sicher auf (siehe „Sind exportierte Dateien geschützt?“).

### Welche Daten speichert Wallet Watch?
- **Importierte Daten:** deine Buchungen, Konten, Kategorien, Budgets und Ziele.
- **Anzeigeeinstellungen:** Sprache, Schema, Größe, Aufbau, Kategoriezeichen und Farben.

Beides wird verschlüsselt gespeichert (siehe nächster Abschnitt).

Die Dateien deiner Auszüge selbst werden nicht aufbewahrt. Wallet Watch liest die Buchungen aus ihnen aus, und die Originaldateien bleiben dort, wo du sie ausgewählt hast.

### Sammelt Wallet Watch Nutzungsdaten oder zeigt Werbung?
Nein. Es gibt kein Tracking, keine Nutzungsstatistiken, keine Werbung und keine Absturzberichte.

---

## Verschlüsselung

### Sind meine Daten verschlüsselt?
Ja. Alles, was Wallet Watch speichert, wird verschlüsselt, bevor es in den Speicher geschrieben wird: deine Buchungen, Konten, Kategorien, Budgets, Ziele und Einstellungen.

### Wie werden sie verschlüsselt?
- **Das Verfahren:** AES-256-GCM, ein weit verbreiteter Standard. AES-256 hält die Daten geheim. GCM erkennt zusätzlich, ob die gespeicherte Datei manipuliert wurde, sodass veränderte Daten abgelehnt statt geladen werden.
- **Der Schlüssel:** ein zufälliger 256-Bit-Datenschlüssel, der beim Einrichten der App-Sperre auf deinem Handy erzeugt wird.
  - Er wird nie so gespeichert, wie er ist. Er bleibt mit deinem Code oder Muster und mit der Displaysperre deines Handys verschlossen und liegt nur im Arbeitsspeicher, solange die App entsperrt ist.
  - Diese Sperren nutzen Schlüssel im Android-Schlüsselspeicher (Android Keystore), der auf den meisten Handys durch sichere Hardware abgesichert ist, getrennt vom Rest des Systems.
  - Die Code-Sperre funktioniert nur, solange dein Handy entsperrt ist. Bei gesperrtem Handy lassen sich die Daten nicht entschlüsseln, nicht einmal von Wallet Watch.
- **Neuer Zufall bei jedem Speichern:** Jedes Speichern wird mit einem neuen Zufallswert verschlüsselt, sodass dieselben Daten zweimal gespeichert nie dieselbe verschlüsselte Datei ergeben.

### Könnte jemand meine Daten lesen, wenn er die Dateien von meinem Handy kopiert?
Nein. Er bekäme nur verschlüsselte Daten. Ohne deinen Code, dein Muster oder deine Displaysperre und ohne Schlüssel, die sich nicht aus dem Schlüsselspeicher deines Handys holen lassen, lassen sie sich nicht entschlüsseln.

### Wird mein App-Code oder -Muster gespeichert?
Nie. Stattdessen ist er das, was den Datenschlüssel verschließt:
- der Code oder das Muster läuft zuerst mit einem zufälligen Salt durch PBKDF2-SHA256, so eingestellt, dass jeder Versuch auf deinem Handy etwa 0,7 Sekunden dauert, was das Erraten langsam macht;
- das Ergebnis wird dann mit HMAC-SHA256 versiegelt, mit einem zweiten Schlüssel, der im Android-Schlüsselspeicher liegt und nicht exportiert werden kann.

Mit diesem Ergebnis wird der Datenschlüssel verschlossen. Erraten geht daher nur auf deinem Handy, ein langsamer Versuch nach dem anderen, und ohne den richtigen Code oder das richtige Muster lässt sich der Datenschlüssel nicht wiederherstellen, selbst von jemandem mit voller Kontrolle über das Handy.

### Wie bleibt das Entsperren per Fingerabdruck oder Gesicht sicher?
Die sichere Hardware deines Handys prüft deinen Fingerabdruck, dein Gesicht oder deine Displaysperre selbst und gibt erst dann den Schlüssel frei, der deine Daten öffnet. Eine vorgetäuschte „Erfolg“-Meldung auf einem manipulierten Handy reicht also nicht. Das Handy begrenzt außerdem wiederholte Fehlversuche. Wenn du per Fingerabdruck entsperrst und die Displaysperre deines Handys entfernst, löscht Android diesen Schlüssel, und die Daten lassen sich nicht mehr öffnen.

### Was passiert mit der Verschlüsselung, wenn ich meine Daten lösche?
Das Löschen deiner Daten hat zwei Schritte:
1. Jede Kopie der verschlüsselten Dateien wird mit zufälligen Bytes überschrieben und dann gelöscht.
2. Der Datenschlüssel wird durch einen neuen ersetzt.

Der Handyspeicher kann nach dem Überschreiben einer Datei manchmal alte Bruchstücke behalten. Ist der Schlüssel aber weg, lässt sich kein übrig gebliebenes Bruchstück je wieder entschlüsseln. Wenn du deine Einstellungen behalten wolltest, werden sie mit einem ganz neuen Schlüssel erneut gespeichert.

---

## Sicherheit

### Wie sperre ich die App?
Wallet Watch öffnet sich immer gesperrt. Beim ersten Mal wählst du, wie du entsperrst:
- **Fingerabdruck oder Gesicht**, mit der Bildschirmsperre des Handys als Ausweichmöglichkeit;
- **Ein Code** nur für Wallet Watch, 6 bis 8 Ziffern (einfache Codes wie 123456 werden abgelehnt);
- **Ein Muster** nur für Wallet Watch, das mindestens 6 Punkte verbindet.

Du kannst das später unter **Einstellungen → App-Sperre** ändern. Vorher musst du bestätigen, dass du es bist.

### Wann sperrt sie sich wieder?
Sobald du die App verlässt: beim Wechsel zu einer anderen App, beim Gang zum Startbildschirm oder beim Ausschalten des Bildschirms. Kurz entsperrt bleibt sie, während du Dateien zum Import oder einen Speicherort für einen Export auswählst. Das gilt auch, solange die Teilen-Liste offen ist. Wenn du in der Übersicht Zurück nutzt, wirst du gefragt, ob du die App **Beenden** oder **Sperren** möchtest; beim Sperren bleibt sie hinter der Sperre geöffnet.

### Was, wenn jemand immer wieder meinen Code oder mein Muster rät?
Nach 5 falschen Versuchen folgt auf jeden weiteren Fehlversuch eine Wartezeit. Die erste dauert 30 Sekunden, jede weitere doppelt so lange, bis zu etwa 32 Minuten. Das Verstellen der Handyuhr verkürzt die Wartezeit nicht. Jeder Versuch kostet außerdem bewusst zusätzliche Rechenarbeit, sodass Erraten selbst für jemanden langsam bleibt, der die Wartezeiten umgeht.

### Ich habe meinen Code oder mein Muster vergessen. Was nun?
Tippe auf dem Sperrbildschirm auf **Code vergessen?** oder **Muster vergessen?**:
- **Wenn dein Handy eine Bildschirmsperre hat:** Bestätige mit ihr und wähle dann eine neue Art zu entsperren. Deine Daten bleiben erhalten.
- **Wenn dein Handy keine Bildschirmsperre hat:** Der einzige Weg zurück ist, deine Ausgabendaten zu löschen und neu zu beginnen. Das lässt sich nicht rückgängig machen.

### Kann jemand einen Screenshot meiner Finanzen machen?
Nein. Screenshots und Bildschirmaufnahmen sind in Wallet Watch blockiert, und in der Übersicht der zuletzt genutzten Apps erscheint die App leer. Wallet Watch blendet außerdem schwebende Fenster anderer Apps aus, solange es geöffnet ist, damit sie nicht darübergelegt werden können, um dich zu einem Tippen zu verleiten.

### Können andere Apps oder Websites in Wallet Watch eindringen?
Nein. In der App kann nur die eingebaute Seite von Wallet Watch laufen. Links zu anderen Seiten und der Zugriff auf andere Dateien sind blockiert. Dateien, die du zum Import auswählst, liest nur der eigene Code der App und sonst nichts.

### Wie lösche ich alles?
Gehe zu **Einstellungen → Deine Daten → Alle meine Daten löschen**. Damit werden deine Buchungen, Konten, Kategorien und Ziele dauerhaft und sicher gelöscht, wie unter „Was passiert mit der Verschlüsselung, wenn ich meine Daten lösche?“ beschrieben. Setze ein Häkchen bei **Auch meine Einstellungen zurücksetzen**, um auch Farbschema, Größe, Aufbau, Kategoriezeichen und Kategoriefarben zu löschen. Das lässt sich nicht rückgängig machen.

Auch das Deinstallieren von Wallet Watch löscht alle Daten und Schlüssel der App.

---

## Die Web-Version

### Gibt es eine Version, die im Webbrowser läuft?
Wallet Watch hat als Webseite angefangen, und diese Version funktioniert weiterhin im Browser. Die Schutzfunktionen der Handy-App gelten dort aber nicht:
- es gibt keine App-Sperre;
- es gibt keine Verschlüsselung über den Schlüsselspeicher;
- Screenshots werden nicht blockiert.

Im Browser bleiben deine Daten im Speicher dieses Browsers auf deinem Computer und werden nirgendwohin gesendet, sind aber nicht verschlüsselt. Für echte Finanzdaten nutze die Android-App.

---

## Hilfe

### Wo sehe ich, was sich in jeder Version geändert hat?
Die Versionsnummer steht unten in den Einstellungen. Das Änderungsprotokoll auf der GitHub-Seite des Projekts listet alle Änderungen jeder Version auf.

### Ist der Quellcode von Wallet Watch öffentlich?
Ja. Der gesamte Quellcode steht auf GitHub unter der PolyForm Noncommercial License 1.0.0. Du darfst ihn für den persönlichen Gebrauch, für Forschung und für andere nicht-kommerzielle Zwecke nutzen, ändern und weitergeben, aber nicht verkaufen oder auf andere Weise damit Geld verdienen. Die App nutzt zwei Bibliotheken von Drittanbietern, beide in die App eingebaut und mit ihren eigenen Lizenzen: pdf.js von Mozilla (Apache License 2.0) zum Lesen von PDFs und flag-icons (MIT-Lizenz) für die Sprachflaggen.
