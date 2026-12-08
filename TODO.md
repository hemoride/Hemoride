# TODO – FHEM-Dashboard „Zuhause“

Stand: 08.12.2026 · `[ ]` offen · `[x]` erledigt · 👤 = du · 🤖 = Claude
Details zu den großen Schritten: [FAHRPLAN.md](FAHRPLAN.md) · Installation: [INSTALLATION.md](INSTALLATION.md)

---

## 🔜 Als Nächstes

- [ ] 👤 `index.html` auf den Pi kopieren und auf dem iPad öffnen: `http://192.168.178.71:8083/fhem/homedash/index.html`
      → grüner Punkt oben rechts = verbunden (Anleitung: INSTALLATION.md)
- [ ] 👤 Wetter-Standort setzen: in FHEM `attr global latitude …` / `attr global longitude …` + `save`
      oder im Dashboard: Zahnrad → Wetter-Ort
- [ ] 👤 Herausfinden, in welchem Kalender die Müll-Termine liegen
      (Müll-Termin auf dem iPhone antippen → „Kalender: …“)
- [ ] 👤 iCal-Link besorgen und in FHEM anlegen: `define Muell Calendar ical url https://… 3600` + `save`
      (README, Abschnitt 2c)
- [ ] 👤 Screenshot der Ausgabe von `list genericDeviceType=.+` aus der FHEM-Befehlszeile schicken
- [ ] 👤 Entscheiden: iPad an der Wand **quer** oder **hochkant**?
- [ ] 👤 GitHub einrichten: auf github.com ein leeres, privates Repository `fhem-homedash` anlegen,
      unter https://claude.ai/connect-github das GitHub-Konto verbinden und die Claude-App für dieses Repository freigeben,
      dann Claude den Namen nennen (`Benutzername/fhem-homedash`)
- [ ] 🤖 Projekt ins GitHub-Repository hochladen; danach Update auf dem Pi per `git pull` beschreiben

## 🤖 Danach (von Claude, sobald die Infos da sind)

- [ ] 🤖 Geräteerkennung an deine echten FHEM-Geräte anpassen (Schritt 2)
- [ ] 🤖 Kalender mit echten Daten prüfen (anhand der Ausgabe von `get Muell events`)
- [ ] 🤖 Raum-Reihenfolge im Dashboard festlegen (`roomOrder`)

## ❓ Offene Fragen

- [ ] Welche Geräte sollen nur angezeigt und nicht geschaltet werden?
      (z.B. Türschloss Nuki nur mit Sicherheitsabfrage?)
- [ ] Außentemperatur im Wetter: aus dem Internet lassen oder von einem eigenen Außenfühler aus FHEM nehmen?

---

## 🗺️ Fahrplan – offene Schritte

- [ ] **3 – Kopfbereich (Rest):** weitere Infos oben? z.B. Anwesenheit (wer ist zu Hause)
- [ ] **4 – Licht & Schalter:** Dimmen, Farbe/Farbtemperatur (HUE), Gruppen „Alle Lichter aus“
- [ ] **5 – Heizung & Klima:** Modi (Auto/Manuell/Boost), Fenster-offen-Hinweis
- [ ] **6 – Rollos & Beschattung:** Positionen, Gruppen, Automatik anzeigen
- [ ] **7 – Sicherheit:** Fenster/Türen, Nuki-Schloss, Bewegung, Rauchmelder, ggf. Kamera
- [ ] **8 – Szenen & Automationen:** LightScene, structure, DOIF/MSwitch auslösen
- [ ] **9 – Energie & Verlauf** (optional): Stromverbrauch, PV, kleine Diagramme
- [ ] **10 – Wandbetrieb:** App-Icon, Nachtmodus/Bildschirmschoner, Feinschliff

---

## ✅ Erledigt

- [x] Grundgerüst: Kacheln, Räume, Detailansicht, Verbindung zu FHEM (jsonlist2 + set)
- [x] Anpassung an iPad Air 1 / Safari iOS 12 (quer 4 Spalten, hochkant 3, Touch-Bedienung)
- [x] Installationsanleitung für den Pi (INSTALLATION.md)
- [x] Uhr und Datum im Kopfbereich
- [x] Wetter mit Symbolen im iOS-Stil, Stunden- und 6-Tage-Vorhersage (Open-Meteo)
- [x] Kalender-Karte „Termine – nächste 7 Tage“ mit Müll-Erkennung und Abfall-Chip
- [x] Google- und Outlook-Kalender auf Müll-Termine geprüft: nichts gefunden → vermutlich iCloud

## 🚫 Verworfen

- Telegram-Erinnerung am Vorabend der Müllabfuhr: nicht gewünscht
