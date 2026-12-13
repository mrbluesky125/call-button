# Home Assistant Einrichtung (ZHA + Android)

Diese Anleitung beschreibt die Einrichtung der drei **Sonoff `SNZB-01P`** Ruf-Buzzer (**Schlafzimmer**, **Kinderzimmer**, **Mobil**) in Home Assistant mit **ZHA** und der **Android Companion App**.

---

## 1. Voraussetzung: Zigbee-Koordinator & ZHA

Da der Sonoff `SNZB-01P` per **Zigbee 3.0** funkt, benötigt dein Home-Assistant-Server einen **Zigbee-USB-Stick / Koordinator** (z. B. *Sonoff ZBDongle-E*, *Sonoff ZBDongle-P* oder *Home Assistant Connect ZBT-1*).

Falls ZHA noch nicht aktiv ist:
1. Zigbee-Stick (idealerweise an einem kurzen USB-Verlängerungskabel weg von USB-3.0-Ports!) am Home-Assistant-Server einstecken.
2. In Home Assistant unter **Einstellungen → Geräte & Dienste → Integration hinzufügen → Zigbee Home Automation (ZHA)** wählen und den Stick einrichten.

---

## 2. Die 3 Sonoff `SNZB-01P` in ZHA anlernen

Am besten **vor dem endgültigen Zuschrauben** der Gehäuse einzeln pairen:
1. In Home Assistant: **Einstellungen → Geräte & Dienste → ZHA → Konfigurieren → Gerät hinzufügen**.
2. Am `SNZB-01P` die Batterie-Isolierlasche ziehen und den **externen Pairing-/Reset-Taster 5 Sekunden gedrückt halten**, bis die LED langsam blinkt.
3. Sobald der Taster erscheint, direkt sinnvoll benennen:
   - `Buzzer Schlafzimmer`
   - `Buzzer Kinderzimmer`
   - `Buzzer Mobil`
4. Auf der jeweiligen Geräteseite unter **Zigbee-Infos** die **`IEEE`**-Adresse kopieren (z. B. `00:12:4b:00:29:ab:cd:ef`).

### Testen, ob alle 3 Druckarten ankommen
1. **Entwicklerwerkzeuge → Ereignisse** öffnen.
2. Bei *Ereignisse abonnieren* **`zha_event`** eintragen und **Zuhören starten**.
3. Jeden Buzzer testen – im Log sollten folgende `command`-Werte erscheinen:
   - **1× drücken:** `command: "toggle"`
   - **2× drücken:** `command: "on"`
   - **Lang drücken (~1–2 s):** `command: "off"`

> **Troubleshooting:** Falls ein neu gepairter `SNZB-01P` kein `zha_event` sendet, den Taster 1× kurz drücken (weckt ihn auf) und direkt danach auf der ZHA-Geräteseite oben rechts über **⋮ → Neu konfigurieren (Reconfigure)** das Cluster-Binding wiederholen.

---

## 3. Android-Gerätenamen herausfinden

1. Stelle sicher, dass auf beiden Android-Handys die offizielle **Home Assistant Companion App** installiert und angemeldet ist.
2. Öffne **Entwicklerwerkzeuge → Aktionen** und tippe `notify.mobile_app_` ein.
3. Notiere die beiden Dienstnamen:
   - **Helfer-Handy** (bekommt die Buzzer-Alarme), z. B. `notify.mobile_app_pixel_8`
   - **Empfänger-Handy** (bekommt die Rückbestätigung *„Bin unterwegs!“*), z. B. `notify.mobile_app_galaxy_s24`

---

## 4. Automation importieren

1. Öffne [buzzer_automation.yaml](buzzer_automation.yaml) und trage an den markierten `TODO`-Stellen ein:
   - Die 3 `device_ieee`-Adressen aus Schritt 2
   - `helper_notify` und `requester_notify` aus Schritt 3
   - Die 3 Batterie-Sensor-Entitäten ganz unten (für die `< 20 %`-Warnung)
2. Füge die 3 Automationen in deine `automations.yaml` ein (oder erstelle 3 neue Automationen über **Einstellungen → Automationen → + Erstellen → ⋮ → Als YAML bearbeiten**).
3. Lade Automationen neu (**Entwicklerwerkzeuge → YAML → Automationen**).

---

## 5. Android High-Priority-Kanal (`buzzer_urgent`) optimieren

Beim ersten **2× Drücken (Verstärkung / Code Red)** legt die Home Assistant App auf deinem Android-Handy automatisch den Benachrichtigungskanal **`buzzer_urgent`** an. Danach kannst du ihn einmalig in Android perfekt scharfstellen:

1. Android-**Einstellungen → Apps → Home Assistant → Benachrichtigungen**.
2. Kanal **`buzzer_urgent`** antippen:
   - **Wichtigkeit:** Dringend / Pop-up auf Bildschirm aktivieren
   - **Ton:** Auffälligen eigenen Klingelton wählen
   - **„Nicht stören“ ignorieren:** **Aktivieren** *(optional – dann geht 2× Drücken auch nachts oder im Meeting sofort durch!)*
3. Tipp für den Akku-Sparmodus: Unter **App-Info → Akku → Uneingeschränkt** wählen, damit Pushs ohne Verzögerung ankommen.
4. *(Alternative für absoluten Notfall-Alarm)*: Wenn 2× Drücken **selbst bei komplett lautlosem Handy** laut klingeln soll, ändere in `buzzer_automation.yaml` bei `android_channel` den Wert `'buzzer_urgent'` auf `'alarm_stream'`.

---

## 6. Besonderheit beim mobilen Buzzer (`MOBIL`)

Teste den mobilen Buzzer nach dem Pairing einmal in allen typischen Räumen (Wohnzimmer, Küche, Flur, Sofa). Falls es in einem Raum Funkaussetzer gibt, hilft eine beliebige dauerstrombetriebene Zigbee-Steckdose oder Zigbee-Lampe dazwischen als Mesh-Router.
