# Installation auf dem Raspberry Pi – Schritt für Schritt

Dein Pi: **192.168.178.71**, FHEM läuft auf Port **8083**.

---

## Kurz und knapp: Was muss wohin?

| Datei | Wohin auf dem Pi | Pflicht? |
|---|---|---|
| `index.html` | `/opt/fhem/www/homedash/index.html` | **ja**, das ist das ganze Dashboard |

Der aktuelle Stand liegt immer im privaten GitHub-Repository **github.com/hemoride/Hemoride**.
| `install.sh` | egal (z.B. `/home/pi/fhem-homedash/`) | nein, kopiert nur die index.html an die richtige Stelle |
| `README.md`, `FAHRPLAN.md`, `INSTALLATION.md` | brauchen nicht auf den Pi | nein, nur Anleitungen |

Danach im Browser (iPad, iPhone oder PC) öffnen:

```
http://192.168.178.71:8083/fhem/homedash/index.html
```

Der Punkt oben rechts zeigt den Verbindungsstatus:
🟢 grün = mit FHEM verbunden · 🟠 orange = Demo-Modus (keine Verbindung) · 🔴 rot = Verbindung verloren

---

## Warum die Vorschau auf claude.ai nicht mit FHEM verbindet

Die Vorschau läuft auf einem Server von claude.ai und nicht bei dir zu Hause.
Sie darf aus Sicherheitsgründen keine Verbindung zu deinem Heimnetz aufbauen und zeigt deshalb immer den Demo-Modus.
Dasselbe gilt, wenn du die `index.html` direkt auf dem iPhone/iPad in der Dateien-App öffnest.

➡️ **Die Datei muss auf dem Pi liegen und von FHEM ausgeliefert werden.** Dann verbindet sie sich automatisch.

---

## Weg A: Mit Windows-PC und WinSCP (am einfachsten, mit Maus)

1. WinSCP installieren (kostenlos, winscp.net).
2. Neue Verbindung: Protokoll **SFTP**, Rechner **192.168.178.71**, Benutzer und Passwort deines Pi (oft `pi`).
3. Den Ordner `fhem-homedash` per Drag & Drop in dein Home-Verzeichnis ziehen (`/home/pi/`).
4. In WinSCP auf **Befehle → In PuTTY öffnen** (oder ein Terminal öffnen) und eingeben:
   ```bash
   cd ~/fhem-homedash
   sudo bash install.sh
   ```
5. Am Ende zeigt das Skript die Adresse an. Fertig.

## Weg B: Mit Mac oder Windows-Terminal (scp/ssh)

Im Ordner, in dem `fhem-homedash` liegt:

```bash
scp -r fhem-homedash pi@192.168.178.71:
ssh pi@192.168.178.71 "cd fhem-homedash && sudo bash install.sh"
```

(Wenn dein Benutzer auf dem Pi nicht `pi` heißt, `pi` durch deinen Benutzernamen ersetzen.)

## Weg C: Nur mit iPhone/iPad

1. Eine SSH/SFTP-App installieren, z.B. **Termius**.
2. Neuen Host anlegen: Adresse `192.168.178.71`, Benutzer und Passwort deines Pi.
3. Über die SFTP-Ansicht der App die `index.html` aus der Dateien-App in dein Home-Verzeichnis hochladen (`/home/pi/`).
4. In der App ein Terminal zum Pi öffnen und eingeben:
   ```bash
   sudo mkdir -p /opt/fhem/www/homedash
   sudo cp ~/index.html /opt/fhem/www/homedash/index.html
   sudo chown -R fhem: /opt/fhem/www/homedash
   ```

## Weg D: Direkt von GitHub (empfohlen für Updates)

Das Projekt liegt im privaten Repository **github.com/hemoride/Hemoride**.
Der Pi kann es sich dort selbst holen. Updates sind dann ein einziger Befehl.
Weil das Repository privat ist, bekommt der Pi einmalig einen eigenen **Schlüssel nur zum Lesen** („Deploy Key“).

**Einmalig einrichten** (im Terminal auf dem Pi, z.B. per SSH):

```bash
# 1. Schlüssel für den Pi erzeugen
ssh-keygen -t ed25519 -f ~/.ssh/hemoride -N "" -C "raspberrypi-hemoride"
cat ~/.ssh/hemoride.pub        # diese Zeile kopieren
```

