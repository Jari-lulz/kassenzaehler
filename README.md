# Kassenzähler

Eine kleine Web-App zum Zählen von Kassenbeuteln (Abschöpfung laut Z-Bericht + Bargeld). Die App ist eine einzige HTML-Datei, läuft komplett offline im Browser und braucht keinen Server. Nur für das optionale Auslesen von Fotos liegt eine Texterkennung im Ordner `vendor/`.

**App öffnen:** https://jari-lulz.github.io/kassenzaehler/

## Was die App macht

- Kopf mit Datum, „Gezählt von“ und Kuvert/Bemerkung; Filiale und Adresse sind fest eingestellt (oben im Skript von `index.html`: `FILIALE`, `ADRESSE`)
- Beliebig viele Beutel; je Beutel eine Tageseinnahme mit Kassendatum, Z-Bericht-Nr. (oder Beleg-Nr. des Entnahmebelegs) und genau einem Abschöpfungsbetrag (das Soll)
- Optional: Foto der Quittung (Z-Bericht oder Entnahmebeleg) – die App liest Datum, Nummer und Betrag selbst aus
- Differenzen ausgleichen: Fehlt in einem Beutel Geld, zählt man einfach weiter und trägt am Ende ein, was z. B. aus einer anderen Kasse ausgeglichen wurde
- Automatische Verrechnung: Fehlt in einem Beutel ein Betrag und ist derselbe Betrag in einem anderen Beutel (z. B. am nächsten Tag) zu viel, erkennt die App das und vermerkt beide als „verrechnet“
- Belege statt Bargeld: Liegen im Beutel Zettel statt Geld (z. B. Bar-Vorauskasse), unter „Belege im Beutel“ mit Betrag und Bezeichnung eintragen. Sie zählen zum Gezählten, erscheinen aber nicht in der Stückelung; im PDF wird jeder Beleg einzeln aufgeführt
- Tage ohne Einnahme: Haken „Keine Einnahme“ setzen, nur das Kassendatum eintragen – nichts zu zählen (Foto eines Z-Berichts mit 0,00 € setzt den Haken automatisch)
- Zwischenspeichern: Alles wird laufend im Browser gespeichert; der Knopf „Zwischenspeichern“ bestätigt das sichtbar. Beim nächsten Öffnen geht es genau dort weiter. Nach dem PDF fragt die App, ob die Eingaben gelöscht werden sollen
- Abschöpfungsbetrag darf als Minusbetrag (Z-Bericht) oder Plusbetrag (Entnahmebeleg) eingetragen werden
- Zählen per Stückzahl: Scheine 100, 50, 20, 10, 5 €; Münzen 2 €, 1 €, 50, 20, 10, 5, 2, 1 ct
- Pro Beutel und gesamt: Soll (Abschöpfung), Gezählt, Differenz; Warnung, wenn ein Z-Bericht doppelt eingetragen ist
- Abschluss: Summe Geldtasche (Scheine) und Münzsack (Münzen) je Sorte
- „Beleg als PDF speichern“: PDF mit Ergebnis, Stückelung, allen Beuteln und zwei Unterschriftszeilen

## So wird sie benutzt

