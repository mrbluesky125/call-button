# Home Assistant Einrichtung (Zigbee2MQTT + Android)

Diese Anleitung beschreibt die zuverlässige Einrichtung der drei **Sonoff `SNZB-01P`** Ruf-Buzzer (**Schlafzimmer**, **Kinderzimmer**, **Mobil**) über **Zigbee2MQTT (MQTT)** und die **Android Companion App**.

---

## 1. Buzzer in Zigbee2MQTT benennen & MQTT-Signal testen

1. Öffne die **Zigbee2MQTT-Oberfläche** und benenne deine angelernten `SNZB-01P` sauber um *(Haken bei „Home Assistant Entitäts-ID aktualisieren“ setzen)*:
   - `buzzer_schlafzimmer`
   - `buzzer_kinderzimmer`
   - `buzzer_mobil`
2. **Schnelltest in Home Assistant:**
   - Gehe zu **Einstellungen → Geräte & Dienste → MQTT → Konfigurieren**.
   - Trage bei *Auf ein Thema hören* z. B. `zigbee2mqtt/buzzer_schlafzimmer` ein und klicke **Zuhören starten**.
   - Drücke deinen gelöteten Knopf **1×**, **2×** und **lang (~1–2 s)**.
   - Es müssen JSON-Nachrichten mit `"action": "single"`, `"action": "double"` und `"action": "long"` erscheinen.

> **Warum ein direkter MQTT-Trigger?**
> In Zigbee2MQTT v2 wurden die alten `sensor.*_action`-Entitäten abgeschaltet, und MQTT-Geräte-Trigger tauchen in der UI oft erst nach jedem einzelnen Tastendruck auf. Der direkte `trigger: mqtt` auf `zigbee2mqtt/<name>` funktioniert **in allen Z2M-Versionen dauerhaft und verzögerungsfrei** – und unsere Bedingung (`not trigger.retain` + `action in [...]`) filtert zuverlässig Neustarts und reine Batterie-Updates heraus.

---

## 2. Android-Gerätenamen herausfinden

1. Installiere auf beiden Android-Handys die offizielle **Home Assistant Companion App** (Play Store) und melde dich an.
2. Öffne in Home Assistant **Entwicklerwerkzeuge → Aktionen** und tippe `notify.mobile_app_` ein.
3. Notiere die beiden Dienstnamen:
   - **Helfer-Handy** (bekommt die Buzzer-Alarme), z. B. `notify.mobile_app_pixel_8`
   - **Empfänger-Handy** (bekommt die Rückbestätigung *„✅ Hilfe ist unterwegs!“*), z. B. `notify.mobile_app_galaxy_s24`

---

## 3. Automation importieren

1. Öffne [buzzer_automation.yaml](buzzer_automation.yaml) und prüfe die markierten `TODO`-Stellen:
   - Die 3 MQTT-Topics (`zigbee2mqtt/buzzer_schlafzimmer`, `...kinderzimmer`, `...mobil`)
   - `helper_notify` und `requester_notify` aus Schritt 2
   - Die 3 Batterie-Sensoren ganz unten (für die `< 20 %`-Warnung)
2. Füge die 3 Automationen in deine `automations.yaml` ein – **oder** lege sie einzeln in der HA-UI an (**Einstellungen → Automationen → + Automation erstellen → Neue Automation → ⋮ oben rechts → Als YAML bearbeiten** und dort jeweils einen Block *ohne das führende `- `* einfügen).
3. Automationen neu laden (**Entwicklerwerkzeuge → YAML → Automationen**) und direkt testen!

---

## 4. Android auf 100 % Zuverlässigkeit trimmen (kein Standby-Delay!)

Ohne diese 4 Einstellungen bündelt Android Push-Nachrichten im Standby (Doze-Mode) oft um 5–15 Minuten:

1. **Doze-Mode umgehen (`ttl: 0` + `priority: high`):** Ist in `buzzer_automation.yaml` bereits eingebaut.
2. **Akku-Optimierung deaktivieren:** Auf dem Android-Handy unter **Einstellungen → Apps → Home Assistant → Akku → Uneingeschränkt** *(bei Samsung/Xiaomi zusätzlich Hintergrundaktivität / Autostart erlauben)*.
3. **Sofort-Push im Heim-WLAN (WebSocket):** In der HA-App unter **Einstellungen → Companion App → [dein Server] → Persistente Verbindung** auf **„Nur im Heim-WLAN“** (oder *„Immer“*) stellen → Pushs kommen zu Hause komplett lokal in **< 1 Sekunde** an (auch für die Rückbestätigungs-Buttons!).
   - *Hinweis für unterwegs:* Einfache Pushs über die Play-Store-App kommen auch unterwegs über Firebase an; damit die **Rückbestätigungs-Buttons** auch außerhalb des Heim-WLANs funktionieren, benötigt Home Assistant einen Fernzugriff (z. B. Nabu Casa Cloud, VPN oder Reverse Proxy).
4. **High-Priority-Kanal `buzzer_urgent` scharfstellen:**
   - Drücke einmal **2× auf den Buzzer** (dadurch legt Android den Kanal `buzzer_urgent` automatisch an).
   - Öffne dann auf dem Handy **Einstellungen → Apps → Home Assistant → Benachrichtigungen → `buzzer_urgent`**:
     - **Pop-up auf Bildschirm** aktivieren
     - Auffälligen **Klingelton** wählen
     - **„Nicht stören“ ignorieren** einschalten *(optional – dann kommt 2× Drücken immer durch)*
   - *(Falls 2× Drücken **selbst bei komplett lautlosem Handy** laut klingeln soll: in `buzzer_automation.yaml` bei `android_channel` statt `'buzzer_urgent'` einfach `'alarm_stream'` eintragen.)*

---

## 5. Reichweitentest (besonders für `MOBIL`)

Teste alle 3 Buzzer später am echten Einsatzort (und den `MOBIL`-Buzzer einmal quer durch die Wohnung). In der Zigbee2MQTT-Übersicht siehst du direkt die **LQI (Link Quality)** – bei Funklöchern hilft eine beliebige dauerstrombetriebene Zigbee-Steckdose oder -Lampe dazwischen als Mesh-Router.
