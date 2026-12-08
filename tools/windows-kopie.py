"""Erzeugt windows-paket/Kassenzaehler.html aus index.html.

Entfernt die Manifest-/Icon-Links und die Service-Worker-Registrierung,
weil das Windows-Paket als lokale Datei (file://) läuft.
Aufruf aus dem Repository-Wurzelordner:  python3 tools/windows-kopie.py
"""
from pathlib import Path

root = Path(__file__).resolve().parent.parent
s = (root / "index.html").read_text(encoding="utf-8")

for line in (
    '<link rel="manifest" href="manifest.webmanifest">\n',
    '<link rel="icon" href="icons/icon.svg" type="image/svg+xml">\n',
    '<link rel="icon" href="icons/icon-192.png" type="image/png" sizes="192x192">\n',
    '<link rel="apple-touch-icon" href="icons/icon-192.png">\n',
):
    if line not in s:
        raise SystemExit(f"Zeile nicht gefunden: {line.strip()}")
    s = s.replace(line, "")

start = s.index("<script>\n/* Service Worker nur")
end = s.index("</script>\n", start) + len("</script>\n")
s = s[:start] + s[end:]

(root / "windows-paket" / "Kassenzaehler.html").write_text(s, encoding="utf-8")
print("windows-paket/Kassenzaehler.html aktualisiert")
