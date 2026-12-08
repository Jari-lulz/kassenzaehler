# Kassenzähler – Hinweise für Claude

Zähl-App für eine Postfiliale: Kassenbeutel (Tageseinnahmen) gegen den Abschöpfungsbetrag laut Quittung zählen und am Ende ein PDF „Prüfung Poststelle für Einzahlung“ erzeugen. Läuft komplett im Browser, offline, ohne Server.

- App (GitHub Pages, Branch `main`, Root): https://jari-lulz.github.io/kassenzaehler/
- Repository ist **öffentlich**.

## Zusammenarbeit

- Mit der Nutzerin bzw. dem Nutzer **auf Deutsch** sprechen, einfach und ohne Fachjargon – keine Entwicklerperson. Am Ende jeder Änderung kurz sagen, was sich in der App ändert und dass die Seite einmal neu geladen werden muss (Strg+F5).
- Genutzt wird überwiegend **am PC** (Edge/Firefox), teils am Handy (Fotos der Quittungen).
- Fachliche Fragen (Belegarten, Begriffe) lieber nachfragen als raten; Fotos echter Quittungen kommen oft im Chat.
- **Keine Fotos, Geldbeträge oder persönlichen Daten ins Repository.** Testfotos nur außerhalb des Repos ablegen.
- Commits mit der GitHub-noreply-Adresse (`Jari-lulz@users.noreply.github.com`), nicht mit einer echten E-Mail.

## Aufbau

| Pfad | Inhalt |
|---|---|
| `index.html` | die ganze App: HTML, CSS, JS in einer Datei, keine Bibliotheken |
| `sw.js` | Service Worker (Offline-Start); `CACHE`-Version bei **jeder** Änderung erhöhen (aktuell `kassenzaehler-v8`) |
| `manifest.webmanifest`, `icons/` | Installierbarkeit (PWA); Vorgaben: Name/Kurzname „Kassenzähler“, `theme_color #0b0b10`, `background_color #ffffff`, `lang de` |
| `vendor/tesseract/` | Tesseract.js 5.1.1 + deutsche Sprachdaten für das Auslesen von Fotos; wird erst beim ersten Foto geladen |
| `windows-paket/` | `Kassenzaehler.html` (Kopie ohne PWA-Teil), `Installieren.cmd`, `LIESMICH.txt` (beide CRLF, `.cmd` nur ASCII) |
| `tools/windows-kopie.py` | erzeugt `windows-paket/Kassenzaehler.html` aus `index.html` |
| `README.md` | Anleitung für Anwender (Deutsch) – bei neuen Funktionen mitpflegen |

## Nach jeder Änderung an `index.html`

1. `python3 tools/windows-kopie.py`
2. Version in `sw.js` erhöhen (und in `README.md`, wo sie erwähnt ist).
3. README-Funktionsliste ergänzen, falls nötig.
4. Im Browser testen (Playwright ist in Cloud-Sitzungen vorinstalliert): über `python3 -m http.server` (für Service Worker und Fotos) **und** als `file://` (Windows-Paket: Foto-Knöpfe sind dort ausgeblendet).

## Fachliche Logik (in `index.html`)

- **Ein Beutel = eine Tageseinnahme**: Kassendatum, Z-Bericht-Nr. *oder* Beleg-Nr. (Entnahmebeleg „VGA 1902“ hat keinen Z-Bericht), genau **ein** Abschöpfungsbetrag als Soll. Betrag darf mit Minus (Z-Bericht) oder Plus (Entnahmebeleg) eingegeben werden – zählt immer als Betrag ohne Vorzeichen.
- Filiale und Adresse sind fest: Konstanten `FILIALE`, `ADRESSE` oben im Skript.
- **Gezählt** = Scheine/Münzen + **Belege statt Bargeld** (z. B. Bar-Vorauskasse-Zettel, `b.vouchers`). Belege stehen nicht in der Stückelung; Abschluss und PDF weisen das aus.
- **Keine Einnahme** (`b.none`): Tag ohne Umsatz, nur Datum nötig, zählt nicht mit.
- **Differenzen**: weiterzählen erlaubt. Ausgleich später unter „Differenzen ausgleichen“ (`b.aus`, `b.ausNote`). Fehlbetrag und gleich hoher Überschuss in zwei Beuteln werden automatisch „verrechnet“ (`matchMap`).
- Status je Beutel aus `bagCalc`: `open`, `ok`, `diff`, `err`, `ausg`, `verr`, `none`.
- **Foto-Erkennung** (`parseReceipt`): Datum, Z-Bericht-Nr. bzw. Beleg-Nr. (Zeile `81053973 4682 11.11.2026`), Betrag aus „Abschöpfung“ / „Barzahlung“ / „Betrag:“. Betrag 0,00 setzt „keine Einnahme“. Nur bei http(s) (`CAN_OCR`). Handschrift wird nicht erkannt.
- **Speichern**: alles in `localStorage` unter `kassenbeutel-v1` (nur im Browser, nie im Netz). Alte Speicherstände werden beim Laden migriert – neue Felder dort mit Standardwert ergänzen. „Zwischenspeichern“-Knopf bestätigt nur sichtbar; nach dem PDF fragt die App, ob die Daten gelöscht werden.
- **PDF** wird ohne Bibliothek erzeugt (`makePdf`, Helvetica/WinAnsi – Sonderzeichen über `pdfEnc` abbilden). Titel „Prüfung Poststelle für Einzahlung“, Zeitraum erstes bis letztes Kassendatum. **Dateiname ohne Umlaute** (`Pruefung Poststelle fuer Einzahlung … bis ….pdf`), weil Chrome Umlaute im Download-Namen verwirft. Am Handy über „Teilen“, am PC nach Downloads.

## Design

Gedämpftes Salbei-Grau statt Weiß (augenschonend), Petrol als Akzent, Dunkelmodus über `light-dark()`. Am PC breit (bis 1240 px, im Beutel drei Spalten: Quittung | Scheine | Münzen), am Handy einspaltig mit großen Touch-Tasten (`pointer:coarse`).
