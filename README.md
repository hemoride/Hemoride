# Zuhause – FHEM-Dashboard im Apple-Home-Stil

Eine einzige Datei (`index.html`), die FHEMWEB direkt auf deinem Raspberry Pi 3 ausliefert.
Du brauchst keinen Node-Server und keinen Build-Schritt. Die Seite spricht die FHEM-HTTP-API an:
`jsonlist2` zum Lesen, `set` zum Schalten (mit CSRF-Token).

✅ **Was noch zu tun ist: [TODO.md](TODO.md)** · Fahrplan: [FAHRPLAN.md](FAHRPLAN.md)

**Funktionen**
- Glas-Kacheln auf Verlaufs-Hintergrund, nach Räumen gruppiert, wie in der Home-App
- Kategorie-Chips oben (Klima, Licht, Sicherheit, Rollos, Steckdosen) als Filter mit Zusammenfassung
- **Antippen** schaltet ein/aus (Licht, Schalter, Steckdose, Rollo auf/zu, Schloss, Garagentor)
- **Lange drücken** (oder Rechtsklick) öffnet die Detailansicht: großer Helligkeits- bzw. Rollo-Regler, Thermostat mit + / −, Sensorwerte, Batterie, letzte Änderung
- Aktualisierung alle 2,5 s (einstellbar), Statuspunkt oben rechts (grün = verbunden, orange = Demo, rot = getrennt)
- Sparmodus ohne Blur-Effekt für den Pi 3 (wird auf dem Pi automatisch aktiviert)
- **Wetter** oben rechts (Symbol + Temperatur), Antippen zeigt Stunden- und 6-Tage-Vorhersage (Open-Meteo, kostenlos, ohne Anmeldung)
- **Termine der nächsten 7 Tage** als aufklappbare Karte, Müll-Termine automatisch mit farbiger Tonne und Hinweis-Chip „Abfall: Morgen …“
- Demo-Modus mit Beispielgeräten, wenn FHEM nicht erreichbar ist (oder mit `?demo` in der URL)

## 1. Installation auf dem Pi

📄 **Ausführliche Anleitung mit allen Wegen (WinSCP, Terminal, nur iPhone) und Fehlersuche: [INSTALLATION.md](INSTALLATION.md)**

```bash
# Ordner auf den Pi kopieren (z.B. per scp), dann auf dem Pi:
cd fhem-homedash
sudo bash install.sh
```

Danach im Browser öffnen:

```
http://<IP-des-Pi>:8083/fhem/homedash/index.html
```

Manuell geht es auch: `index.html` nach `/opt/fhem/www/homedash/` kopieren.

## 2. Geräte in FHEM freigeben

Das Dashboard zeigt alle Geräte mit dem Attribut **`genericDeviceType`**. Das ist dasselbe Attribut,
das homebridge/alexa-fhem verwenden. Falls du das schon nutzt, erscheint alles automatisch.

In der FHEM-Befehlszeile:

```
{ addToAttrList("genericDeviceType:ignore,switch,outlet,light,blind,thermometer,thermostat,contact,garage,window,lock,fan,media,motion,scene"); addToAttrList("homeDash") }

attr WZ_Lampe    genericDeviceType light
attr WZ_Lampe    room Wohnzimmer
attr WZ_Lampe    alias Deckenlampe

attr WZ_Rollo    genericDeviceType blind
attr Bad_Heizung genericDeviceType thermostat
attr SZ_Klima    genericDeviceType thermometer
attr Haustuer    genericDeviceType lock
```

Die erste Zeile (Perl in `{ }`) fügt die beiden Attribute zur globalen `userattr`-Liste hinzu, ohne vorhandene Einträge zu überschreiben. Danach einmal `save` ausführen.

- **Name** = `alias` (sonst der FHEM-Name)
- **Raum** = erster Eintrag von `room` (ohne `hidden`)

**Feineinstellung pro Gerät** über das Attribut `homeDash` (Leerzeichen-getrennt, `_` steht für ein Leerzeichen):

```
attr WZ_Rollo   homeDash invert            # wenn bei dir 0 = offen ist
attr Kino       homeDash type=scene cmd=scene_kino
attr Flurlicht  homeDash room=Eingang name=Licht_Flur
attr Testgerät  homeDash hidden
attr Shelly1    homeDash onCmd=on offCmd=off
```

