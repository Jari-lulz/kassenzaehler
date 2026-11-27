# Kassenzähler

Eine kleine Web-App zum Zählen von Kassenbeuteln (Quittungen + Bargeld). Sie besteht aus einer einzigen HTML-Datei, läuft komplett offline im Browser und braucht weder Server noch Bibliotheken.

**App öffnen:** https://jari-lulz.github.io/kassenzaehler/

## Was die App macht

- Kopf mit Datum, „Gezählt von“ und Kuvert/Bemerkung
- Beliebig viele Beutel, je Beutel ein oder mehrere Quittungsbeträge
- Zählen per Stückzahl: Scheine 100, 50, 20, 10, 5 €; Münzen 2 €, 1 €, 50, 20, 10, 5, 2, 1 ct
- Pro Beutel und gesamt: Soll laut Quittungen, Gezählt, Differenz
- Abschluss: Summe Geldtasche (Scheine) und Münzsack (Münzen) je Sorte
- „Beleg als PDF speichern“: PDF mit Ergebnis, Stückelung, allen Beuteln und zwei Unterschriftszeilen

## So wird sie benutzt

1. Oben Datum, deinen Namen und ggf. Kuvert/Bemerkung eintragen.
2. Pro Beutel die Quittungsbeträge eintragen und dann Scheine und Münzen zählen (Zahl eintippen oder mit − / + ändern).
3. „Fertig, nächster Beutel“ öffnet den nächsten Beutel. Grün „stimmt“ heißt: keine Differenz.
4. Am Ende „Beleg als PDF speichern“. Am PC landet das PDF im Ordner Downloads, am Handy wird es über „Teilen“ angeboten (z. B. per Mail an dich).
5. „Neu beginnen“ löscht alle Eingaben für die nächste Zählung.

**Datenschutz:** Die Eingaben werden nur im Browser des jeweiligen Geräts gespeichert. Sie werden nirgendwohin geschickt, auch nicht zu GitHub, und PC und Handy gleichen sich nicht ab. Wer die Browserdaten löscht, löscht auch die Eingaben – deshalb vorher den Beleg speichern.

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

## Dateien

| Datei | Zweck |
|---|---|
| `index.html` | die App |
| `manifest.webmanifest`, `icons/` | macht die App installierbar |
| `sw.js` | Service Worker, damit die App offline startet |
| `windows-paket/` | App ohne Service Worker, Installationsskript und Anleitung für Windows |

Wenn `index.html` geändert wird, in `sw.js` die Versionsnummer (`kassenzaehler-v1`) erhöhen, damit installierte Apps die neue Fassung sicher laden.
