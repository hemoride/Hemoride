# Fahrplan – FHEM-Dashboard „Zuhause“

Wir setzen das Dashboard Schritt für Schritt um. Jeder Schritt ist für sich nutzbar.
Erst wenn ein Schritt auf dem iPad passt, geht es mit dem nächsten weiter.
Die konkrete Aufgabenliste (wer macht was als Nächstes) steht in [TODO.md](TODO.md).

**Zielgerät:** iPad Air 1, Safari (iOS 12.5), 1024×768 quer / 768×1024 hochkant
**Server:** FHEM auf Raspberry Pi 3, das Dashboard wird von FHEMWEB ausgeliefert

| # | Schritt | Status |
|---|---|---|
| 1 | Grundgerüst: Kacheln, Räume, Detailansicht, Verbindung zu FHEM, iPad-Air-1-tauglich | ✅ erledigt |
| 2 | Geräte-Bestand: welche Geräte, Räume, Hersteller – Erkennung an deine FHEM-Geräte anpassen | ⏳ als Nächstes |
| 3 | Startseite / Kopfbereich: welche Infos oben (Uhr, Wetter, Außentemperatur, Anwesenheit, Termine, Müll …) | 🔶 teilweise: Uhr, Wetter, Kalender fertig |
| 4 | Licht & Schalter: Dimmen, Farbe/Farbtemperatur (z.B. HUE), Gruppen („Alle Lichter aus“) | offen |
| 5 | Heizung & Klima: Thermostate, Modi (Auto/Manuell/Boost), Fenster-offen-Hinweis | offen |
| 6 | Rollos & Beschattung: Positionen, Gruppen, Beschattungsautomatik anzeigen | offen |
| 7 | Sicherheit: Fenster/Türen, Schloss, Bewegung, Rauchmelder, Alarmanlage, ggf. Kamerabild | offen |
| 8 | Szenen & Automationen: LightScene, structure, DOIF/at anzeigen und auslösen | offen |
| 9 | Energie & Verlauf: Stromverbrauch, PV, kleine Verlaufsdiagramme (DbLog/FileLog) | optional |
| 10 | Wandbetrieb: App-Icon, Nachtmodus/Bildschirmschoner, Optik-Feinschliff, Geschwindigkeit | offen |

## Notizen aus den Gesprächen

- Installation auf dem Pi (was wohin, Updates einspielen, Fehlersuche): siehe [INSTALLATION.md](INSTALLATION.md)

- Schritt 1: Layout für iPad Air 1 angepasst (4 Spalten quer, 3 hochkant, Detailansicht quer zweispaltig).
  Code ohne Pointer-Events und ohne neuere JS/CSS-Features, damit er unter Safari 12 läuft.
- Wetter (08.12.2026): Wetter-Element im Kopfbereich (Symbol im iOS-Stil + Temperatur, H/T),
  Antippen öffnet Stunden- und 6-Tage-Vorhersage. Quelle Open-Meteo, Standort aus `attr global latitude/longitude`
  oder Ortssuche im Zahnrad. Offen: Ideen wie Regenwarnung oder Außensensor aus FHEM statt Online-Temperatur.
- Kalender (08.12.2026): aufklappbare Karte „Termine – nächste 7 Tage“ + Abfall-Chip. Quelle: FHEM-Modul `Calendar`
  (iCal-Link). Google und Outlook geprüft: dort keine Müll-Termine → Müll-Termine liegen vermutlich in iCloud.
  Offen: welchen Kalender/Link der Nutzer einbindet (iCloud öffentlich, eigener Müll-Kalender oder Entsorger-ICS).