Weitere Schlüssel: `dimCmd`, `posCmd`, `tgtCmd` (falls dein Gerät andere set-Befehle nutzt).

### Was wird automatisch erkannt?

| Typ | Status aus Reading | Befehl |
|---|---|---|
| light | `state`, Helligkeit aus `pct`/`dim`/`brightness`/`bri` | `on`/`off`, `pct N` (Skala aus dem Slider in PossibleSets) |
| blind | `pct`/`position`/`level` oder numerischer `state` | `pct N`, `up`/`down`/`open`/`close`, `stop` |
| thermostat | `measured-temp`/`temperature`, Ziel aus `desired-temp`/`desiredTemperature` | `desired-temp 21.5` (bzw. was das Gerät anbietet) |
| thermometer | `temperature`, `humidity` | – |
| contact / window | `state` open/tilted/closed | – |
| lock | `state` locked/unlocked | `lock`/`unlock` |
| motion | `state` motion/noMotion | – |

Homematic, MAX!, HUE, Shelly/MQTT2, dummy und Ähnliches funktionieren damit ohne weitere Anpassung.

## 2b. Wetter

Das Wetter kommt von **Open-Meteo.com** (kostenlos, kein Konto, kein API-Schlüssel). Das iPad fragt es direkt ab
(braucht also Internet) und aktualisiert alle 15 Minuten.

**Standort** – eine der beiden Möglichkeiten:
- In FHEM (wird automatisch genutzt, gilt auch für Sonnenauf-/untergang in FHEM):
  ```
  attr global latitude 50.94
  attr global longitude 6.96
  ```
  (deine Koordinaten z.B. aus Google Maps: Rechtsklick/langes Drücken auf dein Haus). Danach `save`.
- Oder im Dashboard: Zahnrad → **Wetter-Ort** → z.B. „Köln“ eintragen → Sichern.

Steht dort „Ort festlegen“, ist noch kein Standort gesetzt. „Wetter nicht erreichbar“ heißt: kein Internet am iPad.

## 2c. Kalender (Termine & Müllabfuhr)

Das Dashboard zeigt die Termine der nächsten 7 Tage aus **allen Kalendern, die in FHEM angelegt sind**
(Modul `Calendar`). FHEM holt den Kalender selbst über einen iCal-Link ab. Das iPad fragt nur FHEM.

### Schritt 1: iCal-Link deines Kalenders besorgen

**iCloud (Standardkalender auf dem iPhone):**
1. iPhone → App **Kalender** → unten **Kalender** antippen
2. Beim gewünschten Kalender auf **ⓘ** tippen → **Öffentlicher Kalender** einschalten → **Link teilen** → Kopieren
3. Der Link beginnt mit `webcal://…` – ersetze `webcal://` durch `https://`

⚠️ „Öffentlich“ heißt: Jeder, der den Link kennt, kann die Termine lesen (der Link ist aber nicht auffindbar).
Tipp: Leg in iCloud einen eigenen Kalender **„Müll“** an, verschiebe die Abfuhrtermine dorthin und mach nur diesen öffentlich.
Welcher Kalender der Standardkalender ist, siehst du unter iPhone-Einstellungen → Apps → Kalender → **Standardkalender**,
oder du tippst einen Müll-Termin an – dort steht „Kalender: …“.

**Google:** calendar.google.com → ⚙️ Einstellungen → links den Kalender wählen → **Privatadresse im iCal-Format** kopieren.

**Outlook.com:** Einstellungen → Kalender → Freigegebene Kalender → **Kalender veröffentlichen** → ICS-Link kopieren.

**Direkt vom Entsorger:** Viele Städte/Abfallbetriebe bieten die Abfuhrtermine als iCal-Abo (Link mit `.ics`) an.
Das ist die sauberste Lösung, weil dann nichts Privates öffentlich wird und die Termine immer aktuell sind.

### Schritt 2: Kalender in FHEM anlegen

In der FHEM-Befehlszeile (Link einsetzen, `3600` = stündlich aktualisieren):

```
define Muell Calendar ical url https://DEIN-LINK 3600
attr Muell room Kalender
save
```

Für weitere Kalender (z.B. Familie) einfach noch ein `define Familie Calendar ical url … 3600`.
Test in FHEM: `get Muell events` – dort müssen die Termine erscheinen.