1. Oben Datum, deinen Namen und ggf. Kuvert/Bemerkung eintragen.
2. Pro Beutel entweder auf **„Foto aufnehmen“** (Handy) oder **„Foto hochladen“** tippen – oder Kassendatum, Z-Bericht-Nr. bzw. Beleg-Nr. und Betrag Abschöpfung von Hand eintragen. Den Betrag darf man mit Minus abtippen (z. B. `-34,89`); in die Tüte gehört er ohne Minus. Ausgelesene Werte immer kurz mit der Quittung vergleichen.
3. Scheine und Münzen zählen (Zahl eintippen oder mit − / + ändern).
4. „Fertig, nächster Beutel“ öffnet den nächsten Beutel. Grün „stimmt“ heißt: keine Differenz.
5. Fehlbeträge ausgleichen: Unter **Abschluss → „Differenzen ausgleichen“** stehen alle Beutel mit Differenz. Dort den ausgeglichenen Betrag eintragen (Knopf „= Differenz“ übernimmt ihn) und eine Bemerkung wie „aus Kasse 2 genommen“. Der Beutel steht dann auf „ausgeglichen“; im PDF erscheinen Differenz und Ausgleich.
6. Am Ende „Abrechnung abschließen und als PDF speichern“. Die Datei heißt z. B. `Pruefung Poststelle fuer Einzahlung 27.10.2026 bis 13.11.2026.pdf` (erstes bis letztes Kassendatum). Fehlen bei einem Beutel Angaben, fragt die App vorher nach. Am PC landet das PDF im Ordner Downloads, am Handy wird es über „Teilen“ angeboten (z. B. per Mail an dich).
7. „Neu beginnen“ löscht alle Eingaben für die nächste Zählung.

**Datenschutz:** Die Eingaben werden nur im Browser des jeweiligen Geräts gespeichert. Auch Fotos werden direkt auf dem Gerät ausgelesen und weder gespeichert noch hochgeladen. Sie werden nirgendwohin geschickt, auch nicht zu GitHub, und PC und Handy gleichen sich nicht ab. Wer die Browserdaten löscht, löscht auch die Eingaben – deshalb vorher den Beleg speichern.

## Installation – drei Wege

### a) Als Web-App über den Link (PC und Handy)

1. https://jari-lulz.github.io/kassenzaehler/ in **Edge** oder **Chrome** öffnen.
2. **PC:** In der Adressleiste auf das Symbol „App installieren“ klicken (oder Menü ⋯ → „Apps“ → „Diese Website als App installieren“).
   **Android:** Menü ⋮ → „App installieren“ bzw. „Zum Startbildschirm hinzufügen“.
   **iPhone (Safari):** Teilen-Symbol → „Zum Home-Bildschirm“.
3. Die App erscheint wie ein normales Programm und startet auch ohne Internet. Admin-Rechte braucht man dafür nicht.

### b) Mit dem Windows-Paket

1. Den Ordner [`windows-paket`](windows-paket) herunterladen (z. B. über „Code“ → „Download ZIP“) und entpacken.
2. Doppelklick auf `Installieren.cmd`.
3. Die App wird nach `%LOCALAPPDATA%\Kassenzaehler` kopiert, und auf dem Desktop erscheint die Verknüpfung „Kassenzähler“. Sie öffnet die App in Edge im App-Modus (ist Edge nicht vorhanden, im Standardbrowser). Keine Admin-Rechte, keine Registry-Änderungen. Details stehen in `LIESMICH.txt`.

### c) Einfach die HTML-Datei öffnen

`index.html` (oder `windows-paket/Kassenzaehler.html`) herunterladen und per Doppelklick im Browser öffnen. Das genügt.

> Das Auslesen von Fotos gibt es nur in der Web-App (Weg a). Beim Öffnen als lokale Datei (Wege b und c) ist der Foto-Knopf ausgeblendet; die Angaben werden dann eingetippt.

## Dateien

| Datei | Zweck |
|---|---|
| `index.html` | die App |
| `manifest.webmanifest`, `icons/` | macht die App installierbar |
| `sw.js` | Service Worker, damit die App offline startet |
| `vendor/tesseract/` | Texterkennung für Fotos ([Tesseract.js](https://github.com/naptha/tesseract.js) 5.1.1, Apache-2.0, mit deutschen Sprachdaten); wird nur beim ersten Foto geladen |
| `windows-paket/` | App ohne Service Worker, Installationsskript und Anleitung für Windows |

Wenn `index.html` geändert wird, in `sw.js` die Versionsnummer (`kassenzaehler-v8`) erhöhen, damit installierte Apps die neue Fassung sicher laden.