2. Auf github.com: Repository **Hemoride** → **Settings** → **Deploy keys** → **Add deploy key**
   → Titel „Raspberry Pi“, die kopierte Zeile einfügen, **„Allow write access“ NICHT anhaken** → **Add key**

```bash
# 3. Dem Pi sagen, welcher Schlüssel für GitHub gilt
cat >> ~/.ssh/config <<'CFG'
Host github-hemoride
  HostName github.com
  User git
  IdentityFile ~/.ssh/hemoride
CFG

# 4. Projekt holen und installieren
git clone git@github-hemoride:hemoride/Hemoride.git ~/Hemoride
cd ~/Hemoride && sudo bash install.sh
```

(Bei der ersten Verbindung fragt SSH „Are you sure you want to continue connecting?“ → `yes` eingeben.
Fehlt git: `sudo apt install git`)

**Jedes Update danach:**

```bash
cd ~/Hemoride && git pull && sudo bash install.sh
```

Danach auf dem iPad neu laden (siehe „Später: neue Version einspielen“).

## Ohne install.sh: die gleichen Befehle von Hand

Falls das Skript nicht läuft, reichen diese drei Befehle (die `index.html` liegt dabei im Home-Verzeichnis):

```bash
sudo mkdir -p /opt/fhem/www/homedash
sudo cp ~/index.html /opt/fhem/www/homedash/index.html
sudo chown -R fhem: /opt/fhem/www/homedash
```

---

## Später: neue Version einspielen

Bei jedem neuen Schritt aus dem Fahrplan bekommst du eine neue `index.html`. Dann einfach:

1. Mit Weg D: `cd ~/Hemoride && git pull && sudo bash install.sh`.
   Sonst die neue `index.html` wie oben auf den Pi kopieren und dabei die alte überschreiben (`sudo cp …` von oben).
2. Auf dem iPad die Seite neu laden. Wenn das Dashboard als App auf dem Home-Bildschirm liegt: App ganz schließen (nach oben wischen) und neu öffnen.
3. Wenn trotzdem noch die alte Version erscheint, hängt der Browser-Cache. Dann einmal mit
   `http://192.168.178.71:8083/fhem/homedash/index.html?v=2` öffnen (bei jedem Update eine andere Zahl).

Deine Einstellungen im Zahnrad (Hintergrund, Sparmodus …) bleiben dabei erhalten.

---

## Auf dem iPad als „App“ einrichten

1. In Safari öffnen: `http://192.168.178.71:8083/fhem/homedash/index.html`
2. Teilen-Symbol → **Zum Home-Bildschirm** → Name „Zuhause“ → Hinzufügen
3. iPad-Einstellungen → Anzeige & Helligkeit → Automatische Sperre → **Nie** (Netzteil dranlassen)
4. Optional: Bedienungshilfen → **Geführter Zugriff**, damit niemand die App verlassen kann

---

## Wenn es nicht klappt

| Problem | Lösung |
|---|---|
| Seite zeigt „Not found“ / weiße Seite | Datei liegt nicht richtig. Prüfen mit `ls -l /opt/fhem/www/homedash/` – dort muss `index.html` stehen. |
| Oranger Punkt / „Demo-Modus“ | Du hast nicht die Adresse vom Pi geöffnet (sondern Vorschau oder lokale Datei). Adresse oben verwenden. |
| Grüner Punkt, aber „Keine Geräte gefunden“ | In FHEM eingeben: `list genericDeviceType=.+`. Kommt nichts, haben die Geräte das Attribut noch nicht (das machen wir in Schritt 2). |
| Passwortabfrage erscheint | FHEMWEB hat einen Passwortschutz. Einfach die FHEM-Zugangsdaten eingeben. |
| Wetter zeigt „Ort festlegen“ | Zahnrad → Wetter-Ort eintragen, oder in FHEM `attr global latitude …` / `longitude …` setzen (siehe README, Abschnitt Wetter). |
| Wetter zeigt „nicht erreichbar“ | Das iPad hat kein Internet (Wetter kommt von Open-Meteo.com, nicht vom Pi). |
| Kalender-Karte: „noch kein Kalender angelegt“ | In FHEM `define Muell Calendar ical url https://… 3600` (README, Abschnitt Kalender). |
| Kalender-Karte bleibt leer | In FHEM `get Muell events` testen. Leer → Link prüfen (bei iCloud `webcal://` durch `https://` ersetzen). |
| `Permission denied` beim Kopieren | Den Befehl mit `sudo` davor ausführen. |