### Was das Dashboard daraus macht

- Karte **„Termine“** unter den Chips: zugeklappt die nächsten 4 Termine, aufgeklappt alle 7 Tage
  (iPad quer 3 Spalten, hochkant 2). Der Zustand (auf/zu) wird gemerkt.
- Müll-Termine werden am Titel erkannt und bekommen eine Tonne in passender Farbe:
  gelb (Gelbe Tonne/Wertstoff), blau (Papier), braun (Bio), grün (Glas), orange (Sperrmüll), grau (Restmüll).
- Ist heute oder morgen Abfuhr, erscheint vorne der Chip **„Abfall – Morgen: Gelbe Tonne“**.
- Nur bestimmte Kalender anzeigen: Zahnrad → „Kalender (FHEM-Geräte)“, z.B. `Muell,Familie`.
- Aktualisierung alle 10 Minuten.

## 3. Anpassen

Oben im `<script>` von `index.html` steht ein `CONFIG`-Block:

```js
roomOrder: ['Wohnzimmer','Küche','Schlafzimmer','Bad'],   // Reihenfolge der Räume
title: 'Zuhause',
interval: 2500,
```

Adresse, Aktualisierungsintervall, Hintergrund (Abendrot, Morgen, Nacht, Wald) und den Sparmodus
kannst du auch direkt im Dashboard über das Zahnrad ändern. Die Einstellungen werden im Browser gespeichert.

URL-Parameter: `?lite=1` / `?lite=0` (Sparmodus an/aus), `?demo` (Demo-Modus), `?fhem=http://…/fhem`.

## 4. Pi 3 als Wand-Display (Kiosk)

Raspberry Pi OS mit Desktop (Bookworm, labwc/Wayland), in `~/.config/labwc/autostart`:

```
chromium-browser --kiosk --noerrdialogs --disable-infobars --incognito \
  --disable-features=Translate --check-for-update-interval=31536000 \
  "http://localhost:8083/fhem/homedash/index.html?lite=1" &
```

Bei älterem Raspberry Pi OS (LXDE/X11) kommt die gleiche Zeile mit vorangestelltem `@`
in `~/.config/lxsession/LXDE-pi/autostart`.
Tipp für den Pi 3: mit `sudo raspi-config` → Performance → GPU-Memory auf 128 MB stellen.

## 4b. iPad Air 1 als Wand-Display (Hauptziel)

Das Dashboard ist auf das iPad Air 1 (Safari, iOS 12.5) ausgelegt:
quer 1024×768 mit 4 Kachel-Spalten, hochkant 768×1024 mit 3 Spalten.
Bedienung per Touch (Tippen, langes Drücken, Regler ziehen). Der Sparmodus ist auf iOS 12 automatisch an.

1. In Safari `http://<IP-des-Pi>:8083/fhem/homedash/index.html` öffnen
2. Teilen → „Zum Home-Bildschirm“ → das Dashboard startet dann im Vollbild ohne Safari-Leisten
3. Einstellungen → Anzeige & Helligkeit → Automatische Sperre: „Nie“ (Netzteil anschließen)
4. Optional: Einstellungen → Allgemein → Bedienungshilfen → Geführter Zugriff, damit man die App nicht verlassen kann

## 5. Hinweise und Fehlersuche

- **Orangener Punkt / „Demo-Modus“**: FHEM ist unter der Adresse nicht erreichbar. Läuft die Seite über
  `…:8083/fhem/homedash/…`, wird die Adresse automatisch erkannt.
- **Läuft das Dashboard auf einem anderen Server** (z.B. nginx) als FHEM, musst du in FHEM CORS erlauben
  (`attr WEB CORS 1`) und die Adresse im Zahnrad eintragen.
- **Passwortschutz (basicAuth) an FHEMWEB**: Der Browser fragt einmal nach dem Passwort. Das funktioniert, solange
  Dashboard und FHEM auf demselben Server laufen.
- **Keine Geräte?** In FHEM testen: `jsonlist2 genericDeviceType=.+`. Kommt dort nichts zurück, fehlen die Attribute.
- Steuere das Dashboard nicht über das Internet ohne VPN. FHEMWEB ist dafür nicht abgesichert.
